import 'package:flutter/material.dart';
import 'package:nacture2/core/routs/navigatoin.dart';
import 'package:nacture2/core/utils/colors.dart';
import 'package:nacture2/features/auth/view/finishorder.dart';
import 'package:nacture2/features/auth/widget/ExpandableRow.dart';

void showCheckoutBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return FractionallySizedBox(
        heightFactor: 0.55,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Checkout",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      ExpandableRoww(
                        title: "Delivery",
                        value: "Select Method",
                        leadingIcon: Icons.local_shipping_outlined,
                      ),
                      Divider(),
                      ExpandableRoww(
                        title: "Payment",
                        value: "",
                        leadingIcon: Icons.credit_card,
                        trailing: Icon(Icons.credit_card, color: Colors.blue),
                      ),
                      Divider(),
                      ExpandableRoww(
                        title: "Promo Code",
                        value: "Pick discount",
                        leadingIcon: Icons.discount_outlined,
                      ),
                      Divider(),
                      ExpandableRoww(
                        title: "          Total cost",
                        value: "13",
                      ),
                      SizedBox(height: 16),
                      Text.rich(
                        TextSpan(
                          text: 'By placing an order you agree to our ',
                          children: [
                            TextSpan(
                              text: 'Terms And Conditions',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        style: TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    navigateAndReplace(context, OrderSuccessScreen());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.mainColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Place Order",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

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
                      Icon(widget.leadingIcon, size: 20, color: Colors.black),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      widget.title,
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
                Row(
                  children: [
                    widget.trailing ??
                        Text(
                          widget.value,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                    const SizedBox(width: 8),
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
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ),
      ],
    );
  }
}
