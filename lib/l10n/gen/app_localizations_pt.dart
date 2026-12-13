// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get splashLoading => 'Carregando ...';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSubtitle => 'Selecione seu idioma';

  @override
  String get languageLoading => 'Carregando dados de idioma…';

  @override
  String get languageApplying => 'Aplicando idioma…';

  @override
  String get languageApplied => 'Alterações aplicadas!';

  @override
  String get onboarding1Title => 'Boas-vindas';

  @override
  String get onboarding1Desc =>
      'Uma visão rápida do que você pode fazer com o app.';

  @override
  String get onboarding2Title => 'Tudo em um só lugar';

  @override
  String get onboarding2Desc =>
      'Encontre rápido o que precisa e continue de onde parou.';

  @override
  String get onboardingTitle => 'Que jogos você joga?';

  @override
  String get onboardingSubtitle => 'Selecione pelo menos um para continuar';

  @override
  String get btnContinue => 'Continuar';

  @override
  String get btnNext => 'Próximo';

  @override
  String get btnDone => 'Concluir';

  @override
  String get startTitle => 'Tudo pronto!';

  @override
  String get startSubtitle => 'Toque em Jogar para começar.';

  @override
  String get btnPlay => 'Jogar';

  @override
  String get homeAdTestTitle => 'Teste de anúncios';

  @override
  String get homeAdTestSubtitle =>
      'Toque em um botão para carregar e ver cada formato de anúncio';

  @override
  String get homeSectionFullscreen => 'Anúncios em tela cheia';

  @override
  String get homeSectionInline => 'Anúncios embutidos';

  @override
  String get homeSectionNativeLayouts => 'Native layouts';

  @override
  String get adTypeInterstitial => 'Intersticial';

  @override
  String get adTypeRewarded => 'Premiado';

  @override
  String get adTypeRewardedInterstitial => 'Intersticial premiado';

  @override
  String get adTypeAppOpen => 'Abertura do app';

  @override
  String get adTypeBanner => 'Banner';

  @override
  String get adTypeNativeMedium => 'Nativo (médio)';

  @override
  String get adTypeNativeHorizontal => 'Nativo (horizontal)';

  @override
  String get adTypeNativeVideo => 'Nativo (vídeo)';

  @override
  String get btnCancel => 'Cancelar';

  @override
  String get cdBack => 'Voltar';

  @override
  String get cdClose => 'Fechar';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get cdSettings => 'Configurações';

  @override
  String get settingsTerms => 'Termos de Serviço';

  @override
  String get settingsPrivacyPolicy => 'Política de Privacidade';

  @override
  String get settingsRate => 'Avaliar app';

  @override
  String get settingsShare => 'Compartilhar app';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsFeedback => 'Feedback';

  @override
  String get settingsPrivacyOptions => 'Opções de privacidade';

  @override
  String settingsVersion(String arg1) {
    return 'Versão $arg1';
  }

  @override
  String shareAppText(String arg1, String arg2) {
    return 'Conheça o $arg1: $arg2';
  }

  @override
  String feedbackEmailSubject(String arg1) {
    return 'Feedback - $arg1';
  }

  @override
  String get exitTitle => 'Sair do app?';

  @override
  String get exitMessage => 'Tem certeza de que quer sair?';

  @override
  String get btnExit => 'Sair';

  @override
  String get homeSectionConsent => 'Teste de consentimento (UMP)';

  @override
  String get homeSectionFcm => 'Teste de push (FCM)';

  @override
  String get consentForceEea => 'Forçar região EEE (só debug)';

  @override
  String get consentReset => 'Redefinir consentimento';

  @override
  String get consentResetDone =>
      'Consentimento redefinido — colete de novo para ver o formulário';

  @override
  String get consentGather =>
      'Coletar consentimento (mostrar formulário se necessário)';

  @override
  String consentGatherResult(String arg1) {
    return 'Consentimento concluído — canRequestAds=$arg1';
  }

  @override
  String get consentPrivacyForm => 'Formulário de opções de privacidade';

  @override
  String get fcmGetToken => 'Obter token FCM';

  @override
  String get fcmTokenCopied =>
      'Token FCM copiado para a área de transferência (token completo no logcat)';

  @override
  String get fcmTokenFailed => 'Falha ao obter o token FCM';

  @override
  String get fcmNotConfigured =>
      'Firebase não configurado — adicione app/google-services.json';

  @override
  String get fcmRequestPermission => 'Pedir permissão de notificação';

  @override
  String get notifPermissionGranted => 'Permissão de notificação concedida';

  @override
  String get notifPermissionDenied => 'Permissão de notificação negada';

  @override
  String get notifPermissionNotNeeded => 'Não é preciso abaixo do Android 13';

  @override
  String get adAttribution => 'Anúncio';

  @override
  String get testAdLoading => 'Carregando anúncio…';

  @override
  String get testAdLoadFailed => 'Falha ao carregar o anúncio';

  @override
  String testAdRewardEarned(int arg1, String arg2) {
    return 'Recompensa recebida: $arg1 $arg2';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';
}
