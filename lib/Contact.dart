import 'package:flutter/material.dart';

class Contact extends StatelessWidget {
  const Contact({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Contact us'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Container(
            width: 800,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Icon(Icons.contact_phone, size: 60, color: Colors.teal),
                const SizedBox(height: 16),
                const Text(
                  'تماس با ما',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 16),
                const Text(
                  'ما همیشه آماده‌ی پاسخگویی به سوالات، نظرات و پیشنهادات ارزشمند شما هستیم. '
                  'برای پیگیری سفارش‌ها، دریافت مشاوره، یا گزارش مشکلات، لطفاً از یکی از روش‌های زیر استفاده نمایید:',
                  style: TextStyle(fontSize: 16, height: 1.6),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 24),
                const Text(
                  '📧 ایمیل: support@example.com',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 8),
                const Text(
                  '📞 تلفن پشتیبانی: ۰۲۱-۱۲۳۴۵۶۷۸',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 8),
                const Text(
                  '📍 آدرس: نیشابور، خیابان ...',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 24),
                Center(
                  child: Image.asset(
                    'assets/images/shop.jpg',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}