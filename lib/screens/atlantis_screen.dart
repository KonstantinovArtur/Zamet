import 'package:flutter/material.dart';

class AtlantisScreen extends StatelessWidget {
  const AtlantisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const pageBg = Color(0xFFF4F4F4);
    const purple = Color(0xFF3C2E7A);
    const purpleDeep = Color(0xFF2B1E63);
    const chipBg = Color(0xFF2F2461);
    const orange = Color(0xFFFF8A2A);

    return Scaffold(
      backgroundColor: pageBg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
          children: [
        
            Stack(
              clipBehavior: Clip.none,
              children: [
                ClipPath(
                  clipper: _BottomCurveClipper(),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: Image.asset(
                      'assets/images/atlantis_header.png',
                      height: 280,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

        
                Positioned(
                  left: 14,
                  top: 14,
                  child: _CircleIconButton(
                    icon: Icons.arrow_back,
                    onTap: () => Navigator.pop(context),
                  ),
                ),

             
                Positioned(
                  left: 0,
                  right: 0,
                  top: 170,
                  child: Center(
                    child: Container(
                      height: 78,
                      width: 78,
                      decoration: BoxDecoration(
                        color: orange,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 6),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 18,
                            offset: Offset(0, 10),
                            color: Color(0x22000000),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 38,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              'Secrets of Atlantis',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Color(0xFF111111),
              ),
            ),

            const SizedBox(height: 10),

         
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: orange, width: 1),
                ),
                child: const Text(
                  'Follow',
                  style: TextStyle(
                    color: orange,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

         
            Container(
              decoration: BoxDecoration(
                color: purple,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
           
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                      
                            ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Image.asset(
                                'assets/images/host_avatar.png',
                                height: 44,
                                width: 44,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),

                         
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Text(
                                        'Codin',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: chipBg,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: const Text(
                                          'Host',
                                          style: TextStyle(
                                            color: Color(0xFFEAE7FF),
                                            fontWeight: FontWeight.w800,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'The Secrets of Atlantis podcast is designed for all fantasy enthusiasts, everything from debunking underwat... ',
                                    style: TextStyle(
                                      color: Color(0xFFEAE7FF),
                                      fontSize: 13,
                                      height: 1.35,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const Text(
                                    'see more',
                                    style: TextStyle(
                                      color: Color(0xFFEAE7FF),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 8),

                       
                            const Padding(
                              padding: EdgeInsets.only(top: 8),
                              child: Icon(Icons.notifications_none, color: Colors.white),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                     
                        Row(
                          children: [
                            _InfoChip(
                              bg: chipBg,
                              child: Row(
                                children: const [
                                  Text(
                                    '4.8',
                                    style: TextStyle(
                                      color: Color(0xFFEAE7FF),
                                      fontWeight: FontWeight.w900,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(Icons.star_rounded, color: Color(0xFFEAE7FF), size: 14),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            const _InfoChip(
                              bg: chipBg,
                              child: Text(
                                '(10)',
                                style: TextStyle(
                                  color: Color(0xFFEAE7FF),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              '·',
                              style: TextStyle(
                                color: Color(0xFFCEC7FF),
                                fontSize: 18,
                                height: 1,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const _InfoChip(
                              bg: chipBg,
                              child: Text(
                                'Fantasy',
                                style: TextStyle(
                                  color: Color(0xFFEAE7FF),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const Spacer(),
                          ],
                        ),
                      ],
                    ),
                  ),

                
                  Container(
                    decoration: const BoxDecoration(
                      color: purpleDeep,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(22),
                        bottomRight: Radius.circular(22),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        _AvatarStack(borderColor: purpleDeep),
                        const Spacer(),
                        Row(
                          children: const [
                            Icon(Icons.wifi_tethering, color: Color(0xFFFF5A5A), size: 18),
                            SizedBox(width: 6),
                            Text(
                              'Live',
                              style: TextStyle(
                                color: Color(0xFFFF5A5A),
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

          
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD52A),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    height: 56,
                    width: 56,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/invite_icon.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Text(
                      'Invite your friends to join',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const Icon(Icons.share, color: Colors.black),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
  
    const cut = 18.0; 
    const lift = 10.0; 

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(0, size.height - cut)
      ..quadraticBezierTo(
        size.width / 2,
        size.height - cut - lift,
        size.width,
        size.height - cut,
      )
      ..lineTo(size.width, 0)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        height: 38,
        width: 38,
        decoration: const BoxDecoration(
          color: Color(0xFFEFEFEF),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final Widget child;
  final Color bg;
  const _InfoChip({required this.child, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
  }
}

class _AvatarStack extends StatelessWidget {
  final Color borderColor;
  const _AvatarStack({required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 32,
      child: Stack(
        children: [
          _circle(0, const Color(0xFFB8B8B8)),
          _circle(22, const Color(0xFF9FD3FF)),
          _circle(44, const Color(0xFFB0FFB9)),
          _circle(66, const Color(0xFFFFC49F)),
          Positioned(
            left: 88,
            top: 0,
            child: Container(
              height: 32,
              width: 32,
              decoration: const BoxDecoration(
                color: Color(0xFFFF8A2A),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text(
                  '+10',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circle(double left, Color color) {
    return Positioned(
      left: left,
      top: 0,
      child: Container(
        height: 32,
        width: 32,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: borderColor, width: 2),
        ),
      ),
    );
  }
}
