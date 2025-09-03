import 'package:flutter/material.dart';
import 'package:nacture2/core/utils/colors.dart';

class ExpandableRoww extends StatefulWidget {
  final String title;
  final String value;
  final Widget? trailing;
  final IconData? leadingIcon;

  const ExpandableRoww({
    super.key,
   required this.title,
   required this.value,
    this.trailing,
     this.leadingIcon,
  });

  @override
  State<ExpandableRoww> createState() => _ExpandableRowwState();
}

class _ExpandableRowwState extends State<ExpandableRoww> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    if (widget.leadingIcon != null) ...[
                      Icon(widget.leadingIcon, color: Colors.black),
                      SizedBox(width: 20),
                    ],
                    Text(
                      widget.title,
                      style:  TextStyle(fontSize: 17.5, color: AppColor.back),
                    ),
                  ],
                ),
                Row(
                  children: [
                    widget.trailing ??
                    SizedBox(width: 4),
                    Icon(
                      _expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      size: 20,
                      color: Colors.black,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (_expanded)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              "Expanded content for ${widget.title}",
              style: const TextStyle(fontSize: 14, color: AppColor.back),
            ),
          ),
      ],
    );
  }
}
