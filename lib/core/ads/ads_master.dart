import 'package:flutter_bloc/flutter_bloc.dart';

/// Công tắc tổng cho TOÀN BỘ ads - key Remote Config `ads_enabled` (AdConfig đẩy giá trị vào).
///
/// `false` thì: không init Mobile Ads SDK, không hiện UMP / ATT, không load / show format nào,
/// mọi ad unit id của AdConfig trả `null`, widget ad không vẽ gì (layout tự co).
///
/// Là Cubit: fetch về `false` giữa session thì widget ad đang hiển thị (BlocBuilder) gỡ ngay.
/// Mặc định `true` - muốn tắt ads mà không cần Firebase: đổi `AdConfig.defaultAdsEnabled`.
class AdsMaster extends Cubit<bool> {
  AdsMaster._() : super(true);

  static final AdsMaster instance = AdsMaster._();

  static bool get isEnabled => instance.state;

  void set(bool enabled) {
    if (enabled != state) emit(enabled);
  }
}
