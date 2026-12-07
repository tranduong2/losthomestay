import 'package:flutter/material.dart';

import '../../utils/app_theme.dart';

const _aboutBackground = Color(0xFF060913);
const _aboutPanel = Color(0xFF080C17);
const _aboutAccent = Color(0xFF6764E8);
const _aboutSoftText = Color(0xFF9AA2B3);

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _hotelImage =
      'https://images.unsplash.com/photo-1564501049412-61c2a3083791?auto=format&fit=crop&w=1400&q=85';

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: _aboutBackground,
      child: DefaultTextStyle.merge(
        style: const TextStyle(decoration: TextDecoration.none),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            _hero(context),
            _testimonials(context),
            _footer(context),
          ],
        ),
      ),
    );
  }

  Widget _hero(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 1100;
          final mobile = constraints.maxWidth < 600;
          final contentWidth = constraints.maxWidth < 1360
              ? constraints.maxWidth
              : 1360.0;
          final horizontal = wide ? 54.0 : (mobile ? 20.0 : 32.0);

          final story = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'VỀ CHÚNG TÔI',
                style: TextStyle(
                color: _aboutAccent,
                  fontSize: 13,
                  letterSpacing: 4,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'LOST Đà Lạt',
                style: TextStyle(
                  color: AppTheme.ink,
                  fontFamily: 'serif',
                  fontSize: wide ? 48 : (mobile ? 30 : 40),
                  height: 1.06,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Giữa thành phố ngàn thông, LOST Đà Lạt là nơi bạn có thể chậm lại, hít thở không khí trong lành và tận hưởng một kỳ nghỉ thật riêng. Không gian boutique ấm áp kết hợp tiện nghi hiện đại để mỗi ngày ở đây đều nhẹ nhàng như ở nhà.',
                style: TextStyle(
                    color: _aboutSoftText,
                    fontSize: mobile ? 14 : 15,
                    height: 1.65),
              ),
              const SizedBox(height: 16),
              Text(
                'Từ buổi sáng se lạnh bên tách cà phê đến những tối quây quần giữa rừng thông, đội ngũ của chúng tôi luôn chăm chút từng chi tiết để chuyến đi của bạn trở thành một kỷ niệm đẹp.',
                style: TextStyle(
                    color: _aboutSoftText,
                    fontSize: mobile ? 14 : 15,
                    height: 1.65),
              ),
            ],
          );

          final image = ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: SizedBox(
              height: wide ? 520 : (mobile ? 240 : 340),
              width: double.infinity,
              child: Image.network(
                _hotelImage,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFF18233D),
                  alignment: Alignment.center,
                  child: const Icon(Icons.apartment_rounded,
                      size: 72, color: AppTheme.primary),
                ),
              ),
            ),
          );

          return Container(
            color: _aboutBackground,
            padding: EdgeInsets.symmetric(
                horizontal: horizontal, vertical: wide ? 76 : 42),
            child: Center(
              child: SizedBox(
                width: contentWidth,
                child: wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(child: story),
                          const SizedBox(width: 64),
                          Expanded(child: image),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [story, const SizedBox(height: 34), image],
                      ),
              ),
            ),
          );
        },
      );

  Widget _testimonials(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 850;
          final cards = const [
            _ReviewCard(
              quote:
                  '“Không gian rất ấm cúng, thức dậy giữa rừng thông thật dễ chịu.”',
              name: 'Kỳ nghỉ giữa rừng thông',
            ),
            _ReviewCard(
              quote: '“Phòng sạch sẽ, bài trí đẹp và mọi thứ đều rất chu đáo.”',
              name: 'Một chốn nghỉ thật nhẹ nhàng',
            ),
            _ReviewCard(
              quote:
                  '“Buổi sáng Đà Lạt se lạnh, nhâm nhi cà phê ở đây thật tuyệt.”',
              name: 'Hẹn gặp lại Đà Lạt',
            ),
          ];

          return Container(
            color: const Color(0xFF090E1B),
            padding: EdgeInsets.symmetric(
                horizontal: wide ? 54 : (constraints.maxWidth < 600 ? 18 : 32),
                vertical: wide ? 58 : (constraints.maxWidth < 600 ? 36 : 44)),
            child: Center(
              child: SizedBox(
                width: 1360,
                child: Column(
                  children: [
                    Text(
                      'Khách hàng nói gì',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppTheme.ink,
                        fontFamily: 'serif',
                        fontSize: wide ? 32 : (constraints.maxWidth < 600 ? 25 : 28),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 38),
                    if (wide)
                      Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (var i = 0; i < cards.length; i++) ...[
                            if (i > 0) const SizedBox(width: 24),
                            Expanded(child: cards[i]),
                          ],
                        ],
                      )
                    else
                      Column(
                        children: [
                          for (var i = 0; i < cards.length; i++) ...[
                            if (i > 0) const SizedBox(height: 16),
                            cards[i],
                          ],
                        ],
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      );

  Widget _footer(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 1100;
          final mobile = constraints.maxWidth < 600;
          final horizontal = wide ? 54.0 : (mobile ? 20.0 : 32.0);
          final contentWidth = constraints.maxWidth - horizontal * 2;
          final footerColumns = [
            SizedBox(
              width: mobile ? contentWidth : 300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const CircleAvatar(
                      radius: 23,
                      backgroundColor: Color(0x555B55CC),
                      child: Icon(Icons.nightlight_round,
                          color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Text('LOST Đà Lạt',
                        style: TextStyle(
                            color: AppTheme.ink,
                            fontFamily: 'serif',
                            fontSize: 19,
                            fontWeight: FontWeight.w700)),
                  ]),
                  const SizedBox(height: 18),
                  const Text(
                    'Boutique hotel dành cho những tâm hồn muốn tìm lại nhịp sống chậm giữa ngàn thông.',
                    style: TextStyle(
                        color: Color(0xFFD3D8F2), fontSize: 12, height: 1.55),
                  ),
                ],
              ),
            ),
            _FooterColumn(
              width: mobile ? contentWidth : null,
              title: 'Thông tin liên hệ',
              items: [
                (Icons.location_on_outlined, 'Đà Lạt, Lâm Đồng, Việt Nam'),
                (Icons.phone_outlined, '1900 1234'),
                (Icons.mail_outline, 'stay@lostdalat.vn'),
              ],
            ),
            _LinksColumn(width: mobile ? contentWidth : null, onNavigate: (route) {
              if (route == '/about') return;
              Navigator.of(context).pushNamed(route);
            }),
            _SocialColumn(width: mobile ? contentWidth : null),
          ];

          return Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xFF171A58), Color(0xFF393094), Color(0xFF06477E)],
              ),
            ),
            padding: EdgeInsets.symmetric(
                horizontal: horizontal, vertical: mobile ? 38 : 52),
            child: Center(
              child: SizedBox(
                width: 1360,
                child: Column(
                  children: [
                    if (wide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: footerColumns,
                      )
                    else
                      Wrap(
                        spacing: 36,
                        runSpacing: 34,
                        children: footerColumns,
                      ),
                    const SizedBox(height: 38),
                    const Divider(color: Color(0x66FFFFFF)),
                    const SizedBox(height: 18),
                    Align(
                      alignment: Alignment.centerLeft,
                    child: Text('© 2026 LOST Đà Lạt. Find yourself in the mist.',
                          style: TextStyle(
                              color: Color(0xFFD3D8F2),
                              fontSize: mobile ? 10 : 11)),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.quote, required this.name});
  final String quote;
  final String name;

  @override
  Widget build(BuildContext context) => Container(
        constraints: const BoxConstraints(minHeight: 190),
        padding: EdgeInsets.all(MediaQuery.sizeOf(context).width < 600 ? 20 : 28),
        decoration: BoxDecoration(
          color: _aboutPanel,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFF202638)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                for (var i = 0; i < 5; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: Icon(Icons.star_rounded,
                        size: 21, color: _aboutAccent),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Text(quote,
                style: TextStyle(
                    color: AppTheme.ink,
                    fontFamily: 'serif',
                    fontSize: MediaQuery.sizeOf(context).width < 600 ? 15 : 16,
                    height: 1.45,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 18),
            Text(name,
                style: const TextStyle(
                    color: _aboutSoftText,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      );
}

class _FooterColumn extends StatelessWidget {
  const _FooterColumn({this.width, required this.title, required this.items});
  final double? width;
  final String title;
  final List<(IconData, String)> items;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: width ?? 260,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _footerTitle(title),
            const SizedBox(height: 18),
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 13),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(item.$1, size: 19, color: const Color(0xFFD3D8F2)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(item.$2,
                          style: const TextStyle(
                              color: Color(0xFFD3D8F2),
                              fontSize: 12,
                              height: 1.4)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
}

class _LinksColumn extends StatelessWidget {
  const _LinksColumn({this.width, required this.onNavigate});
  final double? width;
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: width ?? 190,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _footerTitle('Liên kết'),
            const SizedBox(height: 12),
            for (final item in const [
              ('Danh sách phòng', '/rooms'),
              ('Dịch vụ', '/services'),
              ('Giới thiệu', '/about'),
              ('Trang cá nhân', '/profile'),
            ])
              TextButton(
                onPressed: () => onNavigate(item.$2),
                style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFD3D8F2),
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.none,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    alignment: Alignment.centerLeft),
                child: Text(item.$1),
              ),
          ],
        ),
      );
}

class _SocialColumn extends StatelessWidget {
  const _SocialColumn({this.width});
  final double? width;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: width ?? 170,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _footerTitle('Kết nối'),
            const SizedBox(height: 18),
            Row(
              children: [
                _socialButton(Icons.facebook),
                const SizedBox(width: 12),
                _socialButton(Icons.camera_alt_outlined),
                const SizedBox(width: 12),
                _socialButton(Icons.play_arrow_rounded),
              ],
            ),
          ],
        ),
      );

  Widget _socialButton(IconData icon) => CircleAvatar(
        radius: 24,
        backgroundColor: const Color(0x44FFFFFF),
        child: Icon(icon, color: Colors.white, size: 21),
      );
}

Widget _footerTitle(String title) => Text(
      title,
                style: TextStyle(
          color: AppTheme.ink,
          fontFamily: 'serif',
          fontSize: 18,
          fontWeight: FontWeight.w700),
    );

