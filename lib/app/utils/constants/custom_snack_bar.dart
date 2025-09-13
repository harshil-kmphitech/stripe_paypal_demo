import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';

class AppSnackBar extends GetSnackBar {
  const AppSnackBar.error({
    super.key,
    // super.title,
    super.message,
  }) : super(
          icon: const Icon(
            Icons.error_outline,
            color: Colors.red,
          ),
          borderColor: Colors.red,
          borderRadius: 10,
          padding: const EdgeInsets.all(12),
          duration: const Duration(seconds: 3),
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.symmetric(horizontal: 16),
        );
}
