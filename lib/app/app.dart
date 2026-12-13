import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/ads/ads_master.dart';
import '../core/locale/app_language.dart';
import '../core/locale/locale_cubit.dart';
import '../l10n/gen/app_localizations.dart';
import 'router.dart';
import 'theme.dart';

class AdmobBaseApp extends StatelessWidget {
  const AdmobBaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AdsMaster>.value(value: AdsMaster.instance),
        BlocProvider(create: (_) => LocaleCubit()),
      ],
      child: BlocBuilder<LocaleCubit, String>(
        builder: (context, code) => MaterialApp.router(
          onGenerateTitle: (context) => 'AdmobBase',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          locale: localeForCode(code),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          routerConfig: appRouter,
        ),
      ),
    );
  }
}
