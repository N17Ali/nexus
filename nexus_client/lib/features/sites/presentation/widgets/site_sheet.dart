import 'package:flutter/material.dart';
import 'package:nexus/features/sites/domain/entities/site.dart';

class SiteSheet extends StatefulWidget {
  final Site? site;
  final Function(String name) onSave;
  const SiteSheet({super.key, this.site, required this.onSave});

  @override
  State<SiteSheet> createState() => _SiteSheetState();
}

class _SiteSheetState extends State<SiteSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.site?.name ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      widget.onSave(_nameController.text);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.site == null ? 'افزودن سایت جدید' : 'ویرایش سایت',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'نام سایت'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'نام سایت نمی تواند خالی باشد';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('انصراف'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _handleSave,
                  child: const Text('ذخیره'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
