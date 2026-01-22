import 'package:flutter/material.dart';
import 'atlantis_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF7F7F7);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
          children: [
          
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/home_header.png', 
                height: 210,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 14),

            
            const Text(
              'Peter Mach',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF8C8C8C),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 6),

           
            const Text(
              'Mind Deep Relax',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 10),

       
            const Text(
              'Join the Community as we prepare over 33 days to relax and feel joy with the mind and happnies session across the World.',
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 18),

           
            SizedBox(
              height: 54,
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.play_arrow_rounded, size: 22),
                label: const Text(
                  'Play Next Session',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF039EA2),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

       
            InkWell(
  borderRadius: BorderRadius.circular(12),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AtlantisScreen()),
    );
  },
  child: const _SessionTile(
    color: Color(0xFF2E6CF6),
    title: 'Sweet Memories',
    subtitle: 'December 29 Pre-Launch',
  ),
),

            const _Divider(),

            const _SessionTile(
              color: Color(0xFF039EA2),
              title: 'A Day Dream',
              subtitle: 'December 29 Pre-Launch',
            ),
            const _Divider(),

            const _SessionTile(
              color: Color(0xFFF2A23A),
              title: 'Mind Explore',
              subtitle: 'December 29 Pre-Launch',
            ),
          ],
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 68),
      child: Divider(height: 18, thickness: 1, color: Color(0xFFEAEAEA)),
    );
  }
}

class _SessionTile extends StatelessWidget {
  final Color color;
  final String title;
  final String subtitle;

  const _SessionTile({
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
     
        Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.play_arrow_rounded, color: Colors.white),
        ),

        const SizedBox(width: 14),

       
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: Color(0xFF9A9A9A),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

     
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.more_horiz, color: Color(0xFFB3B3B3)),
        ),
      ],
    );
  }
}
