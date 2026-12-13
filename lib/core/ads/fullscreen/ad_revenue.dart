import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../firebase/analytics_service.dart';

/// onPaidEvent dùng chung cho mọi format -> event `ad_impression` (value + currency) về Analytics.
OnPaidEventCallback logRevenue(String format, String adUnitId) =>
    (Ad ad, double valueMicros, PrecisionType precision, String currencyCode) {
      AnalyticsService.logAdRevenue(
        valueMicros: valueMicros,
        currencyCode: currencyCode,
        format: format,
        adUnitId: adUnitId,
        adSourceName: ad.responseInfo?.loadedAdapterResponseInfo?.adSourceName,
      );
    };
