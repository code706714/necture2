import 'package:flutter/material.dart';
import 'package:nacture2/core/routs/navigatoin.dart';
import 'package:nacture2/features/auth/view/locatoin.dart';

class PhoneNumberScreen extends StatefulWidget {
  const PhoneNumberScreen({super.key});

  @override
  State<PhoneNumberScreen> createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends State<PhoneNumberScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();

  void _validateAndSubmit() {
    if (_formKey.currentState!.validate()) {
      navigateTo(context, LocationScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/image/Mask Group.png',
                fit: BoxFit.cover,
              ),
               SizedBox(height: 20),
              Text(
                "Enter your mobile number",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
               SizedBox(height: 30),
              Form(
                key: _formKey,
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.grey.shade300, width: 1),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.flag, size: 20),
                          SizedBox(width: 6),
                          Text("+20"),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.number,
                        maxLength: 11,
                        decoration:  InputDecoration(
                          labelText: "Mobile Number",
                          counterText: "",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your phone number';
                          } else if (value.length != 11) {
                            return 'Phone number must be 11 digits';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ),
               SizedBox(height: 40),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: _validateAndSubmit,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    padding:  EdgeInsets.all(12),
                    child:  Icon(Icons.arrow_forward, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
