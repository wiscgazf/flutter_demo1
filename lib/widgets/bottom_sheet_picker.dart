import 'package:flutter/material.dart';

/// WeChat风格底部选择器 - 替代原生PopupMenuButton和DropdownButton
class BottomSheetPicker {
  /// 通用底部选择菜单
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required List<SheetOption<T>> options,
    bool showCancel = true,
    String cancelText = '取消',
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _PickerSheet(
        title: title,
        options: options,
        showCancel: showCancel,
        cancelText: cancelText,
      ),
    );
  }
}

class SheetOption<T> {
  final String label;
  final T value;
  final IconData? icon;
  final Color? color;
  final String? subtitle;
  const SheetOption({required this.label, required this.value, this.icon, this.color, this.subtitle});
}

class _PickerSheet<T> extends StatelessWidget {
  final String title;
  final List<SheetOption<T>> options;
  final bool showCancel;
  final String cancelText;
  const _PickerSheet({required this.title, required this.options, required this.showCancel, required this.cancelText});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 选项容器
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              // 标题
              if (title.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.grey.shade200, width: 0.5)),
                  ),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
                  ),
                ),
              // 选项列表
              ...List.generate(options.length, (i) {
                final opt = options[i];
                final isLast = i == options.length - 1;
                return Column(
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context, opt.value),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (opt.icon != null) ...[
                              Icon(opt.icon, size: 20, color: opt.color),
                              const SizedBox(width: 8),
                            ],
                            Flexible(
                              child: Column(
                                children: [
                                  Text(
                                    opt.label,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: opt.color ?? Colors.black87,
                                    ),
                                  ),
                                  if (opt.subtitle != null) ...[
                                    const SizedBox(height: 2),
                                    Text(
                                      opt.subtitle!,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (!isLast) Divider(height: 1, indent: 20, endIndent: 20, color: Colors.grey.shade200),
                  ],
                );
              }),
            ],
          ),
        ),
        if (showCancel) ...[
          const SizedBox(height: 8),
          // 取消按钮
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: InkWell(
              onTap: () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                alignment: Alignment.center,
                child: Text(
                  cancelText,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        // 底部安全区
        SizedBox(height: MediaQuery.of(context).padding.bottom),
      ],
    );
  }
}
