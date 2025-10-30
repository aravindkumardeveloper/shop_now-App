import 'package:flutter/material.dart';
class PayBillScreen extends StatefulWidget {
  const PayBillScreen({super.key});

  @override
  State<PayBillScreen> createState() => _PayBillScreenState();
}

class _PayBillScreenState extends State<PayBillScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffc9d5da),
        title: const Text('Bill Payment', style: TextStyle(fontWeight: FontWeight.w500,color: Colors.blue,fontSize: 25.0)),
      ),
    );
  }
}
