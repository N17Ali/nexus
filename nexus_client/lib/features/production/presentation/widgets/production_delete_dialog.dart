import 'package:flutter/material.dart';

class ProductionDeleteDialog extends StatelessWidget {
  final VoidCallback onConfirm;

  const ProductionDeleteDialog({super.key, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تایید حذف', style: TextStyle(fontFamily: 'Vazirmatn')),
      content: const Text(
        'آیا از حذف این رکورد اطمینان دارید؟',
        style: TextStyle(fontFamily: 'Vazirmatn'),
      ),
      actions: [
        TextButton(
          child: const Text(
            'انصراف',
            style: TextStyle(fontFamily: 'Vazirmatn'),
          ),
          onPressed: () {
            if (context.mounted) {
              Navigator.of(context).pop();
            }
          },
        ),
        ElevatedButton(
          onPressed: onConfirm,
          child: const Text('حذف', style: TextStyle(fontFamily: 'Vazirmatn')),
        ),
      ],
    );
  }
}
