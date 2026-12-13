package com.example.admobbase.ads

import android.content.Context
import android.view.ContextThemeWrapper
import android.view.LayoutInflater
import android.view.View
import android.widget.TextView
import com.example.admobbase.R
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Flutter cần chiều cao cố định cho platform view, còn layout native là wrap_content. Channel này
 * inflate layout với text giả (đủ dòng tối đa), đo ở đúng bề rộng Flutter cấp rồi trả chiều cao (dp)
 * để Dart giữ chỗ + skeleton đúng bằng ad thật.
 *
 * `measure({"layout": String, "width": Double /* dp */}) -> Double /* dp */`
 */
object NativeAdSizerChannel {

    private const val CHANNEL = "admob_base/native_ad_sizer"
    private const val SAMPLE_HEADLINE = "Headline Headline Headline Headline Headline Headline"
    private const val SAMPLE_BODY =
        "Body text body text body text body text body text body text body text body text " +
            "body text body text body text body text body text body text body text body text"

    fun register(engine: FlutterEngine, context: Context) {
        val themed = ContextThemeWrapper(context, R.style.Theme_AdmobBase_NativeAd)
        MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method != "measure") {
                result.notImplemented()
                return@setMethodCallHandler
            }
            val layout = call.argument<String>("layout")
            val widthDp = call.argument<Double>("width") ?: 0.0
            result.success(measure(themed, layout, widthDp))
        }
    }

    private fun measure(context: Context, layout: String?, widthDp: Double): Double {
        val density = context.resources.displayMetrics.density
        val view = LayoutInflater.from(context).inflate(NativeLayouts.resFor(layout), null)
        view.findViewById<TextView>(R.id.ad_headline)?.text = SAMPLE_HEADLINE
        view.findViewById<TextView>(R.id.ad_body)?.text = SAMPLE_BODY
        view.findViewById<TextView>(R.id.ad_call_to_action)?.text = "Install"
        val widthPx = (widthDp * density).toInt()
        view.measure(
            View.MeasureSpec.makeMeasureSpec(widthPx, View.MeasureSpec.EXACTLY),
            View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED),
        )
        return view.measuredHeight / density.toDouble()
    }
}
