package com.example.senal_vial

import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Color
import android.graphics.RectF
import android.os.Build
import android.os.Bundle
import android.os.CancellationSignal
import android.os.Environment
import android.os.ParcelFileDescriptor
import android.print.PageRange
import android.print.PrintAttributes
import android.print.PrintDocumentAdapter
import android.print.PrintDocumentInfo
import android.print.PrintManager
import android.print.pdf.PrintedPdfDocument
import android.provider.MediaStore
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream
import kotlin.math.min

class MainActivity : FlutterActivity() {
    companion object {
        private const val QR_CHANNEL = "com.example.senal_vial/qr_actions"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, QR_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "saveQrPng" -> {
                        val bytes = call.argument<ByteArray>("bytes")
                        val fileName = call.argument<String>("fileName") ?: "QR_senal_vial.png"
                        if (bytes == null || bytes.isEmpty()) {
                            result.error("INVALID_ARGS", "Imagen PNG vacía o inválida.", null)
                            return@setMethodCallHandler
                        }
                        try {
                            val savedLocation = savePngToDevice(bytes, sanitizeFileName(fileName))
                            result.success(savedLocation)
                        } catch (e: Exception) {
                            result.error("SAVE_ERROR", e.message ?: "No se pudo guardar el QR.", null)
                        }
                    }

                    "printQrImage" -> {
                        val bytes = call.argument<ByteArray>("bytes")
                        val jobName = call.argument<String>("jobName") ?: "Etiqueta QR Señal Vial"
                        if (bytes == null || bytes.isEmpty()) {
                            result.error("INVALID_ARGS", "Imagen PNG vacía o inválida.", null)
                            return@setMethodCallHandler
                        }
                        try {
                            printBitmap(bytes, jobName)
                            result.success(true)
                        } catch (e: Exception) {
                            result.error("PRINT_ERROR", e.message ?: "No se pudo abrir la impresión.", null)
                        }
                    }

                    "shareQrImage" -> {
                        val bytes = call.argument<ByteArray>("bytes")
                        val fileName = call.argument<String>("fileName") ?: "QR_senal_vial.png"
                        val text = call.argument<String>("text") ?: "Código QR de señalética"
                        if (bytes == null || bytes.isEmpty()) {
                            result.error("INVALID_ARGS", "Imagen PNG vacía o inválida.", null)
                            return@setMethodCallHandler
                        }
                        try {
                            sharePng(bytes, sanitizeFileName(fileName), text)
                            result.success(true)
                        } catch (e: Exception) {
                            result.error("SHARE_ERROR", e.message ?: "No se pudo compartir el QR.", null)
                        }
                    }

                    else -> result.notImplemented()
                }
            }
    }

    private fun sanitizeFileName(rawName: String): String {
        val cleaned = rawName.replace(Regex("[^A-Za-z0-9._-]"), "_")
        return if (cleaned.lowercase().endsWith(".png")) cleaned else "$cleaned.png"
    }

    private fun savePngToDevice(bytes: ByteArray, fileName: String): String {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val values = ContentValues().apply {
                put(MediaStore.Images.Media.DISPLAY_NAME, fileName)
                put(MediaStore.Images.Media.MIME_TYPE, "image/png")
                put(MediaStore.Images.Media.RELATIVE_PATH, "${Environment.DIRECTORY_PICTURES}/SenalVial")
                put(MediaStore.Images.Media.IS_PENDING, 1)
            }
            val resolver = applicationContext.contentResolver
            val uri = resolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values)
                ?: throw IllegalStateException("No se pudo crear el archivo en MediaStore.")

            try {
                resolver.openOutputStream(uri)?.use { stream ->
                    stream.write(bytes)
                    stream.flush()
                } ?: throw IllegalStateException("No se pudo abrir el flujo de escritura.")

                values.clear()
                values.put(MediaStore.Images.Media.IS_PENDING, 0)
                resolver.update(uri, values, null, null)
                return "Pictures/SenalVial/$fileName"
            } catch (e: Exception) {
                resolver.delete(uri, null, null)
                throw e
            }
        } else {
            val baseDir = getExternalFilesDir(Environment.DIRECTORY_PICTURES) ?: filesDir
            val folder = File(baseDir, "SenalVial").apply { mkdirs() }
            val outFile = File(folder, fileName)
            FileOutputStream(outFile).use { stream ->
                stream.write(bytes)
                stream.flush()
            }
            return outFile.absolutePath
        }
    }

    private fun sharePng(bytes: ByteArray, fileName: String, text: String) {
        val exportDir = File(cacheDir, "qr_exports").apply { mkdirs() }
        val outFile = File(exportDir, fileName)
        FileOutputStream(outFile).use { stream ->
            stream.write(bytes)
            stream.flush()
        }

        val uri = FileProvider.getUriForFile(this, "$packageName.qr_fileprovider", outFile)
        val shareIntent = Intent(Intent.ACTION_SEND).apply {
            type = "image/png"
            putExtra(Intent.EXTRA_STREAM, uri)
            putExtra(Intent.EXTRA_TEXT, text)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        startActivity(Intent.createChooser(shareIntent, "Compartir código QR"))
    }

    private fun printBitmap(bytes: ByteArray, jobName: String) {
        val bitmap = BitmapFactory.decodeByteArray(bytes, 0, bytes.size)
            ?: throw IllegalStateException("No se pudo decodificar la imagen del QR.")

        val printManager = getSystemService(Context.PRINT_SERVICE) as PrintManager
        val adapter = object : PrintDocumentAdapter() {
            private var printAttributes: PrintAttributes? = null

            override fun onLayout(
                oldAttributes: PrintAttributes?,
                newAttributes: PrintAttributes,
                cancellationSignal: CancellationSignal?,
                callback: LayoutResultCallback,
                extras: Bundle?
            ) {
                printAttributes = newAttributes

                if (cancellationSignal?.isCanceled == true) {
                    callback.onLayoutCancelled()
                    return
                }

                val info = PrintDocumentInfo.Builder("$jobName.pdf")
                    .setContentType(PrintDocumentInfo.CONTENT_TYPE_DOCUMENT)
                    .setPageCount(1)
                    .build()
                callback.onLayoutFinished(info, true)
            }

            override fun onWrite(
                pages: Array<out PageRange>?,
                destination: ParcelFileDescriptor,
                cancellationSignal: CancellationSignal?,
                callback: WriteResultCallback
            ) {
                val attrs = printAttributes ?: PrintAttributes.Builder().build()
                val doc = PrintedPdfDocument(this@MainActivity, attrs)

                try {
                    val page = doc.startPage(0)
                    if (cancellationSignal?.isCanceled == true) {
                        callback.onWriteCancelled()
                        return
                    }

                    val canvas = page.canvas
                    canvas.drawColor(Color.WHITE)

                    val margin = 36f
                    val availableWidth = canvas.width - (margin * 2f)
                    val availableHeight = canvas.height - (margin * 2f)
                    val scale = min(
                        availableWidth / bitmap.width.toFloat(),
                        availableHeight / bitmap.height.toFloat()
                    )
                    val drawWidth = bitmap.width * scale
                    val drawHeight = bitmap.height * scale
                    val left = (canvas.width - drawWidth) / 2f
                    val top = (canvas.height - drawHeight) / 2f

                    canvas.drawBitmap(
                        bitmap,
                        null,
                        RectF(left, top, left + drawWidth, top + drawHeight),
                        null
                    )
                    doc.finishPage(page)

                    FileOutputStream(destination.fileDescriptor).use { output ->
                        doc.writeTo(output)
                    }
                    callback.onWriteFinished(arrayOf(PageRange.ALL_PAGES))
                } catch (e: Exception) {
                    callback.onWriteFailed(e.message ?: "Error al generar PDF de impresión.")
                } finally {
                    doc.close()
                }
            }

            override fun onFinish() {
                if (!bitmap.isRecycled) {
                    bitmap.recycle()
                }
            }
        }

        printManager.print(jobName, adapter, null)
    }
}
