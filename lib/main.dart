// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/app.dart';
import 'core/appprovider.dart';

void main() {
  runApp(
    // تغليف جذر التطبيق بالكامل لتغذية جميع الشاشات بالحالة والبيانات
    ChangeNotifierProvider(
      create: (context) => AppProvider(),
      child: const TaizDigitalGatewayApp(),
    ),
  );
}