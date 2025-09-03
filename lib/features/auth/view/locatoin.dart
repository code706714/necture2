import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nacture2/core/routs/navigatoin.dart';
import 'package:nacture2/core/utils/colors.dart';
import 'package:nacture2/features/auth/view/login.dart';
import 'package:nacture2/features/auth/widget/textfield.dart';


class LocationScreen extends StatelessWidget {
   LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading:  BackButton(color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SvgPicture.asset(
        'assets/image/illustration.svg',
         width: 200,
         height: 200,
      ), 
               SizedBox(height: 24),
               Text(
                "Select Your Location",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
               SizedBox(height: 8),
              Text(
                "Switch on your location to stay in tune with what's happening in your area",
                textAlign: TextAlign.center,
              ),
             SizedBox(height: 40),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Address", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
               SizedBox(height: 10),
              CustomTextField(
                hint: "Cairo, Egypt",
              ),
             SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  navigateAndReplace(context, LoginScreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.mainColor,
                  minimumSize:  Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child:  Text("Submit", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
