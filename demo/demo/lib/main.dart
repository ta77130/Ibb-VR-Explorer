import 'package:flutter/material.dart';

void main() => runApp(const IbbApp());

class IbbApp extends StatelessWidget {
  const IbbApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مستكشف إب',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B7A43),
          brightness: Brightness.dark,
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class Place {
  final String name, desc, tip;
  final IconData icon;
  const Place(this.name, this.desc, this.tip, this.icon);
}

const places = [
  Place('جبلة - جامع الملكة أروى',
      'عاصمة الدولة الصليحية في القرن الحادي عشر، وفيها جامع الملكة أروى بنت أحمد الصليحي وضريحها، من أجمل المعالم التاريخية في اليمن.',
      'أفضل وقت للزيارة: الصباح الباكر قبل الزحمة.', Icons.mosque),
  Place('مدينة إب القديمة',
      'مدينة تاريخية ببيوت حجرية متلاصقة وأزقة ضيقة وأسواق شعبية، تعود مبانيها لمئات السنين.',
      'تمشَّ في السوق القديم وجرّب البن اليمني.', Icons.location_city),
  Place('منتزه المشنة',
      'منتزه أخضر يطل على مدينة إب، وجهة العائلات الأولى للتنزه والاستمتاع بالجو المعتدل طوال السنة.',
      'وقت الغروب الإطلالة خيالية.', Icons.park),
  Place('وادي بنا',
      'من أخصب وديان اليمن، تحفه المدرجات الزراعية الخضراء والقرى المعلقة على الجبال.',
      'موسم الأمطار في الصيف يخليه جنة خضراء.', Icons.water),
  Place('جبل بعدان',
      'جبل شاهق يطل على إب، مشهور بمدرجاته الزراعية وقراه الحجرية وجوّه البارد المنعش.',
      'خذ جاكيت، الجو فوق بارد حتى في الصيف.', Icons.terrain),
  Place('حصن حب',
      'قلعة تاريخية على قمة جبل في بعدان، كانت حصناً منيعاً وشاهداً على تاريخ المنطقة العسكري.',
      'الطلعة متعبة بس المنظر يستاهل.', Icons.castle),
  Place('نقيل سمارة',
      'طريق جبلي متعرج مشهور يربط إب بذمار، تحفه المنحدرات الخضراء والضباب في موسم الأمطار.',
      'سوق على مهلك، المنعطفات حادة والمنظر يشتت.', Icons.route),
  Place('العدين',
      'مدينة في وادٍ خصب غرب إب، مشهورة بزراعة البن والمانجو وطبيعتها الخضراء.',
      'جرّب مانجو العدين في موسمها.', Icons.agriculture),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مستكشف إب 🌿'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: places.length,
        itemBuilder: (context, i) {
          final p = places[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                radius: 28,
                child: Icon(p.icon, size: 28),
              ),
              title: Text(p.name,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Text(p.desc,
                  maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Directionality(
                    textDirection: TextDirection.rtl,
                    child: PlacePage(place: p),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class PlacePage extends StatelessWidget {
  final Place place;
  const PlacePage({super.key, required this.place});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(place.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Icon(place.icon, size: 110)),
            const SizedBox(height: 24),
            Text(place.name,
                style: const TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(place.desc, style: const TextStyle(fontSize: 18, height: 1.7)),
            const SizedBox(height: 24),
            Card(
              child: ListTile(
                leading: const Icon(Icons.lightbulb),
                title: const Text('نصيحة للزائر'),
                subtitle: Text(place.tip),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
