import 'package:flutter/material.dart';

class OrganizerScreen extends StatelessWidget {
  const OrganizerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF4C63FF);
    const bg = Color(0xFFF7F8FF);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
          children: [
          
            Row(
              children: [
                _IconBtn(
                  icon: Icons.arrow_back_ios_new_rounded,
                  onTap: () => Navigator.pop(context),
                ),
                const SizedBox(width: 10),
                const Text(
                  'Organizer',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                ),
                const Spacer(),
                _IconBtn(
                  icon: Icons.more_vert_rounded,
                  onTap: () {},
                  bg: const Color(0xFFEFF1FF),
                  fg: primary,
                ),
              ],
            ),

            const SizedBox(height: 22),

           
            Center(
              child: Container(
                height: 92,
                width: 92,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFE9ECFF),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/organizer_avatar.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            const Center(
              child: Text(
                'Albert Flores',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
              ),
            ),

            const SizedBox(height: 18),

           
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: const [
                  Expanded(child: _Stat(value: '2.368', label: 'Followers')),
                  _VLine(),
                  Expanded(child: _Stat(value: '346', label: 'Following')),
                  _VLine(),
                  Expanded(child: _Stat(value: '13', label: 'Events')),
                ],
              ),
            ),

            const SizedBox(height: 16),

         
            Row(
              children: [
                Expanded(
                  child: _PillAction(
                    text: 'Follow',
                    icon: Icons.person_add_alt_1_rounded,
                    filled: true,
                    color: primary,
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _PillAction(
                    text: 'Messages',
                    icon: Icons.chat_bubble_outline_rounded,
                    filled: false,
                    color: primary,
                    onTap: () {},
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

          
            Row(
              children: const [
                Expanded(child: _TabChip(text: 'About', selected: true)),
                SizedBox(width: 10),
                Expanded(child: _TabChip(text: 'Events', selected: false)),
                SizedBox(width: 10),
                Expanded(child: _TabChip(text: 'Reviews', selected: false)),
              ],
            ),

            const SizedBox(height: 18),

            const Text(
              'About',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),

            const Text(
              'Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
              style: TextStyle(
                height: 1.45,
                color: Color(0xFF5B5B5B),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 10),

            GestureDetector(
              onTap: () {},
              child: const Text(
                'Read more...',
                style: TextStyle(
                  color: primary,
                  fontWeight: FontWeight.w900,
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
  final Color bg;
  final Color fg;

  const _IconBtn({
    required this.icon,
    required this.onTap,
    this.bg = Colors.transparent,
    this.fg = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: fg),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;

  const _Stat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            color: Color(0xFF7A7A7A),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _VLine extends StatelessWidget {
  const _VLine();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      color: const Color(0xFFE9E9E9),
    );
  }
}

class _PillAction extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool filled;
  final Color color;
  final VoidCallback onTap;

  const _PillAction({
    required this.text,
    required this.icon,
    required this.filled,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: filled ? color : Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: filled ? null : Border.all(color: color, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: filled ? Colors.white : color),
            const SizedBox(width: 8),
            Text(
              text,
              style: TextStyle(
                color: filled ? Colors.white : color,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String text;
  final bool selected;

  const _TabChip({required this.text, required this.selected});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF4C63FF);

    return Container(
      height: 42,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? primary : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: selected ? null : Border.all(color: primary, width: 1.5),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : primary,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
