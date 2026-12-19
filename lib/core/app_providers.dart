import 'package:fintrack/controller/controller/common_provider.dart';
import 'package:fintrack/controller/controller/imagepicker_provider.dart/image_picker_provider.dart';
import 'package:fintrack/controller/controller/theme/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppProviders extends StatelessWidget {
  final Widget child;
  const AppProviders({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        //! common
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => ImagePickerProvider()),
        ChangeNotifierProvider(create: (_) => CommonProvider()),
      ],
      child: child,
    );
  }
}
