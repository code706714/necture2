import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nacture2/core/routs/navigatoin.dart';
import 'package:nacture2/features/auth/view/login.dart';
import 'package:nacture2/features/auth/widget/ExpandableRow.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                  CircleAvatar(
                    child: SvgPicture.asset(
                            'assets/image/Group.svg',
                             width: 70,
                             height: 70,
                                    ),
                  ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:  [
                    Text("Amr khaled",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("amrdevelper200@gmail.com", style: TextStyle(color: Colors.grey)),
                  ],
                ),
                 Spacer(),
                 Icon(Icons.edit, color: Colors.green),
              ],
            ),
             SizedBox(height: 20),

              ExpandableRoww(
               title: "Orders",
               value: '',
              leadingIcon: Icons.shopping_bag_outlined, 
            ),
            ExpandableRoww(
              title: "My Details",
              value: '',
              leadingIcon: Icons.person_outline,
            ),
            ExpandableRoww(
              title: "Delivery Address",
              value: '',
              leadingIcon: Icons.location_on_outlined,
            ),
            ExpandableRoww(
              title: "Payment Methods",
              value: '',
              leadingIcon: Icons.credit_card,
            ),
            ExpandableRoww(
              title: "Promo Code",
              value: '',
              leadingIcon: Icons.discount_outlined,
            ),
            ExpandableRoww(
              title: "Notifications",
              value: '',
              leadingIcon: Icons.notifications_none,
            ),
             ExpandableRoww(
              title: "Help",
              value: '',
              leadingIcon: Icons.help_outline,
            ),
             ExpandableRoww(
              title: "About",
              value: '',
              leadingIcon: Icons.error_outline
            ),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {navigateAndReplace(context, LoginScreen());},
                icon:  Icon(Icons.logout, color: Colors.green),
                label:  Center(
                  child: Text("Log Out  ", style: 
                  TextStyle(
                    fontSize: 17,
                    color: Colors.green
                    )
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[200],
                  padding:  EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
