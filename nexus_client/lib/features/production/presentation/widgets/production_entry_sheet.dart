import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';
import 'package:nexus/features/production/presentation/cubit/production_cubit.dart';
import 'package:nexus/features/sites/domain/entities/site.dart';

class ProductionEntrySheet extends StatefulWidget {
  const ProductionEntrySheet({super.key, required this.sites, this.entry});
  final List<Site> sites;
  final ProductionEntry? entry;

  @override
  State<ProductionEntrySheet> createState() => _ProductionEntrySheetState();
}

class _ProductionEntrySheetState extends State<ProductionEntrySheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _yearController;
  late TextEditingController _monthController;
  late TextEditingController _productionController;
  late TextEditingController _productionPlanController;
  late TextEditingController _feedController;
  late TextEditingController _feedPlanController;

  int? _selectedSiteId;
  late String _selectedSiteName;

  @override
  void initState() {
    super.initState();
    _yearController = TextEditingController(
      text: widget.entry?.year.toString() ?? '',
    );
    _monthController = TextEditingController(
      text: widget.entry?.month.toString() ?? '',
    );
    _productionController = TextEditingController(
      text: widget.entry?.production.toString() ?? '',
    );
    _productionPlanController = TextEditingController(
      text: widget.entry?.productionPlan.toString() ?? '',
    );
    _feedController = TextEditingController(
      text: widget.entry?.feed.toString() ?? '',
    );
    _feedPlanController = TextEditingController(
      text: widget.entry?.feedPlan.toString() ?? '',
    );
    _selectedSiteId = widget.entry?.siteId;
    _selectedSiteName = widget.entry?.siteName ?? '';
  }

  @override
  void dispose() {
    _yearController.dispose();
    _monthController.dispose();
    _productionController.dispose();
    _productionPlanController.dispose();
    _feedController.dispose();
    _feedPlanController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      final entry = ProductionEntry(
        id: widget.entry?.id ?? 0,
        siteId: _selectedSiteId!,
        siteName: _selectedSiteName,
        year: int.parse(_yearController.text),
        month: int.parse(_monthController.text),
        production: double.parse(_productionController.text),
        productionPlan: double.parse(_productionPlanController.text),
        feed: double.parse(_feedController.text),
        feedPlan: double.parse(_feedPlanController.text),
      );

      if (widget.entry == null) {
        context.read<ProductionCubit>().addEntry(entry);
      } else {
        context.read<ProductionCubit>().editEntry(entry);
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.entry == null
                    ? 'افزودن رکورد تولید'
                    : 'ویرایش رکورد تولید',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<int>(
                initialValue: _selectedSiteId,
                items: widget.sites.map((site) {
                  return DropdownMenuItem<int>(
                    value: site.id,
                    child: Text(site.name),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    final matchingSites = widget.sites.where(
                      (site) => site.id == value,
                    );
                    _selectedSiteName = matchingSites.first.name;
                    setState(() {
                      _selectedSiteId = value;
                    });
                  }
                },
                decoration: const InputDecoration(labelText: 'سایت'),
                validator: (value) =>
                    value == null ? 'لطفا یک سایت انتخاب کنید' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _yearController,
                decoration: const InputDecoration(labelText: 'سال'),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'ضروری';
                  }

                  final year = int.parse(value);

                  if (year < 1390 || year > 1499) {
                    return 'مقدار ماه صحیح نیست';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _monthController,
                decoration: const InputDecoration(labelText: 'ماه'),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(2),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'ضروری';
                  }

                  final month = int.parse(value);

                  if (month < 1 || month > 12) {
                    return 'مقدار ماه صحیح نیست';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _productionController,
                decoration: const InputDecoration(labelText: 'تولید'),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                validator: (v) => v!.isEmpty ? 'ضروری' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _productionPlanController,
                decoration: const InputDecoration(labelText: 'برنامه تولید'),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                validator: (v) => v!.isEmpty ? 'ضروری' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _feedController,
                decoration: const InputDecoration(labelText: 'خوراک'),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                validator: (v) => v!.isEmpty ? 'ضروری' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _feedPlanController,
                decoration: const InputDecoration(labelText: 'برنامه خوراک'),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                validator: (v) => v!.isEmpty ? 'ضروری' : null,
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
      ),
    );
  }
}
