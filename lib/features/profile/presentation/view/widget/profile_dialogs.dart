import 'package:flutter/material.dart';

extension Tr on BuildContext {
  String t(String en, String ar) =>
      Localizations.localeOf(this).languageCode == 'ar' ? ar : en;
}

Future<T?> pickOption<T>(BuildContext context, Map<T, String> options, T current) =>
    showModalBottomSheet<T>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: .min,
          children: [
            for (final o in options.entries)
              ListTile(
                title: Text(o.value),
                trailing: o.key == current ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(context, o.key),
              ),
          ],
        ),
      ),
    );

Future<bool> confirm(BuildContext context, String title, String message) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.t('Cancel', 'إلغاء')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.t('Confirm', 'تأكيد')),
          ),
        ],
      ),
    ) ??
    false;

Future<String?> askName(BuildContext context, String current) {
  var name = current;
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.t('Edit profile', 'تعديل الملف الشخصي')),
      content: TextFormField(
        initialValue: current,
        onChanged: (v) => name = v,
        decoration: InputDecoration(labelText: context.t('Name', 'الاسم')),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, name.trim()),
          child: Text(context.t('Save', 'حفظ')),
        ),
      ],
    ),
  );
}
