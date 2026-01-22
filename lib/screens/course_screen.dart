import 'package:flutter/material.dart';

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF6F7FF);
    const primary = Color(0xFF4C63FF);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 110),
              children: [
              
                Row(
                  children: [
                    _IconBtn(
                      icon: Icons.arrow_back_ios_new_rounded,
                      onTap: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      '3D Design Basic',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

             
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    'assets/images/course_header.png',
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 14),

           
                Row(
                  children: const [
                    _MiniBadge(icon: Icons.people_alt_rounded, text: '4.569'),
                    SizedBox(width: 10),
                    _MiniBadge(icon: Icons.star_rounded, text: '4.9'),
                    SizedBox(width: 10),
                    _TextBadge(text: 'Best Seller', filled: true),
                  ],
                ),

                const SizedBox(height: 14),

                const Text(
                  '3D Design Basic',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                ),

                const SizedBox(height: 10),

                const Text(
                  'In this course you will learn how to build a space to a 3-dimensional product. There are 24 premium learning videos for you.',
                  style: TextStyle(
                    height: 1.45,
                    color: Color(0xFF4E4E4E),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 18),

            
                Row(
                  children: [
                    const Text(
                      '24 Lessons (20 hours)',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'See all',
                        style: TextStyle(
                          color: primary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

         
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 18,
                        offset: Offset(0, 10),
                        color: Color(0x14000000),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/course_lesson.png',
                          height: 52,
                          width: 52,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Introduction to 3D',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '20 mins',
                              style: TextStyle(
                                color: Color(0xFF8C8C8C),
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 26,
                        width: 26,
                        decoration: BoxDecoration(
                          border: Border.all(color: primary, width: 2),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Icon(Icons.check, size: 16, color: primary),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

        
            Positioned(
              left: 18,
              right: 18,
              bottom: 16,
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [Color(0xFF5A67FF), Color(0xFF3D4CFF)],
                  ),
                ),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: const Text(
                    'Enroll - \$24.99',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFEFF1FF),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }
}

class _MiniBadge extends StatelessWidget {
  final IconData icon;
  final String text;
  const _MiniBadge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF1FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: const Color(0xFF4C63FF)),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              color: Color(0xFF4C63FF),
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _TextBadge extends StatelessWidget {
  final String text;
  final bool filled;
  const _TextBadge({required this.text, required this.filled});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF4C63FF);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: filled ? primary : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 12.5,
          color: filled ? Colors.white : primary,
        ),
      ),
    );
  }
}
