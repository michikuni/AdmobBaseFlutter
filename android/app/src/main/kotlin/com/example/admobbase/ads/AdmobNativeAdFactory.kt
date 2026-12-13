package com.example.admobbase.ads

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.widget.Button
import android.widget.ImageView
import android.widget.TextView
import android.view.ContextThemeWrapper
import com.example.admobbase.R
import com.google.android.gms.ads.nativead.MediaView
import com.google.android.gms.ads.nativead.NativeAd
import com.google.android.gms.ads.nativead.NativeAdView
import io.flutter.plugins.googlemobileads.NativeAdFactory

/**
 * Factory native duy nhất cho mọi layout. Dart tạo NativeAd với
 * `factoryId = "admobBaseNative"` + `customOptions = {"layout": "<tên layout>"}`.
 *
 * Layout phải có ad_headline, ad_body, ad_call_to_action; ad_app_icon và ad_media có thể không có
 * (giống NativeAdTemplate của AdmobBase).
 */
class AdmobNativeAdFactory(context: Context) : NativeAdFactory {

    private val themedContext = ContextThemeWrapper(context, R.style.Theme_AdmobBase_NativeAd)

    override fun createNativeAd(nativeAd: NativeAd, customOptions: MutableMap<String, Any>?): NativeAdView {
        val layoutRes = NativeLayouts.resFor(customOptions?.get(OPTION_LAYOUT) as? String)
        val adView = LayoutInflater.from(themedContext).inflate(layoutRes, null) as NativeAdView
        bind(nativeAd, adView)
        return adView
    }

    private fun bind(nativeAd: NativeAd, adView: NativeAdView) {
        val headlineView = adView.findViewById<TextView>(R.id.ad_headline)
        val bodyView = adView.findViewById<TextView>(R.id.ad_body)
        // Không phải layout nào cũng có đủ: small không có media, media-left không có icon.
        val iconView: ImageView? = adView.findViewById(R.id.ad_app_icon)
        val ctaView = adView.findViewById<Button>(R.id.ad_call_to_action)
        val mediaView: MediaView? = adView.findViewById(R.id.ad_media)

        adView.headlineView = headlineView
        adView.bodyView = bodyView
        adView.iconView = iconView
        adView.callToActionView = ctaView
        adView.mediaView = mediaView

        headlineView.text = nativeAd.headline
        nativeAd.mediaContent?.let { mediaView?.mediaContent = it }

        if (nativeAd.body.isNullOrEmpty()) {
            bodyView.visibility = View.INVISIBLE
        } else {
            bodyView.visibility = View.VISIBLE
            bodyView.text = nativeAd.body
        }

        val icon = nativeAd.icon
        if (icon == null) {
            iconView?.visibility = View.GONE
        } else {
            iconView?.visibility = View.VISIBLE
            iconView?.setImageDrawable(icon.drawable)
        }

        if (nativeAd.callToAction.isNullOrEmpty()) {
            ctaView.visibility = View.INVISIBLE
        } else {
            ctaView.visibility = View.VISIBLE
            ctaView.text = nativeAd.callToAction
        }

        // Bắt buộc gọi cuối cùng sau khi gán xong các view
        adView.setNativeAd(nativeAd)
    }

    companion object {
        const val FACTORY_ID = "admobBaseNative"
        const val OPTION_LAYOUT = "layout"
    }
}
