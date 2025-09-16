import 'package:flutter/material.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('About us'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Icon(Icons.shopping_cart, size: 80, color: Colors.teal),
            const SizedBox(height: 16),
            const Text(
              'به فروشگاه آنلاین ما خوش آمدید',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    'معرفی',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.right,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'فروشگاه آنلاین ما با هدف ارائه‌ی تجربه‌ای آسان، سریع و مطمئن از خرید اینترنتی راه‌اندازی شده است. '
                    'در این فروشگاه می‌توانید انواع کالاها از جمله محصولات دیجیتال، پوشاک، لوازم خانگی، لوازم آرایشی و بهداشتی، کتاب، لوازم تحریر، مواد غذایی و بسیاری موارد دیگر را با بهترین کیفیت و قیمت مناسب تهیه کنید.\n\n'
                    'هدف ما فراهم‌کردن بستری امن، حرفه‌ای و کاربرپسند برای مشتریان عزیز در سراسر کشور است. تیم پشتیبانی ما همواره آماده پاسخگویی به نیازهای شماست تا تجربه‌ای رضایت‌بخش از خرید آنلاین داشته باشید.\n\n'
                    'با ما، خرید آنلاین را ساده‌تر و هوشمندانه‌تر تجربه کنید.',
                    style: TextStyle(fontSize: 16, height: 1.7),
                    textAlign: TextAlign.right,
                  ),
                  SizedBox(height: 24),
                  Text(
                    '— تیم فروشگاه آنلاین',
                    style: TextStyle(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
