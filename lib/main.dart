import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TestimonialApp());
}

class TestimonialApp extends StatelessWidget {
  const TestimonialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Testimonials',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const TestimonialScreen(),
    );
  }
}

class TestimonialScreen extends StatefulWidget {
  const TestimonialScreen({super.key});

  @override
  State<TestimonialScreen> createState() => _TestimonialScreenState();
}

class _TestimonialScreenState extends State<TestimonialScreen> {
  final List<Map<String, dynamic>> testimonials = [
    {
      'name': 'Sarah Johnson',
      'role': 'CEO, TechStart Inc.',
      'description':
          'This platform completely transformed our workflow. The intuitive design and powerful features helped us increase productivity by 200%. Absolutely outstanding!',
      'rating': 5,
      'imageAsset': 'https://i.pravatar.cc/150?img=47',
      'color': const Color(0xFF6C63FF),
    },
    {
      'name': 'Michael Chen',
      'role': 'Lead Developer',
      'description':
          'The best investment we have made this year. The customer support is exceptional and the product itself is world-class. Highly recommended to everyone.',
      'rating': 5,
      'imageAsset': 'https://i.pravatar.cc/150?img=68',
      'color': const Color(0xFFFF6584),
    },
    {
      'name': 'Emily Rodriguez',
      'role': 'Product Manager',
      'description':
          'We have been using this for over 2 years now. It has consistently delivered beyond our expectations. The analytics and reporting tools are game-changing.',
      'rating': 4,
      'imageAsset': 'https://i.pravatar.cc/150?img=23',
      'color': const Color(0xFF43D4A0),
    },
    {
      'name': 'David Kim',
      'role': 'Freelance Designer',
      'description':
          'As a freelancer, this tool has been a lifesaver. It simplifies my workflow, helps me stay organized, and impresses my clients every single time.',
      'rating': 5,
      'imageAsset': 'https://i.pravatar.cc/150?img=32',
      'color': const Color(0xFFFFB347),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Testimonials',
          style: TextStyle(
            color: Color(0xFF2D3436),
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: testimonials.length,
        itemBuilder: (context, index) {
          return TestimonialCard(
            testimonial: testimonials[index],
            index: index,
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(bottom: 16, top: 8),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Created by Habibun-najal K. Kayting',
                style: TextStyle(
                  fontSize: 12,
                  color: const Color(0xFFB0BEC5),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${DateTime.now().year} © All Rights Reserved',
                style: TextStyle(
                  fontSize: 10,
                  color: const Color(0xFFCFD8DC),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TestimonialCard extends StatelessWidget {
  final Map<String, dynamic> testimonial;
  final int index;

  const TestimonialCard({
    super.key,
    required this.testimonial,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final name = testimonial['name'] as String;
    final role = testimonial['role'] as String;
    final description = testimonial['description'] as String;
    final rating = testimonial['rating'] as int;
    final color = testimonial['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            offset: const Offset(0, 8),
            blurRadius: 25,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: Profile + Quote icon
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Image with border
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.network(
                      testimonial['imageAsset'] as String,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: color.withValues(alpha: 0.2),
                          child: Icon(
                            Icons.person,
                            color: color,
                            size: 30,
                          ),
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: color.withValues(alpha: 0.1),
                          child: const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                // Name, role, ratings
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3436),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        role,
                        style: TextStyle(
                          fontSize: 13,
                          color: color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      // Star Rating
                      Row(
                        children: List.generate(5, (starIndex) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 3),
                            child: Icon(
                              starIndex < rating
                                  ? Icons.star
                                  : Icons.star_border,
                              color: const Color(0xFFFFB347),
                              size: 18,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                // Quote icon bubble
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: FaIcon(
                    FontAwesomeIcons.quoteRight,
                    color: color,
                    size: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            // Description text
            Text(
              '"$description"',
              style: TextStyle(
                fontSize: 14,
                color: const Color(0xFF636E72),
                height: 1.6,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}