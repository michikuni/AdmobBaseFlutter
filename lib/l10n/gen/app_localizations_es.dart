// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get splashLoading => 'Cargando ...';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSubtitle => 'Selecciona tu idioma';

  @override
  String get languageLoading => 'Cargando datos de idioma…';

  @override
  String get languageApplying => 'Aplicando idioma…';

  @override
  String get languageApplied => '¡Cambios aplicados!';

  @override
  String get onboarding1Title => 'Te damos la bienvenida';

  @override
  String get onboarding1Desc =>
      'Un vistazo rápido a lo que puedes hacer con la app.';

  @override
  String get onboarding2Title => 'Todo en un solo lugar';

  @override
  String get onboarding2Desc =>
      'Encuentra rápido lo que necesitas y sigue donde lo dejaste.';

  @override
  String get onboardingTitle => '¿A qué juegos juegas?';

  @override
  String get onboardingSubtitle => 'Selecciona al menos uno para continuar';

  @override
  String get btnContinue => 'Continuar';

  @override
  String get btnNext => 'Siguiente';

  @override
  String get btnDone => 'Listo';

  @override
  String get startTitle => '¡Todo listo!';

  @override
  String get startSubtitle => 'Toca Jugar para empezar.';

  @override
  String get btnPlay => 'Jugar';

  @override
  String get homeAdTestTitle => 'Prueba de anuncios';

  @override
  String get homeAdTestSubtitle =>
      'Toca un botón para cargar y previsualizar cada formato de anuncio';

  @override
  String get homeSectionFullscreen => 'Anuncios de pantalla completa';

  @override
  String get homeSectionInline => 'Anuncios integrados';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Intersticial';

  @override
  String get adTypeRewarded => 'Bonificado';

  @override
  String get adTypeRewardedInterstitial => 'Intersticial bonificado';

  @override
  String get adTypeAppOpen => 'Apertura de app';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Nativo (mediano)';

  @override
  String get adTypeNativeHorizontal => 'Nativo (horizontal)';

  @override
  String get adTypeNativeVideo => 'Nativo (vídeo)';

  @override
  String get btnCancel => 'Cancelar';

  @override
  String get cdBack => 'Atrás';

  @override
  String get cdClose => 'Cerrar';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get cdSettings => 'Ajustes';

  @override
  String get settingsTerms => 'Términos del servicio';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidad';

  @override
  String get settingsRate => 'Valorar la app';

  @override
  String get settingsShare => 'Compartir la app';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsFeedback => 'Comentarios';

  @override
  String get settingsPrivacyOptions => 'Opciones de privacidad';

  @override
  String settingsVersion(String arg1) {
    return 'Versión $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Echa un vistazo a $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Comentarios - $arg1';
  }

  @override
  String get exitTitle => '¿Salir de la app?';

  @override
  String get exitMessage => '¿Seguro que quieres salir?';

  @override
  String get btnExit => 'Salir';

  @override
  String get homeSectionConsent => 'Prueba de consentimiento (UMP)';

  @override
  String get homeSectionFcm => 'Prueba de notificaciones (FCM)';

  @override
  String get consentForceEea => 'Forzar geografía EEE (solo depuración)';

  @override
  String get consentReset => 'Restablecer consentimiento';

  @override
  String get consentResetDone =>
      'Consentimiento restablecido: vuelve a solicitarlo para ver el formulario';

  @override
  String get consentGather =>
      'Solicitar consentimiento (mostrar formulario si es necesario)';

  @override
  String consentGatherResult(String arg1) {
    return 'Consentimiento listo: canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formulario de opciones de privacidad';

  @override
  String get fcmGetToken => 'Obtener token de FCM';

  @override
  String get fcmTokenCopied =>
      'Token de FCM copiado al portapapeles (token completo en logcat)';

  @override
  String get fcmTokenFailed => 'No se pudo obtener el token de FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase no configurado: añade app/google-services.json';

  @override
  String get fcmRequestPermission => 'Solicitar permiso de notificaciones';

  @override
  String get notifPermissionGranted => 'Permiso de notificaciones concedido';

  @override
  String get notifPermissionDenied => 'Permiso de notificaciones denegado';

  @override
  String get notifPermissionNotNeeded =>
      'No es necesario en versiones anteriores a Android 13';

  @override
  String get adAttribution => 'Anuncio';

  @override
  String get testAdLoading => 'Cargando anuncio…';

  @override
  String get testAdLoadFailed => 'No se pudo cargar el anuncio';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Recompensa obtenida: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
