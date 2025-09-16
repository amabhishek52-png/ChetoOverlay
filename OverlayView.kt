package com.example.chetooverlay

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.view.View

class OverlayView(context: Context) : View(context) {

    private val paint = Paint().apply {
        color = Color.GREEN
        strokeWidth = 5f
        style = Paint.Style.STROKE
        isAntiAlias = true
    }

    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)

        val w = width.toFloat()
        val h = height.toFloat()

        // Draw center crosshair
        canvas.drawLine(w / 2, 0f, w / 2, h, paint)
        canvas.drawLine(0f, h / 2, w, h / 2, paint)

        // Draw sample circle
        canvas.drawCircle(w / 2, h / 2, 200f, paint)
    }
}