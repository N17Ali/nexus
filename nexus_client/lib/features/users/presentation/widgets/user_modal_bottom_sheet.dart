import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:choice/choice.dart';
import 'package:nexus/core/utils/permission_translator.dart';
import 'package:nexus/features/users/domain/entities/user.dart';
import 'package:nexus/features/users/presentation/cubit/users_cubit.dart';

class UserModalBottomSheet extends StatefulWidget {
  final User? user;
  final List<String> allPermissions;
  const UserModalBottomSheet({
    super.key,
    this.user,
    required this.allPermissions,
  });

  static Future<void> show(
    BuildContext context, {
    User? user,
    required List<String> allPermissions,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      builder: (_) => BlocProvider.value(
        value: BlocProvider.of<UsersCubit>(context),
        child: UserModalBottomSheet(user: user, allPermissions: allPermissions),
      ),
    );
  }

  @override
  State<UserModalBottomSheet> createState() => _UserModalBottomSheetState();
}

class _UserModalBottomSheetState extends State<UserModalBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _usernameController;
  late TextEditingController _passwordController;
  late bool _isActive;
  late List<String> _selectedPermissions;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController(
      text: widget.user?.userName ?? '',
    );
    _passwordController = TextEditingController();
    _isActive = widget.user?.isActive ?? true;
    _selectedPermissions = widget.user?.permissions.cast<String>() ?? [];
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      final user = User(
        id: widget.user?.id ?? '',
        userName: _usernameController.text,
        password: _passwordController.text,
        permissions: _selectedPermissions,
        isActive: _isActive,
      );

      if (widget.user == null) {
        context.read<UsersCubit>().addUser(user);
      } else {
        context.read<UsersCubit>().editUser(user);
      }
      Navigator.of(context).pop();
    }
  }

  void _setSelectedPermissions(List<String> value) {
    setState(() => _selectedPermissions = value);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.user == null ? 'افزودن کاربر جدید' : 'ویرایش کاربر',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: 'نام کاربری'),
                validator: (v) => v!.isEmpty ? 'نام کاربری ضروری است' : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'کلمه عبور',
                  hintText: widget.user == null
                      ? 'ضروری'
                      : 'برای عدم تغییر خالی بگذارید',
                ),
                obscureText: true,
                validator: (v) => widget.user == null && v!.isEmpty
                    ? 'کلمه عبور ضروری است'
                    : null,
              ),
              const SizedBox(height: 16),
              _buildPermissionChips(),
              if (widget.user != null)
                SwitchListTile(
                  hoverColor: Colors.transparent,
                  title: const Text('فعال'),
                  contentPadding: EdgeInsets.zero,
                  value: _isActive,
                  onChanged: (bool value) {
                    setState(() {
                      _isActive = value;
                    });
                  },
                ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  TextButton(
                    child: const Text('انصراف'),
                    onPressed: () => Navigator.of(context).pop(),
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

  Widget _buildPermissionChips() {
    return InlineChoice<String>(
      clearable: true,
      multiple: true,
      value: _selectedPermissions,
      onChanged: _setSelectedPermissions,
      itemCount: widget.allPermissions.length,
      itemBuilder: (state, i) {
        final permission = widget.allPermissions[i];
        return ChoiceChip(
          selected: state.selected(permission),
          onSelected: state.onSelected(permission),
          label: Text(translatePermissionToPersian(permission)),
        );
      },
      listBuilder: ChoiceList.createWrapped(
        spacing: 10,
        runSpacing: 10,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      ),
    );
  }
}
