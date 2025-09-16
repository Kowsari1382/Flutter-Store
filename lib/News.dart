import 'package:flutter/material.dart';

class News extends StatelessWidget {
  const News({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 800,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              'اخبار فروشگاه',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.right,
            ),
            SizedBox(height: 16),
            Text(
              '📰 به اطلاع مشتریان عزیز می‌رسانیم که به مناسبت عید قربان، تمامی محصولات تا پایان هفته با تخفیف ویژه عرضه خواهند شد.',
              style: TextStyle(fontSize: 16, height: 1.8),
              textAlign: TextAlign.right,
            ),
            SizedBox(height: 12),
            Text(
              '📦 همچنین سرویس ارسال رایگان برای سفارش‌های بالای ۵۰۰ هزار تومان فعال شده است.',
              style: TextStyle(fontSize: 16, height: 1.8),
              textAlign: TextAlign.right,
            ),
            SizedBox(height: 12),
            Text(
              '⏰ ساعات کاری پشتیبانی در ایام تعطیلات از ۹ صبح تا ۵ عصر می‌باشد.',
              style: TextStyle(fontSize: 16, height: 1.8),
              textAlign: TextAlign.right,
            ),
          ],
        ),
      ),
    );
  }
}
