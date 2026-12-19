// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// // ---- Put your real WhatsApp number here (country code, digits only) ----
// const String kWhatsappNumber = '923152635232';
// const String kWhatsappMessage =
//     'Hello SparkClean, I need help with a cleaning service.';

// // Put the WhatsApp logo image here
// const String kWhatsappImg = 'assets/images/whatsapp.png';

// const Color _wa = Color(0xFF25D366);

// class WhatsAppButton extends StatefulWidget {
//   const WhatsAppButton({super.key});

//   @override
//   State<WhatsAppButton> createState() => _WhatsAppButtonState();
// }

// class _WhatsAppButtonState extends State<WhatsAppButton>
//     with TickerProviderStateMixin {
//   late final AnimationController _enter;
//   late final AnimationController _pulse;
//   bool _pressed = false;
//   bool _showBubble = false;

//   @override
//   void initState() {
//     super.initState();
//     _enter = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     )..forward();
//     _pulse = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 2200),
//     )..repeat();

//     // bubble: appears after 1.2s, hides after 6s
//     Future.delayed(const Duration(milliseconds: 1200), () {
//       if (mounted) setState(() => _showBubble = true);
//     });
//     Future.delayed(const Duration(seconds: 6), () {
//       if (mounted) setState(() => _showBubble = false);
//     });
//   }

//   @override
//   void dispose() {
//     _enter.dispose();
//     _pulse.dispose();
//     super.dispose();
//   }

//   Future<void> _openWhatsApp() async {
//     final uri = Uri.parse(
//       'https://wa.me/$kWhatsappNumber?text=${Uri.encodeComponent(kWhatsappMessage)}',
//     );
//     try {
//       final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
//       if (!ok && mounted) _error();
//     } catch (_) {
//       if (mounted) _error();
//     }
//   }

//   void _error() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Could not open WhatsApp')),
//     );
//   }

//   Widget _ring(double t) {
//     final size = 56 + 34 * t;
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: _wa.withAlpha(((1 - t) * 90).toInt()),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ScaleTransition(
//       scale: CurvedAnimation(parent: _enter, curve: Curves.elasticOut),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // "Chat with us" bubble
//           AnimatedSwitcher(
//             duration: const Duration(milliseconds: 350),
//             transitionBuilder: (child, anim) => FadeTransition(
//               opacity: anim,
//               child: SlideTransition(
//                 position: Tween<Offset>(
//                   begin: const Offset(0.3, 0),
//                   end: Offset.zero,
//                 ).animate(anim),
//                 child: child,
//               ),
//             ),
//             child: _showBubble
//                 ? Container(
//                     key: const ValueKey('bubble'),
//                     margin: const EdgeInsets.only(right: 6),
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 14, vertical: 9),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withAlpha(70),
//                           blurRadius: 10,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: const Text(
//                       'Chat with us',
//                       style: TextStyle(
//                         color: Color(0xFF1B1B1B),
//                         fontSize: 13,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                   )
//                 : const SizedBox.shrink(key: ValueKey('empty')),
//           ),

//           // button + pulsing rings
//           SizedBox(
//             width: 90,
//             height: 90,
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 AnimatedBuilder(
//                   animation: _pulse,
//                   builder: (_, __) => Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       _ring(_pulse.value),
//                       _ring((_pulse.value + 0.5) % 1),
//                     ],
//                   ),
//                 ),
//                 GestureDetector(
//                   onTapDown: (_) => setState(() => _pressed = true),
//                   onTapCancel: () => setState(() => _pressed = false),
//                   onTapUp: (_) => setState(() => _pressed = false),
//                   onTap: _openWhatsApp,
//                   child: AnimatedScale(
//                     scale: _pressed ? 0.88 : 1,
//                     duration: const Duration(milliseconds: 120),
//                     child: Container(
//                       width: 58,
//                       height: 58,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         boxShadow: [
//                           BoxShadow(
//                             color: _wa.withAlpha(120),
//                             blurRadius: 16,
//                             offset: const Offset(0, 6),
//                           ),
//                         ],
//                       ),
//                       // Real WhatsApp logo image
//                       child: ClipOval(
//                         child: Image.asset(
//                           kWhatsappImg,
//                           width: 58,
//                           height: 58,
//                           fit: BoxFit.cover,
//                           errorBuilder: (_, __, ___) => Container(
//                             color: _wa,
//                             alignment: Alignment.center,
//                             child: const Icon(Icons.chat_rounded,
//                                 color: Colors.white, size: 30),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String kWhatsappNumber = '923152635232';
const String kWhatsappMessage =
    'Hello SparkClean, I need help with a cleaning service.';

const String kWhatsappImg = 'assets/images/whatsapp.png';

const Color _wa = Color(0xFF25D366);

class WhatsAppButton extends StatefulWidget {
  const WhatsAppButton({super.key});

  @override
  State<WhatsAppButton> createState() => _WhatsAppButtonState();
}

class _WhatsAppButtonState extends State<WhatsAppButton>
    with TickerProviderStateMixin {
  late final AnimationController _enter;
  late final AnimationController _pulse;

  bool _pressed = false;
  bool _showBubble = false;

  @override
  void initState() {
    super.initState();

    _enter = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();

    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _showBubble = true);
    });

    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) setState(() => _showBubble = false);
    });
  }

  @override
  void dispose() {
    _enter.dispose();
    _pulse.dispose();
    super.dispose();
  }

  Future<void> _openWhatsApp() async {
    final uri = Uri.parse(
      'https://wa.me/$kWhatsappNumber?text=${Uri.encodeComponent(kWhatsappMessage)}',
    );

    try {
      final ok = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!ok && mounted) _error();
    } catch (_) {
      if (mounted) _error();
    }
  }

  void _error() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Could not open WhatsApp'),
      ),
    );
  }

  Widget _ring(double t) {
    final size = 56 + 34 * t;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _wa.withAlpha(((1 - t) * 90).toInt()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: CurvedAnimation(
        parent: _enter,
        curve: Curves.elasticOut,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: _showBubble
                ? Container(
                    key: const ValueKey('bubble'),
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(70),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Text(
                      'Chat with us',
                      style: TextStyle(
                        color: Color(0xFF1B1B1B),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )
                : const SizedBox.shrink(
                    key: ValueKey('empty'),
                  ),
          ),
          SizedBox(
            width: 90,
            height: 90,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: _pulse,
                  builder: (_, __) => Stack(
                    alignment: Alignment.center,
                    children: [
                      _ring(_pulse.value),
                      _ring((_pulse.value + 0.5) % 1),
                    ],
                  ),
                ),
                GestureDetector(
                  onTapDown: (_) => setState(() => _pressed = true),
                  onTapCancel: () => setState(() => _pressed = false),
                  onTapUp: (_) => setState(() => _pressed = false),
                  onTap: _openWhatsApp,
                  child: AnimatedScale(
                    scale: _pressed ? 0.88 : 1,
                    duration: const Duration(milliseconds: 120),
                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _wa.withAlpha(120),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          kWhatsappImg,
                          width: 58,
                          height: 58,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: _wa,
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.chat_rounded,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
