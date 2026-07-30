

// import 'dart:math' as math;
// import 'package:flutter/material.dart';

// /// ---------------------------------------------------------------
// /// DIRAEV ADMIN DASHBOARD
// /// Sections: Top KPI Cards, Charts (2x2), Alerts Panel, Quick Actions.
// /// Light theme, colored header, custom-painted charts (no package).
// /// Navigate here after login:
// ///   Navigator.pushReplacement(context,
// ///     MaterialPageRoute(builder: (_) => const AdminDashboardPage()));
// /// ---------------------------------------------------------------

// // ---- Design tokens ----
// const _kBrand = Color(0xFF16A34A); // deep brand green
// const _kBrandLight = Color(0xFF22C55E); // logo green
// const _kBg = Color(0xFFF6F8FA); // page background (off-white)
// const _kCard = Color(0xFFFFFFFF); // card background
// const _kBorder = Color(0xFFE7EBEF);
// const _kText = Color(0xFF0F172A); // near-black text
// const _kMuted = Color(0xFF64748B); // secondary text
// const _kAmber = Color(0xFFF59E0B); // warning accent
// const _kBlue = Color(0xFF3B82F6); // analytics accent
// const _kViolet = Color(0xFF8B5CF6); // hosts accent
// const _kRed = Color(0xFFEF4444); // critical/down

// /// ---------------------------------------------------------------
// /// Reusable hover-detector. Wrap anything in this and the builder
// /// tells you whether the mouse is currently over it — use that bool
// /// to swap colors/borders/shadows with an animated transition.
// /// ---------------------------------------------------------------
// class _Hoverable extends StatefulWidget {
//   final Widget Function(BuildContext context, bool isHovered) builder;
//   final MouseCursor cursor;
//   const _Hoverable({
//     required this.builder,
//     this.cursor = SystemMouseCursors.click,
//   });

//   @override
//   State<_Hoverable> createState() => _HoverableState();
// }

// class _HoverableState extends State<_Hoverable> {
//   bool _hovered = false;

//   @override
//   Widget build(BuildContext context) {
//     return MouseRegion(
//       cursor: widget.cursor,
//       onEnter: (_) => setState(() => _hovered = true),
//       onExit: (_) => setState(() => _hovered = false),
//       child: widget.builder(context, _hovered),
//     );
//   }
// }

// class AdminDashboardPage extends StatefulWidget {
//   const AdminDashboardPage({super.key});

//   @override
//   State<AdminDashboardPage> createState() => _AdminDashboardPageState();
// }

// class _AdminDashboardPageState extends State<AdminDashboardPage> {
//   int _selectedIndex = 0;

//   final _navItems = const [
//     _NavItem(icon: Icons.grid_view_rounded, label: "Dashboard"),
//     _NavItem(icon: Icons.pedal_bike_rounded, label: "Riders"),
//     _NavItem(icon: Icons.storefront_rounded, label: "Hosts"),
//     _NavItem(icon: Icons.directions_car_filled_rounded, label: "Vehicles"),
//     _NavItem(icon: Icons.event_note_rounded, label: "Bookings"),
//     _NavItem(icon: Icons.local_offer_rounded, label: "Coupons & Pricing"),
//     _NavItem(icon: Icons.insights_rounded, label: "Reports"),
//     _NavItem(icon: Icons.settings_rounded, label: "Settings"),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final isWide = constraints.maxWidth >= 980;

//         return Scaffold(
//           backgroundColor: _kBg,
//           drawer: isWide
//               ? null
//               : Drawer(
//                   backgroundColor: _kCard,
//                   child: _Sidebar(
//                     items: _navItems,
//                     selectedIndex: _selectedIndex,
//                     onSelect: (i) {
//                       setState(() => _selectedIndex = i);
//                       Navigator.pop(context);
//                     },
//                   ),
//                 ),
//           body: Row(
//             children: [
//               if (isWide)
//                 SizedBox(
//                   width: 240,
//                   child: _Sidebar(
//                     items: _navItems,
//                     selectedIndex: _selectedIndex,
//                     onSelect: (i) => setState(() => _selectedIndex = i),
//                   ),
//                 ),
//               Expanded(
//                 child: Column(
//                   children: [
//                     _Header(showMenuButton: !isWide),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: constraints.maxWidth < 600 ? 16 : 28,
//                           vertical: 24,
//                         ),
//                         child: _selectedIndex == 1
//                             ? const _UsersPage()
//                             : _DashboardContent(),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// // =================================================================
// // SIDEBAR
// // =================================================================
// class _NavItem {
//   final IconData icon;
//   final String label;
//   const _NavItem({required this.icon, required this.label});
// }

// class _Sidebar extends StatelessWidget {
//   final List<_NavItem> items;
//   final int selectedIndex;
//   final ValueChanged<int> onSelect;

//   const _Sidebar({
//     required this.items,
//     required this.selectedIndex,
//     required this.onSelect,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: _kCard,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.fromLTRB(22, 26, 22, 18),
//             child: Row(
//               children: [
//                 Container(
//                   width: 34,
//                   height: 34,
//                   decoration: BoxDecoration(
//                     color: _kBrand,
//                     borderRadius: BorderRadius.circular(9),
//                   ),
//                   child: const Icon(Icons.bolt_rounded,
//                       color: Colors.white, size: 20),
//                 ),
//                 const SizedBox(width: 10),
//                 RichText(
//                   text: const TextSpan(
//                     children: [
//                       TextSpan(
//                         text: "DIRA",
//                         style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w900,
//                             color: _kText),
//                       ),
//                       TextSpan(
//                         text: "EV",
//                         style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w900,
//                             color: _kBrand),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const Divider(height: 1, color: _kBorder),
//           const SizedBox(height: 10),
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               itemCount: items.length,
//               itemBuilder: (context, i) {
//                 final item = items[i];
//                 final selected = i == selectedIndex;
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 4),
//                   child: Material(
//                     color: Colors.transparent,
//                     child: InkWell(
//                       borderRadius: BorderRadius.circular(10),
//                       onTap: () => onSelect(i),
//                       hoverColor: _kBrand.withOpacity(0.06),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 14, vertical: 12),
//                         decoration: BoxDecoration(
//                           color: selected
//                               ? _kBrand.withOpacity(0.10)
//                               : Colors.transparent,
//                           borderRadius: BorderRadius.circular(10),
//                           border: Border(
//                             left: BorderSide(
//                               color:
//                                   selected ? _kBrand : Colors.transparent,
//                               width: 3,
//                             ),
//                           ),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(item.icon,
//                                 size: 19,
//                                 color: selected ? _kBrand : _kMuted),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: Text(
//                                 item.label,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyle(
//                                   fontSize: 13.5,
//                                   fontWeight: selected
//                                       ? FontWeight.w700
//                                       : FontWeight.w500,
//                                   color: selected ? _kText : _kMuted,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           const Divider(height: 1, color: _kBorder),
//           Padding(
//             padding: const EdgeInsets.all(14),
//             child: InkWell(
//               borderRadius: BorderRadius.circular(10),
//               onTap: () => Navigator.of(context).maybePop(),
//               child: const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                 child: Row(
//                   children: [
//                     Icon(Icons.logout_rounded, size: 18, color: _kRed),
//                     SizedBox(width: 12),
//                     Text(
//                       "Logout",
//                       style: TextStyle(
//                           fontSize: 13.5,
//                           fontWeight: FontWeight.w600,
//                           color: _kRed),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // =================================================================
// // HEADER
// // =================================================================
// class _Header extends StatelessWidget {
//   final bool showMenuButton;
//   const _Header({required this.showMenuButton});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           colors: [_kBrand, _kBrandLight],
//         ),
//       ),
//       child: Row(
//         children: [
//           if (showMenuButton)
//             Builder(
//               builder: (context) => IconButton(
//                 onPressed: () => Scaffold.of(context).openDrawer(),
//                 icon: const Icon(Icons.menu_rounded, color: Colors.white),
//               ),
//             ),
//           if (!showMenuButton)
//             const Text(
//               "Overview",
//               style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.w800),
//             ),
//           const Spacer(),
//           if (MediaQuery.of(context).size.width > 560)
//             Container(
//               width: 240,
//               height: 38,
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.18),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Row(
//                 children: [
//                   Icon(Icons.search_rounded, size: 18, color: Colors.white70),
//                   SizedBox(width: 8),
//                   Expanded(
//                     child: Text("Search...",
//                         style: TextStyle(color: Colors.white70, fontSize: 13)),
//                   ),
//                 ],
//               ),
//             ),
//           const SizedBox(width: 14),
//           _headerIcon(Icons.notifications_none_rounded, hasDot: true),
//           const SizedBox(width: 10),
//           _headerIcon(Icons.mail_outline_rounded),
//           const SizedBox(width: 14),
//           _ProfileAvatarMenu(),
//         ],
//       ),
//     );
//   }

//   Widget _headerIcon(IconData icon, {bool hasDot = false}) {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         Container(
//           width: 38,
//           height: 38,
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.18),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Icon(icon, size: 18, color: Colors.white),
//         ),
//         if (hasDot)
//           Positioned(
//             right: 8,
//             top: 8,
//             child: Container(
//               width: 8,
//               height: 8,
//               decoration:
//                   const BoxDecoration(color: _kAmber, shape: BoxShape.circle),
//             ),
//           ),
//       ],
//     );
//   }
// }

// // =================================================================
// // PROFILE AVATAR MENU  (the "A" avatar in the top-right header)
// // =================================================================
// class _ProfileAvatarMenu extends StatelessWidget {
//   const _ProfileAvatarMenu();

//   @override
//   Widget build(BuildContext context) {
//     return PopupMenuButton<String>(
//       tooltip: "Account",
//       offset: const Offset(0, 46),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       color: _kCard,
//       onSelected: (value) {
//         if (value == "profile") {
//           showDialog(
//             context: context,
//             builder: (_) => const _AdminProfileDialog(),
//           );
//         } else if (value == "logout") {
//           Navigator.of(context).maybePop();
//         }
//         // "settings" -> hook up to your Settings route/tab here.
//       },
//       itemBuilder: (context) => const [
//         PopupMenuItem(
//           value: "profile",
//           child: Row(children: [
//             Icon(Icons.person_outline_rounded, size: 18, color: _kText),
//             SizedBox(width: 10),
//             Text("My Profile"),
//           ]),
//         ),
//         PopupMenuItem(
//           value: "settings",
//           child: Row(children: [
//             Icon(Icons.settings_outlined, size: 18, color: _kText),
//             SizedBox(width: 10),
//             Text("Settings"),
//           ]),
//         ),
//         PopupMenuDivider(),
//         PopupMenuItem(
//           value: "logout",
//           child: Row(children: [
//             Icon(Icons.logout_rounded, size: 18, color: _kRed),
//             SizedBox(width: 10),
//             Text("Logout", style: TextStyle(color: _kRed)),
//           ]),
//         ),
//       ],
//       child: const CircleAvatar(
//         radius: 18,
//         backgroundColor: Colors.white,
//         child: Text("A",
//             style: TextStyle(color: _kBrand, fontWeight: FontWeight.w800)),
//       ),
//     );
//   }
// }

// // Simple admin profile dialog opened from "My Profile" in the menu above.
// class _AdminProfileDialog extends StatelessWidget {
//   const _AdminProfileDialog();

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const CircleAvatar(
//               radius: 32,
//               backgroundColor: _kBrand,
//               child: Text("A",
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 24,
//                       fontWeight: FontWeight.w800)),
//             ),
//             const SizedBox(height: 14),
//             const Text("Admin",
//                 style: TextStyle(
//                     fontSize: 17, fontWeight: FontWeight.w800, color: _kText)),
//             const SizedBox(height: 4),
//             const Text("admin@diraev.com",
//                 style: TextStyle(fontSize: 13, color: _kMuted)),
//             const SizedBox(height: 20),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () => Navigator.of(context).pop(),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: _kBrand,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10)),
//                 ),
//                 child: const Text("Close"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // =================================================================
// // MAIN CONTENT
// // =================================================================
// class _DashboardContent extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "Welcome back, Admin 👋",
//           style: TextStyle(
//               fontSize: 22, fontWeight: FontWeight.w800, color: _kText),
//         ),
//         const SizedBox(height: 4),
//         const Text(
//           "Here's what's happening across the platform today.",
//           style: TextStyle(fontSize: 13.5, color: _kMuted),
//         ),
//         const SizedBox(height: 22),

//         // ---- 1. TOP KPI CARDS ----
//         const _SectionLabel("Overview"),
//         const SizedBox(height: 12),
//         _KpiGrid(),

//         const SizedBox(height: 28),

//         // ---- 2. CHARTS (2x2) ----
//         const _SectionLabel("Analytics"),
//         const SizedBox(height: 12),
//         _ChartsGrid(),

//         const SizedBox(height: 28),

//         // ---- 3. ALERTS + 4. QUICK ACTIONS ----
//         const _SectionLabel("Alerts & Actions"),
//         const SizedBox(height: 12),
//         LayoutBuilder(builder: (context, c) {
//           final stacked = c.maxWidth < 900;
//           final alerts = _AlertsPanel();
//           final actions = _QuickActionsPanel();
//           if (stacked) {
//             return Column(
//               children: [
//                 alerts,
//                 const SizedBox(height: 20),
//                 actions,
//               ],
//             );
//           }
//           return Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(flex: 3, child: alerts),
//               const SizedBox(width: 20),
//               Expanded(flex: 2, child: actions),
//             ],
//           );
//         }),
//       ],
//     );
//   }
// }

// class _SectionLabel extends StatelessWidget {
//   final String text;
//   const _SectionLabel(this.text);

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       text.toUpperCase(),
//       style: const TextStyle(
//         fontSize: 11.5,
//         fontWeight: FontWeight.w700,
//         color: _kMuted,
//         letterSpacing: 0.8,
//       ),
//     );
//   }
// }

// // =================================================================
// // 1. KPI CARDS
// // =================================================================
// class _KpiData {
//   final String label, value, delta;
//   final bool isUp;
//   final IconData icon;
//   final Color color;
//   final List<double> spark;
//   const _KpiData({
//     required this.label,
//     required this.value,
//     required this.delta,
//     required this.isUp,
//     required this.icon,
//     required this.color,
//     required this.spark,
//   });
// }

// class _KpiGrid extends StatelessWidget {
//   final _kpis = const [
//     _KpiData(
//       label: "Total Riders",
//       value: "3,842",
//       delta: "+9.2%",
//       isUp: true,
//       icon: Icons.pedal_bike_rounded,
//       color: _kBrand,
//       spark: [6, 7, 8, 7, 9, 11, 13],
//     ),
//     _KpiData(
//       label: "Total Hosts",
//       value: "512",
//       delta: "+4.6%",
//       isUp: true,
//       icon: Icons.storefront_rounded,
//       color: _kViolet,
//       spark: [4, 5, 5, 6, 6, 7, 8],
//     ),
//     _KpiData(
//       label: "Active Vehicles",
//       value: "268",
//       delta: "+2.1%",
//       isUp: true,
//       icon: Icons.directions_car_filled_rounded,
//       color: _kBlue,
//       spark: [9, 8, 10, 9, 11, 10, 12],
//     ),
//     _KpiData(
//       label: "Active Rides",
//       value: "57",
//       delta: "+15.3%",
//       isUp: true,
//       icon: Icons.route_rounded,
//       color: _kAmber,
//       spark: [3, 5, 4, 6, 7, 9, 12],
//     ),
//     _KpiData(
//       label: "Today's Revenue",
//       value: "₹2.8L",
//       delta: "+6.4%",
//       isUp: true,
//       icon: Icons.currency_rupee_rounded,
//       color: _kBrand,
//       spark: [10, 9, 11, 12, 11, 13, 14],
//     ),
//     _KpiData(
//       label: "Pending Approvals",
//       value: "14",
//       delta: "-3 today",
//       isUp: false,
//       icon: Icons.pending_actions_rounded,
//       color: _kRed,
//       spark: [18, 17, 16, 15, 15, 14, 14],
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(builder: (context, c) {
//       int cols = 3;
//       if (c.maxWidth < 560) {
//         cols = 1;
//       } else if (c.maxWidth < 860) {
//         cols = 2;
//       } else if (c.maxWidth < 1200) {
//         cols = 3;
//       } else {
//         cols = 6;
//       }
//       const spacing = 16.0;
//       final cardWidth = (c.maxWidth - spacing * (cols - 1)) / cols;

//       return Wrap(
//         spacing: spacing,
//         runSpacing: spacing,
//         children: _kpis
//             .map((k) => SizedBox(width: cardWidth, child: _KpiCard(data: k)))
//             .toList(),
//       );
//     });
//   }
// }

// class _KpiCard extends StatelessWidget {
//   final _KpiData data;
//   const _KpiCard({required this.data});

//   @override
//   Widget build(BuildContext context) {
//     return _Hoverable(
//       builder: (context, isHovered) {
//         return AnimatedContainer(
//           duration: const Duration(milliseconds: 180),
//           curve: Curves.easeOut,
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: isHovered ? data.color.withOpacity(0.045) : _kCard,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: isHovered ? data.color.withOpacity(0.55) : _kBorder,
//               width: isHovered ? 1.4 : 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: isHovered
//                     ? data.color.withOpacity(0.14)
//                     : Colors.black.withOpacity(0.03),
//                 blurRadius: isHovered ? 18 : 12,
//                 offset: Offset(0, isHovered ? 8 : 4),
//               ),
//             ],
//           ),
//           transform: Matrix4.translationValues(0, isHovered ? -3 : 0, 0),
//           child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: data.color.withOpacity(0.12),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(data.icon, size: 17, color: data.color),
//               ),
//               SizedBox(
//                 width: 60,
//                 height: 28,
//                 child: TweenAnimationBuilder<double>(
//                   tween: Tween(begin: 0, end: 1),
//                   duration: const Duration(milliseconds: 900),
//                   curve: Curves.easeOutCubic,
//                   builder: (context, progress, _) {
//                     return CustomPaint(
//                       painter: _SparklinePainter(
//                           values: data.spark,
//                           color: data.color,
//                           progress: progress),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Text(data.value,
//               style: const TextStyle(
//                   fontSize: 20, fontWeight: FontWeight.w800, color: _kText)),
//           const SizedBox(height: 2),
//           Text(data.label,
//               style: const TextStyle(fontSize: 12, color: _kMuted)),
//           const SizedBox(height: 8),
//           Row(
//             children: [
//               Icon(
//                 data.isUp
//                     ? Icons.arrow_upward_rounded
//                     : Icons.arrow_downward_rounded,
//                 size: 12,
//                 color: data.isUp ? _kBrand : _kRed,
//               ),
//               const SizedBox(width: 3),
//               Expanded(
//                 child: Text(
//                   "${data.delta} vs yesterday",
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.w600,
//                     color: data.isUp ? _kBrand : _kRed,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//           ),
//         );
//       },
//     );
//   }
// }

// class _SparklinePainter extends CustomPainter {
//   final List<double> values;
//   final Color color;
//   final double progress; // 0..1
//   _SparklinePainter(
//       {required this.values, required this.color, this.progress = 1});

//   @override
//   void paint(Canvas canvas, Size size) {
//     if (values.isEmpty) return;
//     final maxV = values.reduce(math.max);
//     final minV = values.reduce(math.min);
//     final range = (maxV - minV) == 0 ? 1 : (maxV - minV);

//     final path = Path();
//     final dx = size.width / (values.length - 1);
//     for (int i = 0; i < values.length; i++) {
//       final x = dx * i;
//       final y = size.height - ((values[i] - minV) / range) * size.height;
//       i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
//     }

//     // Reveal only the portion of the line the animation has reached.
//     Path drawPath = path;
//     if (progress < 1) {
//       final metrics = path.computeMetrics().toList();
//       final totalLength = metrics.fold<double>(0, (s, m) => s + m.length);
//       final revealLength = totalLength * progress;
//       final trimmed = Path();
//       double consumed = 0;
//       for (final metric in metrics) {
//         if (consumed >= revealLength) break;
//         final take = math.min(metric.length, revealLength - consumed);
//         trimmed.addPath(metric.extractPath(0, take), Offset.zero);
//         consumed += metric.length;
//       }
//       drawPath = trimmed;
//     }

//     final linePaint = Paint()
//       ..color = color
//       ..strokeWidth = 2
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round
//       ..strokeJoin = StrokeJoin.round;
//     canvas.drawPath(drawPath, linePaint);
//   }

//   @override
//   bool shouldRepaint(covariant _SparklinePainter oldDelegate) =>
//       oldDelegate.progress != progress;
// }

// // =================================================================
// // 2. CHARTS GRID (2x2)
// // =================================================================
// class _ChartsGrid extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(builder: (context, c) {
//       final twoCols = c.maxWidth >= 900;
//       final cards = [
//         _ChartCard(
//           title: "Daily Revenue",
//           subtitle: "Last 7 days",
//           child: _LineChart(
//             values: const [1.8, 2.1, 1.9, 2.4, 2.6, 3.1, 2.8],
//             labels: const ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"],
//             color: _kBrand,
//             valuePrefix: "₹",
//             valueSuffix: "L",
//           ),
//         ),
//         _ChartCard(
//           title: "Weekly Bookings",
//           subtitle: "This week",
//           child: _BarChart(
//             bars: const [
//               _BarData("Mon", 120, _kBlue),
//               _BarData("Tue", 135, _kBlue),
//               _BarData("Wed", 110, _kBlue),
//               _BarData("Thu", 150, _kBlue),
//               _BarData("Fri", 170, _kBlue),
//               _BarData("Sat", 210, _kBlue),
//               _BarData("Sun", 190, _kBlue),
//             ],
//           ),
//         ),
//         _ChartCard(
//           title: "Monthly Earnings",
//           subtitle: "Last 6 months",
//           child: _LineChart(
//             values: const [14, 16, 15, 18, 20, 22],
//             labels: const ["Feb", "Mar", "Apr", "May", "Jun", "Jul"],
//             color: _kAmber,
//             valuePrefix: "₹",
//             valueSuffix: "L",
//           ),
//         ),
//         _ChartCard(
//           title: "Active vs Idle Vehicles",
//           subtitle: "Fleet status right now",
//           child: _ActiveIdleDonut(active: 268, idle: 42),
//         ),
//       ];

//       if (!twoCols) {
//         return Column(
//           children: [
//             for (final card in cards) ...[
//               card,
//               if (card != cards.last) const SizedBox(height: 20),
//             ],
//           ],
//         );
//       }

//       return Column(
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(child: cards[0]),
//               const SizedBox(width: 20),
//               Expanded(child: cards[1]),
//             ],
//           ),
//           const SizedBox(height: 20),
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(child: cards[2]),
//               const SizedBox(width: 20),
//               Expanded(child: cards[3]),
//             ],
//           ),
//         ],
//       );
//     });
//   }
// }

// class _ChartCard extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final Widget child;
//   const _ChartCard(
//       {required this.title, required this.subtitle, required this.child});

//   @override
//   Widget build(BuildContext context) {
//     return _Hoverable(
//       cursor: SystemMouseCursors.basic,
//       builder: (context, isHovered) {
//         return AnimatedContainer(
//           duration: const Duration(milliseconds: 180),
//           curve: Curves.easeOut,
//           width: double.infinity,
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: _kCard,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: isHovered ? _kBrand.withOpacity(0.5) : _kBorder,
//               width: isHovered ? 1.4 : 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: isHovered
//                     ? _kBrand.withOpacity(0.10)
//                     : Colors.black.withOpacity(0.03),
//                 blurRadius: isHovered ? 18 : 12,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title,
//               style: const TextStyle(
//                   fontSize: 15, fontWeight: FontWeight.w700, color: _kText)),
//           const SizedBox(height: 2),
//           Text(subtitle, style: const TextStyle(fontSize: 12, color: _kMuted)),
//           const SizedBox(height: 18),
//           child,
//         ],
//           ),
//         );
//       },
//     );
//   }
// }

// // ---- Line / area chart (used for Daily Revenue + Monthly Earnings) ----
// class _LineChart extends StatelessWidget {
//   final List<double> values;
//   final List<String> labels;
//   final Color color;
//   final String valuePrefix;
//   final String valueSuffix;

//   const _LineChart({
//     required this.values,
//     required this.labels,
//     required this.color,
//     this.valuePrefix = "",
//     this.valueSuffix = "",
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(
//           height: 170,
//           width: double.infinity,
//           // 👇 Animates 0 → 1 once when the chart first appears.
//           child: TweenAnimationBuilder<double>(
//             tween: Tween(begin: 0, end: 1),
//             duration: const Duration(milliseconds: 1100),
//             curve: Curves.easeOutCubic,
//             builder: (context, progress, _) {
//               return CustomPaint(
//                 painter: _LineChartPainter(
//                     values: values, color: color, progress: progress),
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: 8),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: labels
//               .map((l) => Text(l,
//                   style: const TextStyle(fontSize: 10.5, color: _kMuted)))
//               .toList(),
//         ),
//       ],
//     );
//   }
// }

// class _LineChartPainter extends CustomPainter {
//   final List<double> values;
//   final Color color;
//   final double progress; // 0..1 — how much of the line is drawn so far
//   _LineChartPainter(
//       {required this.values, required this.color, this.progress = 1});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final maxV = values.reduce(math.max) * 1.15;
//     const minV = 0.0;
//     final range = maxV - minV;

//     final gridPaint = Paint()
//       ..color = _kBorder
//       ..strokeWidth = 1;
//     for (int i = 0; i <= 3; i++) {
//       final y = size.height / 3 * i;
//       canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
//     }

//     final dx = size.width / (values.length - 1);
//     final points = <Offset>[];
//     for (int i = 0; i < values.length; i++) {
//       final x = dx * i;
//       final y = size.height - ((values[i] - minV) / range) * size.height;
//       points.add(Offset(x, y));
//     }

//     final fullPath = Path()..moveTo(points.first.dx, points.first.dy);
//     for (int i = 0; i < points.length - 1; i++) {
//       final p0 = points[i];
//       final p1 = points[i + 1];
//       final mid = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
//       fullPath.quadraticBezierTo(p0.dx, p0.dy, mid.dx, mid.dy);
//     }
//     fullPath.lineTo(points.last.dx, points.last.dy);

//     // Trim the path to only the portion the animation has revealed so far.
//     final metrics = fullPath.computeMetrics().toList();
//     final totalLength =
//         metrics.fold<double>(0, (sum, m) => sum + m.length);
//     final revealLength = totalLength * progress;

//     final linePath = Path();
//     double consumed = 0;
//     for (final metric in metrics) {
//       if (consumed >= revealLength) break;
//       final remaining = revealLength - consumed;
//       final take = math.min(metric.length, remaining);
//       linePath.addPath(metric.extractPath(0, take), Offset.zero);
//       consumed += metric.length;
//     }

//     // Area fill under the revealed portion, fading in.
//     if (linePath.computeMetrics().isNotEmpty) {
//       final bounds = linePath.getBounds();
//       final fillPath = Path.from(linePath)
//         ..lineTo(bounds.right, size.height)
//         ..lineTo(points.first.dx, size.height)
//         ..close();

//       final fillPaint = Paint()
//         ..shader = LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [
//             color.withOpacity(0.22 * progress),
//             color.withOpacity(0.0),
//           ],
//         ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
//       canvas.drawPath(fillPath, fillPaint);
//     }

//     final linePaint = Paint()
//       ..color = color
//       ..strokeWidth = 2.6
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round;
//     canvas.drawPath(linePath, linePaint);

//     // Dots fade/scale in only once the line has reached them.
//     final dotBorder = Paint()..color = Colors.white;
//     final dotPaint = Paint()..color = color;
//     for (int i = 0; i < points.length; i++) {
//       final pointProgress = i / (points.length - 1);
//       if (pointProgress > progress) continue;
//       final localT =
//           ((progress - pointProgress) * 6).clamp(0.0, 1.0); // quick pop-in
//       canvas.drawCircle(points[i], 5 * localT, dotBorder);
//       canvas.drawCircle(points[i], 3.2 * localT, dotPaint);
//     }
//   }

//   @override
//   bool shouldRepaint(covariant _LineChartPainter oldDelegate) =>
//       oldDelegate.progress != progress;
// }

// // ---- Bar chart (used for Weekly Bookings) ----
// class _BarData {
//   final String label;
//   final double value;
//   final Color color;
//   const _BarData(this.label, this.value, this.color);
// }

// class _BarChart extends StatefulWidget {
//   final List<_BarData> bars;
//   const _BarChart({required this.bars});

//   @override
//   State<_BarChart> createState() => _BarChartState();
// }

// class _BarChartState extends State<_BarChart> {
//   late List<bool> _barGrown;

//   @override
//   void initState() {
//     super.initState();
//     _barGrown = List.filled(widget.bars.length, false);
//     // Stagger each bar's start — bar 0 first, then 70ms later bar 1, etc.
//     for (int i = 0; i < widget.bars.length; i++) {
//       Future.delayed(Duration(milliseconds: 70 * i), () {
//         if (mounted) setState(() => _barGrown[i] = true);
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final maxV = widget.bars.map((d) => d.value).reduce(math.max);
//     return SizedBox(
//       height: 190,
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: widget.bars.asMap().entries.map((entry) {
//           final i = entry.key;
//           final d = entry.value;
//           final heightFraction = d.value / (maxV * 1.15);
//           final grown = _barGrown[i];

//           return Flexible(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 AnimatedOpacity(
//                   opacity: grown ? 1 : 0,
//                   duration: const Duration(milliseconds: 400),
//                   child: Text(d.value.toInt().toString(),
//                       style: const TextStyle(
//                           fontSize: 10,
//                           fontWeight: FontWeight.w700,
//                           color: _kText)),
//                 ),
//                 const SizedBox(height: 6),
//                 TweenAnimationBuilder<double>(
//                   tween: Tween(begin: 0, end: grown ? heightFraction : 0),
//                   duration: const Duration(milliseconds: 650),
//                   curve: Curves.easeOutBack,
//                   builder: (context, value, _) {
//                     return Container(
//                       width: 20,
//                       height: 130 * value.clamp(0.0, 1.0),
//                       decoration: BoxDecoration(
//                         color: d.color,
//                         borderRadius: const BorderRadius.vertical(
//                             top: Radius.circular(6)),
//                       ),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 8),
//                 Text(d.label,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(fontSize: 10, color: _kMuted)),
//               ],
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }


// // ---- Donut chart (used for Active vs Idle Vehicles) ----
// class _ActiveIdleDonut extends StatelessWidget {
//   final int active;
//   final int idle;
//   const _ActiveIdleDonut({required this.active, required this.idle});

//   @override
//   Widget build(BuildContext context) {
//     final total = active + idle;
//     final activePct = total == 0 ? 0 : (active / total * 100).round();
//     return Row(
//       children: [
//         SizedBox(
//           width: 140,
//           height: 140,
//           // 👇 Ring sweeps in from 0, and the % counts up alongside it.
//           child: TweenAnimationBuilder<double>(
//             tween: Tween(begin: 0, end: 1),
//             duration: const Duration(milliseconds: 1000),
//             curve: Curves.easeOutCubic,
//             builder: (context, progress, _) {
//               return CustomPaint(
//                 painter: _DonutPainter(
//                   segments: [
//                     _DonutSegment(active.toDouble(), _kBrand),
//                     _DonutSegment(idle.toDouble(), _kBorder),
//                   ],
//                   progress: progress,
//                 ),
//                 child: Center(
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text("${(activePct * progress).round()}%",
//                           style: const TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.w800,
//                               color: _kText)),
//                       const Text("active",
//                           style: TextStyle(fontSize: 11, color: _kMuted)),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//         const SizedBox(width: 20),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               _legendRow("Active", "$active vehicles", _kBrand),
//               const SizedBox(height: 12),
//               _legendRow("Idle", "$idle vehicles", _kBorder, textColor: _kMuted),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _legendRow(String label, String value, Color dot,
//       {Color textColor = _kText}) {
//     return Row(
//       children: [
//         Container(
//           width: 10,
//           height: 10,
//           decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(label,
//                   style: const TextStyle(fontSize: 12, color: _kMuted)),
//               Text(value,
//                   style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w700,
//                       color: textColor)),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _DonutSegment {
//   final double value;
//   final Color color;
//   _DonutSegment(this.value, this.color);
// }

// class _DonutPainter extends CustomPainter {
//   final List<_DonutSegment> segments;
//   final double progress; // 0..1
//   _DonutPainter({required this.segments, this.progress = 1});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final total = segments.fold<double>(0, (sum, s) => sum + s.value);
//     if (total == 0) return;
//     final center = Offset(size.width / 2, size.height / 2);
//     final radius = size.width / 2 - 9;
//     double startAngle = -math.pi / 2;

//     for (final s in segments) {
//       final sweep = (s.value / total) * 2 * math.pi * progress;
//       final paint = Paint()
//         ..color = s.color
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 18
//         ..strokeCap = StrokeCap.butt;
//       canvas.drawArc(Rect.fromCircle(center: center, radius: radius),
//           startAngle, sweep, false, paint);
//       startAngle += (s.value / total) * 2 * math.pi;
//     }
//   }

//   @override
//   bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
//       oldDelegate.progress != progress;
// }

// // =================================================================
// // 3. ALERTS PANEL
// // =================================================================
// class _AlertData {
//   final IconData icon;
//   final String label;
//   final String count;
//   final Color color;
//   const _AlertData(
//       {required this.icon,
//       required this.label,
//       required this.count,
//       required this.color});
// }

// class _AlertsPanel extends StatelessWidget {
//   final _alerts = const [
//     _AlertData(
//         icon: Icons.account_balance_wallet_outlined,
//         label: "Low Wallet Users",
//         count: "23",
//         color: _kAmber),
//     _AlertData(
//         icon: Icons.gps_off_rounded,
//         label: "GPS Failure",
//         count: "4",
//         color: _kRed),
//     _AlertData(
//         icon: Icons.badge_outlined,
//         label: "KYC Pending",
//         count: "12",
//         color: _kAmber),
//     _AlertData(
//         icon: Icons.wifi_off_rounded,
//         label: "Vehicle Offline",
//         count: "7",
//         color: _kRed),
//     _AlertData(
//         icon: Icons.exit_to_app_rounded,
//         label: "Owner Exit Requests",
//         count: "3",
//         color: _kViolet),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: _kBorder),
//         boxShadow: [
//           BoxShadow(
//               color: Colors.black.withOpacity(0.03),
//               blurRadius: 12,
//               offset: const Offset(0, 4)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text("Alerts Panel",
//                   style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w700,
//                       color: _kText)),
//               TextButton(
//                 onPressed: () {},
//                 child: const Text("View all",
//                     style: TextStyle(
//                         fontSize: 12.5,
//                         fontWeight: FontWeight.w600,
//                         color: _kBrand)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Column(
//             children: List.generate(_alerts.length, (i) {
//               final a = _alerts[i];
//               final isLast = i == _alerts.length - 1;
//               final row = Padding(
//                 padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
//                 child: _Hoverable(
//                   builder: (context, isHovered) {
//                     return AnimatedContainer(
//                       duration: const Duration(milliseconds: 150),
//                       curve: Curves.easeOut,
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 8),
//                       transform: Matrix4.translationValues(
//                           isHovered ? 4 : 0, 0, 0),
//                       decoration: BoxDecoration(
//                         color: isHovered
//                             ? a.color.withOpacity(0.06)
//                             : Colors.transparent,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             width: 36,
//                             height: 36,
//                             decoration: BoxDecoration(
//                               color: a.color.withOpacity(0.12),
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             child: Icon(a.icon, size: 17, color: a.color),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Text(a.label,
//                                 style: const TextStyle(
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.w600,
//                                     color: _kText)),
//                           ),
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 10, vertical: 4),
//                             decoration: BoxDecoration(
//                               color: a.color.withOpacity(0.12),
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Text(a.count,
//                                 style: TextStyle(
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w800,
//                                     color: a.color)),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               );
//               return row;
//             }),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // =================================================================
// // 4. QUICK ACTIONS
// // =================================================================
// class _ActionData {
//   final IconData icon;
//   final String label;
//   final Color color;
//   const _ActionData(
//       {required this.icon, required this.label, required this.color});
// }

// class _QuickActionsPanel extends StatelessWidget {
//   final _actions = const [
//     _ActionData(
//         icon: Icons.local_offer_rounded, label: "Add Coupon", color: _kBrand),
//     _ActionData(
//         icon: Icons.price_change_rounded,
//         label: "Change Pricing",
//         color: _kAmber),
//     _ActionData(
//         icon: Icons.map_rounded, label: "View Live Map", color: _kBlue),
//     _ActionData(
//         icon: Icons.how_to_reg_rounded,
//         label: "Approve Host",
//         color: _kViolet),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: _kBorder),
//         boxShadow: [
//           BoxShadow(
//               color: Colors.black.withOpacity(0.03),
//               blurRadius: 12,
//               offset: const Offset(0, 4)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text("Quick Actions",
//               style: TextStyle(
//                   fontSize: 15, fontWeight: FontWeight.w700, color: _kText)),
//           const SizedBox(height: 16),
//           LayoutBuilder(builder: (context, c) {
//             final cols = c.maxWidth < 340 ? 1 : 2;
//             final spacing = 12.0;
//             final w = (c.maxWidth - spacing * (cols - 1)) / cols;
//             return Wrap(
//               spacing: spacing,
//               runSpacing: spacing,
//               children: _actions
//                   .map((a) => SizedBox(
//                         width: w,
//                         child: _ActionButton(data: a),
//                       ))
//                   .toList(),
//             );
//           }),
//         ],
//       ),
//     );
//   }
// }

// class _ActionButton extends StatelessWidget {
//   final _ActionData data;
//   const _ActionButton({required this.data});

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: data.color.withOpacity(0.06),
//       borderRadius: BorderRadius.circular(12),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(12),
//         hoverColor: data.color.withOpacity(0.16),
//         splashColor: data.color.withOpacity(0.18),
//         onTap: () {},
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
//           child: Column(
//             children: [
//               Icon(data.icon, size: 22, color: data.color),
//               const SizedBox(height: 8),
//               Text(
//                 data.label,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                     fontSize: 11.5,
//                     fontWeight: FontWeight.w700,
//                     color: data.color),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // =================================================================
// // 5. USERS PAGE  (A-02: Name, Phone, KYC Status, Wallet, Ride Status
// //    + Actions: Approve, Block, Suspend, View)
// // =================================================================
// enum _KycStatus { verified, pending, rejected }

// enum _RideStatus { active, idle, suspended }

// class _UserData {
//   final String name;
//   final String phone;
//   final _KycStatus kyc;
//   final double wallet;
//   final _RideStatus rideStatus;
//   const _UserData({
//     required this.name,
//     required this.phone,
//     required this.kyc,
//     required this.wallet,
//     required this.rideStatus,
//   });
// }

// class _UsersPage extends StatefulWidget {
//   const _UsersPage();

//   @override
//   State<_UsersPage> createState() => _UsersPageState();
// }

// class _UsersPageState extends State<_UsersPage> {
//   String _query = "";
//   _KycStatus? _kycFilter;

//   // TODO: replace with real data from your backend / API call.
//   final List<_UserData> _allUsers = const [
//     _UserData(
//         name: "Rohit Sharma",
//         phone: "+91 98765 43210",
//         kyc: _KycStatus.verified,
//         wallet: 1240.50,
//         rideStatus: _RideStatus.active),
//     _UserData(
//         name: "Priya Singh",
//         phone: "+91 91234 56780",
//         kyc: _KycStatus.pending,
//         wallet: 320.00,
//         rideStatus: _RideStatus.idle),
//     _UserData(
//         name: "Amit Verma",
//         phone: "+91 99887 66554",
//         kyc: _KycStatus.rejected,
//         wallet: 0.00,
//         rideStatus: _RideStatus.suspended),
//     _UserData(
//         name: "Sneha Patil",
//         phone: "+91 90000 11122",
//         kyc: _KycStatus.verified,
//         wallet: 875.75,
//         rideStatus: _RideStatus.active),
//     _UserData(
//         name: "Karan Mehta",
//         phone: "+91 98123 45670",
//         kyc: _KycStatus.pending,
//         wallet: 50.00,
//         rideStatus: _RideStatus.idle),
//   ];

//   List<_UserData> get _filtered {
//     return _allUsers.where((u) {
//       final matchesQuery = _query.isEmpty ||
//           u.name.toLowerCase().contains(_query.toLowerCase()) ||
//           u.phone.contains(_query);
//       final matchesKyc = _kycFilter == null || u.kyc == _kycFilter;
//       return matchesQuery && matchesKyc;
//     }).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(builder: (context, c) {
//       final isWide = c.maxWidth >= 760;
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildHeaderRow(),
//           const SizedBox(height: 18),
//           _buildToolbar(),
//           const SizedBox(height: 16),
//           isWide ? _buildTable() : _buildCardList(),
//         ],
//       );
//     });
//   }

//   Widget _buildHeaderRow() {
//     return Row(
//       children: [
//         const Text("Users",
//             style: TextStyle(
//                 fontSize: 22, fontWeight: FontWeight.w800, color: _kText)),
//         const Spacer(),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           decoration: BoxDecoration(
//             color: _kBrand.withOpacity(0.10),
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Text("${_filtered.length} users",
//               style: const TextStyle(
//                   fontSize: 12.5,
//                   fontWeight: FontWeight.w700,
//                   color: _kBrand)),
//         ),
//       ],
//     );
//   }

//   Widget _buildToolbar() {
//     return Wrap(
//       spacing: 12,
//       runSpacing: 12,
//       crossAxisAlignment: WrapCrossAlignment.center,
//       children: [
//         SizedBox(
//           width: 280,
//           height: 40,
//           child: TextField(
//             onChanged: (v) => setState(() => _query = v),
//             style: const TextStyle(fontSize: 13),
//             decoration: InputDecoration(
//               hintText: "Search by name or phone",
//               hintStyle: const TextStyle(color: _kMuted, fontSize: 13),
//               prefixIcon:
//                   const Icon(Icons.search_rounded, size: 18, color: _kMuted),
//               filled: true,
//               fillColor: _kCard,
//               contentPadding: const EdgeInsets.symmetric(vertical: 0),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: const BorderSide(color: _kBorder),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: const BorderSide(color: _kBrand),
//               ),
//             ),
//           ),
//         ),
//         _kycFilterChip(null, "All"),
//         _kycFilterChip(_KycStatus.verified, "Verified"),
//         _kycFilterChip(_KycStatus.pending, "Pending"),
//         _kycFilterChip(_KycStatus.rejected, "Rejected"),
//       ],
//     );
//   }

//   Widget _kycFilterChip(_KycStatus? status, String label) {
//     final selected = _kycFilter == status;
//     return _Hoverable(builder: (context, isHovered) {
//       return InkWell(
//         borderRadius: BorderRadius.circular(20),
//         onTap: () => setState(() => _kycFilter = status),
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 150),
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//           decoration: BoxDecoration(
//             color: selected
//                 ? _kBrand
//                 : (isHovered ? _kBrand.withOpacity(0.08) : _kCard),
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: selected ? _kBrand : _kBorder),
//           ),
//           child: Text(label,
//               style: TextStyle(
//                   fontSize: 12.5,
//                   fontWeight: FontWeight.w700,
//                   color: selected ? Colors.white : _kMuted)),
//         ),
//       );
//     });
//   }

//   Widget _buildTable() {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: _kBorder),
//         boxShadow: [
//           BoxShadow(
//               color: Colors.black.withOpacity(0.03),
//               blurRadius: 12,
//               offset: const Offset(0, 4)),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
//             decoration: const BoxDecoration(
//               border: Border(bottom: BorderSide(color: _kBorder)),
//             ),
//             child: Row(
//               children: const [
//                 Expanded(flex: 3, child: _ColHeader("Name")),
//                 Expanded(flex: 3, child: _ColHeader("Phone")),
//                 Expanded(flex: 2, child: _ColHeader("KYC Status")),
//                 Expanded(flex: 2, child: _ColHeader("Wallet")),
//                 Expanded(flex: 2, child: _ColHeader("Ride Status")),
//                 SizedBox(width: 160, child: _ColHeader("Actions")),
//               ],
//             ),
//           ),
//           ..._filtered.map((u) => _UserTableRow(user: u)),
//           if (_filtered.isEmpty) _emptyState(),
//         ],
//       ),
//     );
//   }

//   Widget _buildCardList() {
//     if (_filtered.isEmpty) {
//       return Container(
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: _kBorder),
//         ),
//         child: _emptyState(),
//       );
//     }
//     return Column(
//       children: _filtered
//           .map((u) => Padding(
//                 padding: const EdgeInsets.only(bottom: 12),
//                 child: _UserCard(user: u),
//               ))
//           .toList(),
//     );
//   }

//   Widget _emptyState() {
//     return Padding(
//       padding: const EdgeInsets.all(32),
//       child: Column(
//         children: const [
//           Icon(Icons.person_search_rounded, size: 34, color: _kMuted),
//           SizedBox(height: 8),
//           Text("No users found", style: TextStyle(color: _kMuted, fontSize: 13)),
//         ],
//       ),
//     );
//   }
// }

// class _ColHeader extends StatelessWidget {
//   final String text;
//   const _ColHeader(this.text);
//   @override
//   Widget build(BuildContext context) {
//     return Text(text,
//         style: const TextStyle(
//             fontSize: 12,
//             fontWeight: FontWeight.w700,
//             color: _kMuted,
//             letterSpacing: 0.3));
//   }
// }

// class _UserTableRow extends StatelessWidget {
//   final _UserData user;
//   const _UserTableRow({required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return _Hoverable(builder: (context, isHovered) {
//       return AnimatedContainer(
//         duration: const Duration(milliseconds: 150),
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
//         color: isHovered ? _kBrand.withOpacity(0.03) : Colors.transparent,
//         child: Row(
//           children: [
//             Expanded(
//               flex: 3,
//               child: Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 16,
//                     backgroundColor: _kBrand.withOpacity(0.12),
//                     child: Text(user.name[0],
//                         style: const TextStyle(
//                             color: _kBrand,
//                             fontWeight: FontWeight.w800,
//                             fontSize: 13)),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Text(user.name,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(
//                             fontSize: 13.5,
//                             fontWeight: FontWeight.w600,
//                             color: _kText)),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               flex: 3,
//               child: Text(user.phone,
//                   style: const TextStyle(fontSize: 13, color: _kMuted)),
//             ),
//             Expanded(flex: 2, child: _KycBadge(status: user.kyc)),
//             Expanded(
//               flex: 2,
//               child: Text("\u20b9${user.wallet.toStringAsFixed(2)}",
//                   style: const TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w700,
//                       color: _kText)),
//             ),
//             Expanded(flex: 2, child: _RideStatusBadge(status: user.rideStatus)),
//             SizedBox(width: 160, child: _ActionsMenu(user: user)),
//           ],
//         ),
//       );
//     });
//   }
// }

// class _UserCard extends StatelessWidget {
//   final _UserData user;
//   const _UserCard({required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: _kBorder),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 18,
//                 backgroundColor: _kBrand.withOpacity(0.12),
//                 child: Text(user.name[0],
//                     style: const TextStyle(
//                         color: _kBrand, fontWeight: FontWeight.w800)),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(user.name,
//                         style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w700,
//                             color: _kText)),
//                     Text(user.phone,
//                         style:
//                             const TextStyle(fontSize: 12.5, color: _kMuted)),
//                   ],
//                 ),
//               ),
//               _ActionsMenu(user: user, compact: true),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Row(
//             children: [
//               _KycBadge(status: user.kyc),
//               const SizedBox(width: 8),
//               _RideStatusBadge(status: user.rideStatus),
//               const Spacer(),
//               Text("\u20b9${user.wallet.toStringAsFixed(2)}",
//                   style: const TextStyle(
//                       fontSize: 13.5,
//                       fontWeight: FontWeight.w800,
//                       color: _kText)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _KycBadge extends StatelessWidget {
//   final _KycStatus status;
//   const _KycBadge({required this.status});

//   @override
//   Widget build(BuildContext context) {
//     late final Color color;
//     late final String label;
//     switch (status) {
//       case _KycStatus.verified:
//         color = _kBrand;
//         label = "Verified";
//         break;
//       case _KycStatus.pending:
//         color = _kAmber;
//         label = "Pending";
//         break;
//       case _KycStatus.rejected:
//         color = _kRed;
//         label = "Rejected";
//         break;
//     }
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//           color: color.withOpacity(0.12),
//           borderRadius: BorderRadius.circular(20)),
//       child: Text(label,
//           style: TextStyle(
//               fontSize: 11.5, fontWeight: FontWeight.w800, color: color)),
//     );
//   }
// }

// class _RideStatusBadge extends StatelessWidget {
//   final _RideStatus status;
//   const _RideStatusBadge({required this.status});

//   @override
//   Widget build(BuildContext context) {
//     late final Color color;
//     late final String label;
//     switch (status) {
//       case _RideStatus.active:
//         color = _kBlue;
//         label = "Active";
//         break;
//       case _RideStatus.idle:
//         color = _kMuted;
//         label = "Idle";
//         break;
//       case _RideStatus.suspended:
//         color = _kRed;
//         label = "Suspended";
//         break;
//     }
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//           color: color.withOpacity(0.12),
//           borderRadius: BorderRadius.circular(20)),
//       child: Text(label,
//           style: TextStyle(
//               fontSize: 11.5, fontWeight: FontWeight.w800, color: color)),
//     );
//   }
// }

// class _ActionsMenu extends StatelessWidget {
//   final _UserData user;
//   final bool compact;
//   const _ActionsMenu({required this.user, this.compact = false});

//   void _handle(BuildContext context, String action) {
//     if (action == "View") {
//       showDialog(
//         context: context,
//         builder: (_) => _UserProfileDialog(user: user),
//       );
//       return;
//     }
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//           content: Text("$action -> ${user.name}"),
//           duration: const Duration(seconds: 1)),
//     );
//     // TODO: wire this up to your backend, e.g.:
//     // UserService.approve(user.id) / .block(user.id) / .suspend(user.id)
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (compact) {
//       return PopupMenuButton<String>(
//         icon: const Icon(Icons.more_vert_rounded, size: 18, color: _kMuted),
//         onSelected: (v) => _handle(context, v),
//         itemBuilder: (context) => const [
//           PopupMenuItem(value: "Approve", child: Text("Approve")),
//           PopupMenuItem(value: "Block", child: Text("Block")),
//           PopupMenuItem(value: "Suspend", child: Text("Suspend")),
//           PopupMenuItem(value: "View", child: Text("View")),
//         ],
//       );
//     }
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _iconAction(
//             context, Icons.check_circle_outline_rounded, _kBrand, "Approve"),
//         _iconAction(context, Icons.block_rounded, _kRed, "Block"),
//         _iconAction(
//             context, Icons.pause_circle_outline_rounded, _kAmber, "Suspend"),
//         _iconAction(context, Icons.visibility_outlined, _kBlue, "View"),
//       ],
//     );
//   }

//   Widget _iconAction(
//       BuildContext context, IconData icon, Color color, String label) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 4),
//       child: Tooltip(
//         message: label,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(8),
//           onTap: () => _handle(context, label),
//           child: Container(
//             padding: const EdgeInsets.all(6),
//             child: Icon(icon, size: 17, color: color),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // =================================================================
// // USER PROFILE DIALOG  (opened by the "View" action)
// // =================================================================
// class _UserProfileDialog extends StatelessWidget {
//   final _UserData user;
//   const _UserProfileDialog({required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: const EdgeInsets.all(20),
//       child: Container(
//         width: 420,
//         constraints: const BoxConstraints(maxWidth: 420),
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(18),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Header
//             Container(
//               padding: const EdgeInsets.fromLTRB(22, 22, 16, 20),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                   colors: [_kBrand, _kBrandLight],
//                 ),
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
//               ),
//               child: Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 26,
//                     backgroundColor: Colors.white,
//                     child: Text(user.name[0],
//                         style: const TextStyle(
//                             color: _kBrand,
//                             fontWeight: FontWeight.w800,
//                             fontSize: 20)),
//                   ),
//                   const SizedBox(width: 14),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(user.name,
//                             style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 17,
//                                 fontWeight: FontWeight.w800)),
//                         const SizedBox(height: 2),
//                         Text(user.phone,
//                             style: TextStyle(
//                                 color: Colors.white.withOpacity(0.9),
//                                 fontSize: 12.5)),
//                       ],
//                     ),
//                   ),
//                   IconButton(
//                     onPressed: () => Navigator.of(context).pop(),
//                     icon: const Icon(Icons.close_rounded,
//                         color: Colors.white, size: 20),
//                   ),
//                 ],
//               ),
//             ),
//             // Body
//             Padding(
//               padding: const EdgeInsets.fromLTRB(22, 20, 22, 8),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                           child: _profileStat(
//                               "KYC Status", null, kycBadge: user.kyc)),
//                       Expanded(
//                           child: _profileStat("Ride Status", null,
//                               rideBadge: user.rideStatus)),
//                     ],
//                   ),
//                   const SizedBox(height: 14),
//                   Row(
//                     children: [
//                       Expanded(
//                           child: _profileStat("Wallet Balance",
//                               "\u20b9${user.wallet.toStringAsFixed(2)}")),
//                       Expanded(
//                           child: _profileStat("Total Rides", "128")),
//                     ],
//                   ),
//                   const SizedBox(height: 14),
//                   Row(
//                     children: [
//                       Expanded(child: _profileStat("Joined On", "12 Jan 2025")),
//                       Expanded(child: _profileStat("Rating", "4.8 / 5.0")),
//                     ],
//                   ),
//                   const SizedBox(height: 6),
//                 ],
//               ),
//             ),
//             // Footer actions
//             Padding(
//               padding: const EdgeInsets.fromLTRB(22, 8, 22, 22),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton.icon(
//                       onPressed: () => Navigator.of(context).pop(),
//                       style: OutlinedButton.styleFrom(
//                         foregroundColor: _kMuted,
//                         side: const BorderSide(color: _kBorder),
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10)),
//                       ),
//                       icon: const Icon(Icons.close_rounded, size: 16),
//                       label: const Text("Close"),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: () => Navigator.of(context).pop(),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: _kBrand,
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         elevation: 0,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10)),
//                       ),
//                       icon: const Icon(Icons.check_circle_outline_rounded,
//                           size: 16),
//                       label: const Text("Approve"),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _profileStat(String label, String? value,
//       {_KycStatus? kycBadge, _RideStatus? rideBadge}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(label,
//               style: const TextStyle(
//                   fontSize: 11.5, fontWeight: FontWeight.w600, color: _kMuted)),
//           const SizedBox(height: 6),
//           if (kycBadge != null) _KycBadge(status: kycBadge),
//           if (rideBadge != null) _RideStatusBadge(status: rideBadge),
//           if (value != null)
//             Text(value,
//                 style: const TextStyle(
//                     fontSize: 14.5,
//                     fontWeight: FontWeight.w800,
//                     color: _kText)),
//         ],
//       ),
//     );
//   }
// }

import 'dart:math' as math;
import 'package:flutter/material.dart';

/// ---------------------------------------------------------------
/// DIRAEV ADMIN DASHBOARD
/// Sections: Top KPI Cards, Charts (2x2), Alerts Panel, Quick Actions.
/// Light theme, colored header, custom-painted charts (no package).
/// Navigate here after login:
///   Navigator.pushReplacement(context,
///     MaterialPageRoute(builder: (_) => const AdminDashboardPage()));
/// ---------------------------------------------------------------

// ---- Design tokens ----
const _kBrand = Color(0xFF16A34A); // deep brand green
const _kBrandLight = Color(0xFF22C55E); // logo green
const _kBg = Color(0xFFF6F8FA); // page background (off-white)
const _kCard = Color(0xFFFFFFFF); // card background
const _kBorder = Color(0xFFE7EBEF);
const _kText = Color(0xFF0F172A); // near-black text
const _kMuted = Color(0xFF64748B); // secondary text
const _kAmber = Color(0xFFF59E0B); // warning accent
const _kBlue = Color(0xFF3B82F6); // analytics accent
const _kViolet = Color(0xFF8B5CF6); // hosts accent
const _kRed = Color(0xFFEF4444); // critical/down

/// ---------------------------------------------------------------
/// Reusable hover-detector. Wrap anything in this and the builder
/// tells you whether the mouse is currently over it — use that bool
/// to swap colors/borders/shadows with an animated transition.
/// ---------------------------------------------------------------
class _Hoverable extends StatefulWidget {
  final Widget Function(BuildContext context, bool isHovered) builder;
  final MouseCursor cursor;
  const _Hoverable({
    required this.builder,
    this.cursor = SystemMouseCursors.click,
  });

  @override
  State<_Hoverable> createState() => _HoverableState();
}

class _HoverableState extends State<_Hoverable> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.cursor,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: widget.builder(context, _hovered),
    );
  }
}

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0;

  final _navItems = const [
    _NavItem(icon: Icons.grid_view_rounded, label: "Dashboard"),
    _NavItem(icon: Icons.pedal_bike_rounded, label: "Riders"),
    _NavItem(icon: Icons.storefront_rounded, label: "Hosts"),
    _NavItem(icon: Icons.directions_car_filled_rounded, label: "Vehicles"),
    _NavItem(icon: Icons.event_note_rounded, label: "Bookings"),
    _NavItem(icon: Icons.local_offer_rounded, label: "Coupons & Pricing"),
    _NavItem(icon: Icons.insights_rounded, label: "Reports"),
    _NavItem(icon: Icons.settings_rounded, label: "Settings"),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 980;

        return Scaffold(
          backgroundColor: _kBg,
          drawer: isWide
              ? null
              : Drawer(
                  backgroundColor: _kCard,
                  child: _Sidebar(
                    items: _navItems,
                    selectedIndex: _selectedIndex,
                    onSelect: (i) {
                      setState(() => _selectedIndex = i);
                      Navigator.pop(context);
                    },
                  ),
                ),
          body: Row(
            children: [
              if (isWide)
                SizedBox(
                  width: 240,
                  child: _Sidebar(
                    items: _navItems,
                    selectedIndex: _selectedIndex,
                    onSelect: (i) => setState(() => _selectedIndex = i),
                  ),
                ),
              Expanded(
                child: Column(
                  children: [
                    _Header(showMenuButton: !isWide),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: constraints.maxWidth < 600 ? 16 : 28,
                          vertical: 24,
                        ),
                        child: _selectedIndex == 1
                            ? const _UsersPage()
                            : _DashboardContent(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// =================================================================
// SIDEBAR
// =================================================================
class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}

class _Sidebar extends StatelessWidget {
  final List<_NavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const _Sidebar({
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _kCard,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 26, 22, 18),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: _kBrand,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Icon(Icons.bolt_rounded,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: 10),
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: "DIRA",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: _kText),
                      ),
                      TextSpan(
                        text: "EV",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: _kBrand),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: _kBorder),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                final selected = i == selectedIndex;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () => onSelect(i),
                      hoverColor: _kBrand.withOpacity(0.06),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: selected
                              ? _kBrand.withOpacity(0.10)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: Border(
                            left: BorderSide(
                              color:
                                  selected ? _kBrand : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(item.icon,
                                size: 19,
                                color: selected ? _kBrand : _kMuted),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item.label,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: selected ? _kText : _kMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1, color: _kBorder),
          Padding(
            padding: const EdgeInsets.all(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => Navigator.of(context).maybePop(),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  children: [
                    Icon(Icons.logout_rounded, size: 18, color: _kRed),
                    SizedBox(width: 12),
                    Text(
                      "Logout",
                      style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: _kRed),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =================================================================
// HEADER
// =================================================================
class _Header extends StatelessWidget {
  final bool showMenuButton;
  const _Header({required this.showMenuButton});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [_kBrand, _kBrandLight],
        ),
      ),
      child: Row(
        children: [
          if (showMenuButton)
            Builder(
              builder: (context) => IconButton(
                onPressed: () => Scaffold.of(context).openDrawer(),
                icon: const Icon(Icons.menu_rounded, color: Colors.white),
              ),
            ),
          if (!showMenuButton)
            const Text(
              "Overview",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800),
            ),
          const Spacer(),
          if (MediaQuery.of(context).size.width > 560)
            Container(
              width: 240,
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search_rounded, size: 18, color: Colors.white70),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text("Search...",
                        style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ),
                ],
              ),
            ),
          const SizedBox(width: 14),
          _headerIcon(Icons.notifications_none_rounded, hasDot: true),
          const SizedBox(width: 10),
          _headerIcon(Icons.mail_outline_rounded),
          const SizedBox(width: 14),
          _ProfileAvatarMenu(),
        ],
      ),
    );
  }

  Widget _headerIcon(IconData icon, {bool hasDot = false}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.18),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: Colors.white),
        ),
        if (hasDot)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              width: 8,
              height: 8,
              decoration:
                  const BoxDecoration(color: _kAmber, shape: BoxShape.circle),
            ),
          ),
      ],
    );
  }
}

// =================================================================
// PROFILE AVATAR MENU  (the "A" avatar in the top-right header)
// =================================================================
class _ProfileAvatarMenu extends StatelessWidget {
  const _ProfileAvatarMenu();

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: "Account",
      offset: const Offset(0, 46),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: _kCard,
      onSelected: (value) {
        if (value == "profile") {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const _AdminProfilePage()),
          );
        } else if (value == "logout") {
          Navigator.of(context).maybePop();
        }
        // "settings" -> hook up to your Settings route/tab here.
      },
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: "profile",
          child: Row(children: [
            Icon(Icons.person_outline_rounded, size: 18, color: _kText),
            SizedBox(width: 10),
            Text("My Profile"),
          ]),
        ),
        PopupMenuItem(
          value: "settings",
          child: Row(children: [
            Icon(Icons.settings_outlined, size: 18, color: _kText),
            SizedBox(width: 10),
            Text("Settings"),
          ]),
        ),
        PopupMenuDivider(),
        PopupMenuItem(
          value: "logout",
          child: Row(children: [
            Icon(Icons.logout_rounded, size: 18, color: _kRed),
            SizedBox(width: 10),
            Text("Logout", style: TextStyle(color: _kRed)),
          ]),
        ),
      ],
      child: const CircleAvatar(
        radius: 18,
        backgroundColor: Colors.white,
        child: Text("A",
            style: TextStyle(color: _kBrand, fontWeight: FontWeight.w800)),
      ),
    );
  }
}

// =================================================================
// ADMIN PROFILE PAGE  (opened via "My Profile" in the avatar menu)
// =================================================================
class _AdminProfilePage extends StatelessWidget {
  const _AdminProfilePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 760;
          final maxWidth = isWide ? 680.0 : double.infinity;
          return SafeArea(
            child: Column(
              children: [
                _header(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: maxWidth),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionCard(
                              title: "Account Info",
                              icon: Icons.person_outline_rounded,
                              accent: _kBrand,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(child: _infoTile("Full Name", "Admin")),
                                      Expanded(child: _infoTile("Role", "Super Admin")),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  Row(
                                    children: [
                                      Expanded(child: _infoTile("Email", "admin@diraev.com")),
                                      Expanded(child: _infoTile("Phone", "+91 90000 00001")),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            _sectionCard(
                              title: "Security",
                              icon: Icons.lock_outline_rounded,
                              accent: _kViolet,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _actionRow(
                                    context,
                                    icon: Icons.password_rounded,
                                    label: "Change Password",
                                    color: _kViolet,
                                  ),
                                  const Divider(height: 22, color: _kBorder),
                                  _actionRow(
                                    context,
                                    icon: Icons.verified_user_outlined,
                                    label: "Two-Factor Authentication",
                                    trailing: "Off",
                                    color: _kAmber,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            _sectionCard(
                              title: "Preferences",
                              icon: Icons.tune_rounded,
                              accent: _kBlue,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _actionRow(
                                    context,
                                    icon: Icons.notifications_none_rounded,
                                    label: "Email Notifications",
                                    trailing: "On",
                                    color: _kBlue,
                                  ),
                                  const Divider(height: 22, color: _kBorder),
                                  _actionRow(
                                    context,
                                    icon: Icons.dark_mode_outlined,
                                    label: "Appearance",
                                    trailing: "Light",
                                    color: _kMuted,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () =>
                                    Navigator.of(context).popUntil((r) => r.isFirst),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: _kRed,
                                  side: BorderSide(color: _kRed.withOpacity(0.4)),
                                  padding: const EdgeInsets.symmetric(vertical: 13),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                                icon: const Icon(Icons.logout_rounded, size: 17),
                                label: const Text("Logout"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 20, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [_kBrand, _kBrandLight],
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            tooltip: "Back",
          ),
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: const Text("A",
                style: TextStyle(
                    color: _kBrand, fontWeight: FontWeight.w800, fontSize: 22)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("My Profile",
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4)),
                const SizedBox(height: 2),
                const Text("Admin",
                    style: TextStyle(
                        color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text("admin@diraev.com",
                    style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Color accent,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _kBorder),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 17, color: accent),
              ),
              const SizedBox(width: 10),
              Text(title,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w800, color: _kText)),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 11.5, fontWeight: FontWeight.w600, color: _kMuted)),
          const SizedBox(height: 5),
          Text(value,
              style: const TextStyle(
                  fontSize: 13.5, fontWeight: FontWeight.w700, color: _kText)),
        ],
      ),
    );
  }

  Widget _actionRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    String? trailing,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(label), duration: const Duration(seconds: 1)),
        );
      },
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontSize: 13.5, fontWeight: FontWeight.w600, color: _kText)),
          ),
          if (trailing != null)
            Text(trailing,
                style: const TextStyle(fontSize: 12.5, color: _kMuted)),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right_rounded, size: 18, color: _kMuted),
        ],
      ),
    );
  }
}

// =================================================================
// MAIN CONTENT
// =================================================================
class _DashboardContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Welcome back, Admin 👋",
          style: TextStyle(
              fontSize: 22, fontWeight: FontWeight.w800, color: _kText),
        ),
        const SizedBox(height: 4),
        const Text(
          "Here's what's happening across the platform today.",
          style: TextStyle(fontSize: 13.5, color: _kMuted),
        ),
        const SizedBox(height: 22),

        // ---- 1. TOP KPI CARDS ----
        const _SectionLabel("Overview"),
        const SizedBox(height: 12),
        _KpiGrid(),

        const SizedBox(height: 28),

        // ---- 2. CHARTS (2x2) ----
        const _SectionLabel("Analytics"),
        const SizedBox(height: 12),
        _ChartsGrid(),

        const SizedBox(height: 28),

        // ---- 3. ALERTS + 4. QUICK ACTIONS ----
        const _SectionLabel("Alerts & Actions"),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (context, c) {
          final stacked = c.maxWidth < 900;
          final alerts = _AlertsPanel();
          final actions = _QuickActionsPanel();
          if (stacked) {
            return Column(
              children: [
                alerts,
                const SizedBox(height: 20),
                actions,
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: alerts),
              const SizedBox(width: 20),
              Expanded(flex: 2, child: actions),
            ],
          );
        }),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        color: _kMuted,
        letterSpacing: 0.8,
      ),
    );
  }
}

// =================================================================
// 1. KPI CARDS
// =================================================================
class _KpiData {
  final String label, value, delta;
  final bool isUp;
  final IconData icon;
  final Color color;
  final List<double> spark;
  const _KpiData({
    required this.label,
    required this.value,
    required this.delta,
    required this.isUp,
    required this.icon,
    required this.color,
    required this.spark,
  });
}

class _KpiGrid extends StatelessWidget {
  final _kpis = const [
    _KpiData(
      label: "Total Riders",
      value: "3,842",
      delta: "+9.2%",
      isUp: true,
      icon: Icons.pedal_bike_rounded,
      color: _kBrand,
      spark: [6, 7, 8, 7, 9, 11, 13],
    ),
    _KpiData(
      label: "Total Hosts",
      value: "512",
      delta: "+4.6%",
      isUp: true,
      icon: Icons.storefront_rounded,
      color: _kViolet,
      spark: [4, 5, 5, 6, 6, 7, 8],
    ),
    _KpiData(
      label: "Active Vehicles",
      value: "268",
      delta: "+2.1%",
      isUp: true,
      icon: Icons.directions_car_filled_rounded,
      color: _kBlue,
      spark: [9, 8, 10, 9, 11, 10, 12],
    ),
    _KpiData(
      label: "Active Rides",
      value: "57",
      delta: "+15.3%",
      isUp: true,
      icon: Icons.route_rounded,
      color: _kAmber,
      spark: [3, 5, 4, 6, 7, 9, 12],
    ),
    _KpiData(
      label: "Today's Revenue",
      value: "₹2.8L",
      delta: "+6.4%",
      isUp: true,
      icon: Icons.currency_rupee_rounded,
      color: _kBrand,
      spark: [10, 9, 11, 12, 11, 13, 14],
    ),
    _KpiData(
      label: "Pending Approvals",
      value: "14",
      delta: "-3 today",
      isUp: false,
      icon: Icons.pending_actions_rounded,
      color: _kRed,
      spark: [18, 17, 16, 15, 15, 14, 14],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      int cols = 3;
      if (c.maxWidth < 560) {
        cols = 1;
      } else if (c.maxWidth < 860) {
        cols = 2;
      } else if (c.maxWidth < 1200) {
        cols = 3;
      } else {
        cols = 6;
      }
      const spacing = 16.0;
      final cardWidth = (c.maxWidth - spacing * (cols - 1)) / cols;

      return Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: _kpis
            .map((k) => SizedBox(width: cardWidth, child: _KpiCard(data: k)))
            .toList(),
      );
    });
  }
}

class _KpiCard extends StatelessWidget {
  final _KpiData data;
  const _KpiCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return _Hoverable(
      builder: (context, isHovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isHovered ? data.color.withOpacity(0.045) : _kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isHovered ? data.color.withOpacity(0.55) : _kBorder,
              width: isHovered ? 1.4 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isHovered
                    ? data.color.withOpacity(0.14)
                    : Colors.black.withOpacity(0.03),
                blurRadius: isHovered ? 18 : 12,
                offset: Offset(0, isHovered ? 8 : 4),
              ),
            ],
          ),
          transform: Matrix4.translationValues(0, isHovered ? -3 : 0, 0),
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: data.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(data.icon, size: 17, color: data.color),
              ),
              SizedBox(
                width: 60,
                height: 28,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.easeOutCubic,
                  builder: (context, progress, _) {
                    return CustomPaint(
                      painter: _SparklinePainter(
                          values: data.spark,
                          color: data.color,
                          progress: progress),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(data.value,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w800, color: _kText)),
          const SizedBox(height: 2),
          Text(data.label,
              style: const TextStyle(fontSize: 12, color: _kMuted)),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                data.isUp
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                size: 12,
                color: data.isUp ? _kBrand : _kRed,
              ),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  "${data.delta} vs yesterday",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: data.isUp ? _kBrand : _kRed,
                  ),
                ),
              ),
            ],
          ),
        ],
          ),
        );
      },
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final List<double> values;
  final Color color;
  final double progress; // 0..1
  _SparklinePainter(
      {required this.values, required this.color, this.progress = 1});

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final maxV = values.reduce(math.max);
    final minV = values.reduce(math.min);
    final range = (maxV - minV) == 0 ? 1 : (maxV - minV);

    final path = Path();
    final dx = size.width / (values.length - 1);
    for (int i = 0; i < values.length; i++) {
      final x = dx * i;
      final y = size.height - ((values[i] - minV) / range) * size.height;
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }

    // Reveal only the portion of the line the animation has reached.
    Path drawPath = path;
    if (progress < 1) {
      final metrics = path.computeMetrics().toList();
      final totalLength = metrics.fold<double>(0, (s, m) => s + m.length);
      final revealLength = totalLength * progress;
      final trimmed = Path();
      double consumed = 0;
      for (final metric in metrics) {
        if (consumed >= revealLength) break;
        final take = math.min(metric.length, revealLength - consumed);
        trimmed.addPath(metric.extractPath(0, take), Offset.zero);
        consumed += metric.length;
      }
      drawPath = trimmed;
    }

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(drawPath, linePaint);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

// =================================================================
// 2. CHARTS GRID (2x2)
// =================================================================
class _ChartsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final twoCols = c.maxWidth >= 900;
      final cards = [
        _ChartCard(
          title: "Daily Revenue",
          subtitle: "Last 7 days",
          child: _LineChart(
            values: const [1.8, 2.1, 1.9, 2.4, 2.6, 3.1, 2.8],
            labels: const ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"],
            color: _kBrand,
            valuePrefix: "₹",
            valueSuffix: "L",
          ),
        ),
        _ChartCard(
          title: "Weekly Bookings",
          subtitle: "This week",
          child: _BarChart(
            bars: const [
              _BarData("Mon", 120, _kBlue),
              _BarData("Tue", 135, _kBlue),
              _BarData("Wed", 110, _kBlue),
              _BarData("Thu", 150, _kBlue),
              _BarData("Fri", 170, _kBlue),
              _BarData("Sat", 210, _kBlue),
              _BarData("Sun", 190, _kBlue),
            ],
          ),
        ),
        _ChartCard(
          title: "Monthly Earnings",
          subtitle: "Last 6 months",
          child: _LineChart(
            values: const [14, 16, 15, 18, 20, 22],
            labels: const ["Feb", "Mar", "Apr", "May", "Jun", "Jul"],
            color: _kAmber,
            valuePrefix: "₹",
            valueSuffix: "L",
          ),
        ),
        _ChartCard(
          title: "Active vs Idle Vehicles",
          subtitle: "Fleet status right now",
          child: _ActiveIdleDonut(active: 268, idle: 42),
        ),
      ];

      if (!twoCols) {
        return Column(
          children: [
            for (final card in cards) ...[
              card,
              if (card != cards.last) const SizedBox(height: 20),
            ],
          ],
        );
      }

      return Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: cards[0]),
              const SizedBox(width: 20),
              Expanded(child: cards[1]),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: cards[2]),
              const SizedBox(width: 20),
              Expanded(child: cards[3]),
            ],
          ),
        ],
      );
    });
  }
}

class _ChartCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  const _ChartCard(
      {required this.title, required this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    return _Hoverable(
      cursor: SystemMouseCursors.basic,
      builder: (context, isHovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isHovered ? _kBrand.withOpacity(0.5) : _kBorder,
              width: isHovered ? 1.4 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isHovered
                    ? _kBrand.withOpacity(0.10)
                    : Colors.black.withOpacity(0.03),
                blurRadius: isHovered ? 18 : 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w700, color: _kText)),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: _kMuted)),
          const SizedBox(height: 18),
          child,
        ],
          ),
        );
      },
    );
  }
}

// ---- Line / area chart (used for Daily Revenue + Monthly Earnings) ----
class _LineChart extends StatelessWidget {
  final List<double> values;
  final List<String> labels;
  final Color color;
  final String valuePrefix;
  final String valueSuffix;

  const _LineChart({
    required this.values,
    required this.labels,
    required this.color,
    this.valuePrefix = "",
    this.valueSuffix = "",
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 170,
          width: double.infinity,
          // 👇 Animates 0 → 1 once when the chart first appears.
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 1100),
            curve: Curves.easeOutCubic,
            builder: (context, progress, _) {
              return CustomPaint(
                painter: _LineChartPainter(
                    values: values, color: color, progress: progress),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: labels
              .map((l) => Text(l,
                  style: const TextStyle(fontSize: 10.5, color: _kMuted)))
              .toList(),
        ),
      ],
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<double> values;
  final Color color;
  final double progress; // 0..1 — how much of the line is drawn so far
  _LineChartPainter(
      {required this.values, required this.color, this.progress = 1});

  @override
  void paint(Canvas canvas, Size size) {
    final maxV = values.reduce(math.max) * 1.15;
    const minV = 0.0;
    final range = maxV - minV;

    final gridPaint = Paint()
      ..color = _kBorder
      ..strokeWidth = 1;
    for (int i = 0; i <= 3; i++) {
      final y = size.height / 3 * i;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final dx = size.width / (values.length - 1);
    final points = <Offset>[];
    for (int i = 0; i < values.length; i++) {
      final x = dx * i;
      final y = size.height - ((values[i] - minV) / range) * size.height;
      points.add(Offset(x, y));
    }

    final fullPath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 0; i < points.length - 1; i++) {
      final p0 = points[i];
      final p1 = points[i + 1];
      final mid = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
      fullPath.quadraticBezierTo(p0.dx, p0.dy, mid.dx, mid.dy);
    }
    fullPath.lineTo(points.last.dx, points.last.dy);

    // Trim the path to only the portion the animation has revealed so far.
    final metrics = fullPath.computeMetrics().toList();
    final totalLength =
        metrics.fold<double>(0, (sum, m) => sum + m.length);
    final revealLength = totalLength * progress;

    final linePath = Path();
    double consumed = 0;
    for (final metric in metrics) {
      if (consumed >= revealLength) break;
      final remaining = revealLength - consumed;
      final take = math.min(metric.length, remaining);
      linePath.addPath(metric.extractPath(0, take), Offset.zero);
      consumed += metric.length;
    }

    // Area fill under the revealed portion, fading in.
    if (linePath.computeMetrics().isNotEmpty) {
      final bounds = linePath.getBounds();
      final fillPath = Path.from(linePath)
        ..lineTo(bounds.right, size.height)
        ..lineTo(points.first.dx, size.height)
        ..close();

      final fillPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withOpacity(0.22 * progress),
            color.withOpacity(0.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
      canvas.drawPath(fillPath, fillPaint);
    }

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 2.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(linePath, linePaint);

    // Dots fade/scale in only once the line has reached them.
    final dotBorder = Paint()..color = Colors.white;
    final dotPaint = Paint()..color = color;
    for (int i = 0; i < points.length; i++) {
      final pointProgress = i / (points.length - 1);
      if (pointProgress > progress) continue;
      final localT =
          ((progress - pointProgress) * 6).clamp(0.0, 1.0); // quick pop-in
      canvas.drawCircle(points[i], 5 * localT, dotBorder);
      canvas.drawCircle(points[i], 3.2 * localT, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

// ---- Bar chart (used for Weekly Bookings) ----
class _BarData {
  final String label;
  final double value;
  final Color color;
  const _BarData(this.label, this.value, this.color);
}

class _BarChart extends StatefulWidget {
  final List<_BarData> bars;
  const _BarChart({required this.bars});

  @override
  State<_BarChart> createState() => _BarChartState();
}

class _BarChartState extends State<_BarChart> {
  late List<bool> _barGrown;

  @override
  void initState() {
    super.initState();
    _barGrown = List.filled(widget.bars.length, false);
    // Stagger each bar's start — bar 0 first, then 70ms later bar 1, etc.
    for (int i = 0; i < widget.bars.length; i++) {
      Future.delayed(Duration(milliseconds: 70 * i), () {
        if (mounted) setState(() => _barGrown[i] = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxV = widget.bars.map((d) => d.value).reduce(math.max);
    return SizedBox(
      height: 190,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: widget.bars.asMap().entries.map((entry) {
          final i = entry.key;
          final d = entry.value;
          final heightFraction = d.value / (maxV * 1.15);
          final grown = _barGrown[i];

          return Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AnimatedOpacity(
                  opacity: grown ? 1 : 0,
                  duration: const Duration(milliseconds: 400),
                  child: Text(d.value.toInt().toString(),
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: _kText)),
                ),
                const SizedBox(height: 6),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: grown ? heightFraction : 0),
                  duration: const Duration(milliseconds: 650),
                  curve: Curves.easeOutBack,
                  builder: (context, value, _) {
                    return Container(
                      width: 20,
                      height: 130 * value.clamp(0.0, 1.0),
                      decoration: BoxDecoration(
                        color: d.color,
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6)),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                Text(d.label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 10, color: _kMuted)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}


// ---- Donut chart (used for Active vs Idle Vehicles) ----
class _ActiveIdleDonut extends StatelessWidget {
  final int active;
  final int idle;
  const _ActiveIdleDonut({required this.active, required this.idle});

  @override
  Widget build(BuildContext context) {
    final total = active + idle;
    final activePct = total == 0 ? 0 : (active / total * 100).round();
    return Row(
      children: [
        SizedBox(
          width: 140,
          height: 140,
          // 👇 Ring sweeps in from 0, and the % counts up alongside it.
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeOutCubic,
            builder: (context, progress, _) {
              return CustomPaint(
                painter: _DonutPainter(
                  segments: [
                    _DonutSegment(active.toDouble(), _kBrand),
                    _DonutSegment(idle.toDouble(), _kBorder),
                  ],
                  progress: progress,
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("${(activePct * progress).round()}%",
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: _kText)),
                      const Text("active",
                          style: TextStyle(fontSize: 11, color: _kMuted)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _legendRow("Active", "$active vehicles", _kBrand),
              const SizedBox(height: 12),
              _legendRow("Idle", "$idle vehicles", _kBorder, textColor: _kMuted),
            ],
          ),
        ),
      ],
    );
  }

  Widget _legendRow(String label, String value, Color dot,
      {Color textColor = _kText}) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(fontSize: 12, color: _kMuted)),
              Text(value,
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: textColor)),
            ],
          ),
        ),
      ],
    );
  }
}

class _DonutSegment {
  final double value;
  final Color color;
  _DonutSegment(this.value, this.color);
}

class _DonutPainter extends CustomPainter {
  final List<_DonutSegment> segments;
  final double progress; // 0..1
  _DonutPainter({required this.segments, this.progress = 1});

  @override
  void paint(Canvas canvas, Size size) {
    final total = segments.fold<double>(0, (sum, s) => sum + s.value);
    if (total == 0) return;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 9;
    double startAngle = -math.pi / 2;

    for (final s in segments) {
      final sweep = (s.value / total) * 2 * math.pi * progress;
      final paint = Paint()
        ..color = s.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 18
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(Rect.fromCircle(center: center, radius: radius),
          startAngle, sweep, false, paint);
      startAngle += (s.value / total) * 2 * math.pi;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

// =================================================================
// 3. ALERTS PANEL
// =================================================================
class _AlertData {
  final IconData icon;
  final String label;
  final String count;
  final Color color;
  const _AlertData(
      {required this.icon,
      required this.label,
      required this.count,
      required this.color});
}

class _AlertsPanel extends StatelessWidget {
  final _alerts = const [
    _AlertData(
        icon: Icons.account_balance_wallet_outlined,
        label: "Low Wallet Users",
        count: "23",
        color: _kAmber),
    _AlertData(
        icon: Icons.gps_off_rounded,
        label: "GPS Failure",
        count: "4",
        color: _kRed),
    _AlertData(
        icon: Icons.badge_outlined,
        label: "KYC Pending",
        count: "12",
        color: _kAmber),
    _AlertData(
        icon: Icons.wifi_off_rounded,
        label: "Vehicle Offline",
        count: "7",
        color: _kRed),
    _AlertData(
        icon: Icons.exit_to_app_rounded,
        label: "Owner Exit Requests",
        count: "3",
        color: _kViolet),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _kBorder),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Alerts Panel",
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _kText)),
              TextButton(
                onPressed: () {},
                child: const Text("View all",
                    style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: _kBrand)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Column(
            children: List.generate(_alerts.length, (i) {
              final a = _alerts[i];
              final isLast = i == _alerts.length - 1;
              final row = Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
                child: _Hoverable(
                  builder: (context, isHovered) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      curve: Curves.easeOut,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      transform: Matrix4.translationValues(
                          isHovered ? 4 : 0, 0, 0),
                      decoration: BoxDecoration(
                        color: isHovered
                            ? a.color.withOpacity(0.06)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: a.color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(a.icon, size: 17, color: a.color),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(a.label,
                                style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: _kText)),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: a.color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(a.count,
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: a.color)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
              return row;
            }),
          ),
        ],
      ),
    );
  }
}

// =================================================================
// 4. QUICK ACTIONS
// =================================================================
class _ActionData {
  final IconData icon;
  final String label;
  final Color color;
  const _ActionData(
      {required this.icon, required this.label, required this.color});
}

class _QuickActionsPanel extends StatelessWidget {
  final _actions = const [
    _ActionData(
        icon: Icons.local_offer_rounded, label: "Add Coupon", color: _kBrand),
    _ActionData(
        icon: Icons.price_change_rounded,
        label: "Change Pricing",
        color: _kAmber),
    _ActionData(
        icon: Icons.map_rounded, label: "View Live Map", color: _kBlue),
    _ActionData(
        icon: Icons.how_to_reg_rounded,
        label: "Approve Host",
        color: _kViolet),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _kBorder),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Quick Actions",
              style: TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w700, color: _kText)),
          const SizedBox(height: 16),
          LayoutBuilder(builder: (context, c) {
            final cols = c.maxWidth < 340 ? 1 : 2;
            final spacing = 12.0;
            final w = (c.maxWidth - spacing * (cols - 1)) / cols;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: _actions
                  .map((a) => SizedBox(
                        width: w,
                        child: _ActionButton(data: a),
                      ))
                  .toList(),
            );
          }),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final _ActionData data;
  const _ActionButton({required this.data});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: data.color.withOpacity(0.06),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        hoverColor: data.color.withOpacity(0.16),
        splashColor: data.color.withOpacity(0.18),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
          child: Column(
            children: [
              Icon(data.icon, size: 22, color: data.color),
              const SizedBox(height: 8),
              Text(
                data.label,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: data.color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =================================================================
// 5. USERS PAGE  (A-02: Name, Phone, KYC Status, Wallet, Ride Status
//    + Actions: Approve, Block, Suspend, View)
// =================================================================
enum _KycStatus { verified, pending, rejected }

enum _RideStatus { active, idle, suspended }

// -------- Ride history entry --------
class _RideHistoryItem {
  final String date;
  final String route;
  final String fare;
  final String status;
  const _RideHistoryItem({
    required this.date,
    required this.route,
    required this.fare,
    required this.status,
  });
}

// -------- Penalty entry --------
class _PenaltyItem {
  final String date;
  final String reason;
  final String amount;
  final bool paid;
  const _PenaltyItem({
    required this.date,
    required this.reason,
    required this.amount,
    required this.paid,
  });
}

class _UserData {
  final String name;
  final String phone;
  final _KycStatus kyc;
  final double wallet;
  final _RideStatus rideStatus;
  // -------- Personal Info --------
  final String email;
  final String address;
  final String joinedOn;
  final double rating;
  // -------- Documents --------
  final String aadhaarNumber;
  final String panNumber;
  final String dlNumber;
  final String dlExpiry;
  // -------- Ride History & Penalties --------
  final List<_RideHistoryItem> rideHistory;
  final List<_PenaltyItem> penalties;

  const _UserData({
    required this.name,
    required this.phone,
    required this.kyc,
    required this.wallet,
    required this.rideStatus,
    this.email = "not.provided@email.com",
    this.address = "Address not on file",
    this.joinedOn = "12 Jan 2025",
    this.rating = 4.8,
    this.aadhaarNumber = "XXXX XXXX 0000",
    this.panNumber = "XXXXX0000X",
    this.dlNumber = "XX00 00000000000",
    this.dlExpiry = "—",
    this.rideHistory = const [],
    this.penalties = const [],
  });

  int get totalRides => rideHistory.length;
}

class _UsersPage extends StatefulWidget {
  const _UsersPage();

  @override
  State<_UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<_UsersPage> {
  String _query = "";
  _KycStatus? _kycFilter;

  // TODO: replace with real data from your backend / API call.
  final List<_UserData> _allUsers = const [
    _UserData(
      name: "Rohit Sharma",
      phone: "+91 98765 43210",
      kyc: _KycStatus.verified,
      wallet: 1240.50,
      rideStatus: _RideStatus.active,
      email: "rohit.sharma@gmail.com",
      address: "B-204, Green Meadows, Sector 21, Raipur, CT",
      joinedOn: "12 Jan 2025",
      rating: 4.8,
      aadhaarNumber: "XXXX XXXX 4821",
      panNumber: "ABCPS4821K",
      dlNumber: "CG04 20230004821",
      dlExpiry: "11 Mar 2033",
      rideHistory: [
        _RideHistoryItem(date: "27 Jul 2026", route: "Sector 21 → City Mall", fare: "\u20b9145", status: "Completed"),
        _RideHistoryItem(date: "24 Jul 2026", route: "Home → Railway Station", fare: "\u20b9210", status: "Completed"),
        _RideHistoryItem(date: "18 Jul 2026", route: "Office → Home", fare: "\u20b998", status: "Completed"),
        _RideHistoryItem(date: "09 Jul 2026", route: "Airport → Home", fare: "\u20b9340", status: "Cancelled"),
      ],
      penalties: [
        _PenaltyItem(date: "18 Jul 2026", reason: "Late vehicle return (35 min)", amount: "\u20b9150", paid: true),
      ],
    ),
    _UserData(
      name: "Priya Singh",
      phone: "+91 91234 56780",
      kyc: _KycStatus.pending,
      wallet: 320.00,
      rideStatus: _RideStatus.idle,
      email: "priya.singh@gmail.com",
      address: "14, Shakti Nagar, Raipur, CT",
      joinedOn: "03 Mar 2025",
      rating: 4.5,
      aadhaarNumber: "XXXX XXXX 7732",
      panNumber: "DPQRS7732M",
      dlNumber: "CG04 20240007732",
      dlExpiry: "22 Sep 2032",
      rideHistory: [
        _RideHistoryItem(date: "20 Jul 2026", route: "Shakti Nagar → College", fare: "\u20b975", status: "Completed"),
        _RideHistoryItem(date: "12 Jul 2026", route: "College → Market", fare: "\u20b960", status: "Completed"),
      ],
      penalties: const [],
    ),
    _UserData(
      name: "Amit Verma",
      phone: "+91 99887 66554",
      kyc: _KycStatus.rejected,
      wallet: 0.00,
      rideStatus: _RideStatus.suspended,
      email: "amit.verma@gmail.com",
      address: "22, Old Bus Stand Road, Raipur, CT",
      joinedOn: "29 Nov 2024",
      rating: 3.2,
      aadhaarNumber: "XXXX XXXX 1190",
      panNumber: "AVXYZ1190P",
      dlNumber: "Not submitted",
      dlExpiry: "—",
      rideHistory: [
        _RideHistoryItem(date: "02 Jun 2026", route: "Market → Home", fare: "\u20b985", status: "Completed"),
      ],
      penalties: [
        _PenaltyItem(date: "05 Jun 2026", reason: "Traffic signal violation", amount: "\u20b9500", paid: false),
        _PenaltyItem(date: "02 Jun 2026", reason: "Vehicle damage on return", amount: "\u20b91,200", paid: false),
      ],
    ),
    _UserData(
      name: "Sneha Patil",
      phone: "+91 90000 11122",
      kyc: _KycStatus.verified,
      wallet: 875.75,
      rideStatus: _RideStatus.active,
      email: "sneha.patil@gmail.com",
      address: "Flat 7B, Riverside Apartments, Raipur, CT",
      joinedOn: "18 Feb 2025",
      rating: 4.9,
      aadhaarNumber: "XXXX XXXX 5563",
      panNumber: "SPLMN5563Q",
      dlNumber: "CG04 20230005563",
      dlExpiry: "14 Jan 2034",
      rideHistory: [
        _RideHistoryItem(date: "28 Jul 2026", route: "Riverside → Tech Park", fare: "\u20b9180", status: "Completed"),
        _RideHistoryItem(date: "25 Jul 2026", route: "Tech Park → Riverside", fare: "\u20b9175", status: "Completed"),
        _RideHistoryItem(date: "21 Jul 2026", route: "Home → Airport", fare: "\u20b9410", status: "Completed"),
      ],
      penalties: const [],
    ),
    _UserData(
      name: "Karan Mehta",
      phone: "+91 98123 45670",
      kyc: _KycStatus.pending,
      wallet: 50.00,
      rideStatus: _RideStatus.idle,
      email: "karan.mehta@gmail.com",
      address: "9, Civil Lines, Raipur, CT",
      joinedOn: "07 May 2025",
      rating: 4.1,
      aadhaarNumber: "XXXX XXXX 3308",
      panNumber: "KMOPQ3308R",
      dlNumber: "CG04 20250003308",
      dlExpiry: "30 Apr 2035",
      rideHistory: [
        _RideHistoryItem(date: "15 Jul 2026", route: "Civil Lines → Mall Road", fare: "\u20b995", status: "Completed"),
      ],
      penalties: const [],
    ),
  ];

  List<_UserData> get _filtered {
    return _allUsers.where((u) {
      final matchesQuery = _query.isEmpty ||
          u.name.toLowerCase().contains(_query.toLowerCase()) ||
          u.phone.contains(_query);
      final matchesKyc = _kycFilter == null || u.kyc == _kycFilter;
      return matchesQuery && matchesKyc;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final isWide = c.maxWidth >= 760;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderRow(),
          const SizedBox(height: 18),
          _buildToolbar(),
          const SizedBox(height: 16),
          isWide ? _buildTable() : _buildCardList(),
        ],
      );
    });
  }

  Widget _buildHeaderRow() {
    return Row(
      children: [
        const Text("Users",
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w800, color: _kText)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: _kBrand.withOpacity(0.10),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text("${_filtered.length} users",
              style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: _kBrand)),
        ),
      ],
    );
  }

  Widget _buildToolbar() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        SizedBox(
          width: 280,
          height: 40,
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            style: const TextStyle(fontSize: 13),
            decoration: InputDecoration(
              hintText: "Search by name or phone",
              hintStyle: const TextStyle(color: _kMuted, fontSize: 13),
              prefixIcon:
                  const Icon(Icons.search_rounded, size: 18, color: _kMuted),
              filled: true,
              fillColor: _kCard,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: _kBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: _kBrand),
              ),
            ),
          ),
        ),
        _kycFilterChip(null, "All"),
        _kycFilterChip(_KycStatus.verified, "Verified"),
        _kycFilterChip(_KycStatus.pending, "Pending"),
        _kycFilterChip(_KycStatus.rejected, "Rejected"),
      ],
    );
  }

  Widget _kycFilterChip(_KycStatus? status, String label) {
    final selected = _kycFilter == status;
    return _Hoverable(builder: (context, isHovered) {
      return InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => setState(() => _kycFilter = status),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: selected
                ? _kBrand
                : (isHovered ? _kBrand.withOpacity(0.08) : _kCard),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: selected ? _kBrand : _kBorder),
          ),
          child: Text(label,
              style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : _kMuted)),
        ),
      );
    });
  }

  Widget _buildTable() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _kBorder),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: _kBorder)),
            ),
            child: Row(
              children: const [
                Expanded(flex: 3, child: _ColHeader("Name")),
                Expanded(flex: 3, child: _ColHeader("Phone")),
                Expanded(flex: 2, child: _ColHeader("KYC Status")),
                Expanded(flex: 2, child: _ColHeader("Wallet")),
                Expanded(flex: 2, child: _ColHeader("Ride Status")),
                SizedBox(width: 160, child: _ColHeader("Actions")),
              ],
            ),
          ),
          ..._filtered.map((u) => _UserTableRow(user: u)),
          if (_filtered.isEmpty) _emptyState(),
        ],
      ),
    );
  }

  Widget _buildCardList() {
    if (_filtered.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _kBorder),
        ),
        child: _emptyState(),
      );
    }
    return Column(
      children: _filtered
          .map((u) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _UserCard(user: u),
              ))
          .toList(),
    );
  }

  Widget _emptyState() {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: const [
          Icon(Icons.person_search_rounded, size: 34, color: _kMuted),
          SizedBox(height: 8),
          Text("No users found", style: TextStyle(color: _kMuted, fontSize: 13)),
        ],
      ),
    );
  }
}

class _ColHeader extends StatelessWidget {
  final String text;
  const _ColHeader(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: _kMuted,
            letterSpacing: 0.3));
  }
}

class _UserTableRow extends StatelessWidget {
  final _UserData user;
  const _UserTableRow({required this.user});

  @override
  Widget build(BuildContext context) {
    return _Hoverable(builder: (context, isHovered) {
      return InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => _UserDetailsPage(user: user)),
        ),
        child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        color: isHovered ? _kBrand.withOpacity(0.03) : Colors.transparent,
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: _kBrand.withOpacity(0.12),
                    child: Text(user.name[0],
                        style: const TextStyle(
                            color: _kBrand,
                            fontWeight: FontWeight.w800,
                            fontSize: 13)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(user.name,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: _kText)),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(user.phone,
                  style: const TextStyle(fontSize: 13, color: _kMuted)),
            ),
            Expanded(flex: 2, child: _KycBadge(status: user.kyc)),
            Expanded(
              flex: 2,
              child: Text("\u20b9${user.wallet.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: _kText)),
            ),
            Expanded(flex: 2, child: _RideStatusBadge(status: user.rideStatus)),
            SizedBox(width: 160, child: _ActionsMenu(user: user)),
          ],
        ),
        ),
      );
    });
  }
}

class _UserCard extends StatelessWidget {
  final _UserData user;
  const _UserCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _kCard,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => _UserDetailsPage(user: user)),
      ),
      child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: _kBrand.withOpacity(0.12),
                child: Text(user.name[0],
                    style: const TextStyle(
                        color: _kBrand, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: _kText)),
                    Text(user.phone,
                        style:
                            const TextStyle(fontSize: 12.5, color: _kMuted)),
                  ],
                ),
              ),
              _ActionsMenu(user: user, compact: true),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _KycBadge(status: user.kyc),
              const SizedBox(width: 8),
              _RideStatusBadge(status: user.rideStatus),
              const Spacer(),
              Text("\u20b9${user.wallet.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: _kText)),
            ],
          ),
        ],
      ),
      ),
      ),
    );
  }
}

class _KycBadge extends StatelessWidget {
  final _KycStatus status;
  const _KycBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    late final Color color;
    late final String label;
    switch (status) {
      case _KycStatus.verified:
        color = _kBrand;
        label = "Verified";
        break;
      case _KycStatus.pending:
        color = _kAmber;
        label = "Pending";
        break;
      case _KycStatus.rejected:
        color = _kRed;
        label = "Rejected";
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20)),
      child: Text(label,
          style: TextStyle(
              fontSize: 11.5, fontWeight: FontWeight.w800, color: color)),
    );
  }
}

class _RideStatusBadge extends StatelessWidget {
  final _RideStatus status;
  const _RideStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    late final Color color;
    late final String label;
    switch (status) {
      case _RideStatus.active:
        color = _kBlue;
        label = "Active";
        break;
      case _RideStatus.idle:
        color = _kMuted;
        label = "Idle";
        break;
      case _RideStatus.suspended:
        color = _kRed;
        label = "Suspended";
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20)),
      child: Text(label,
          style: TextStyle(
              fontSize: 11.5, fontWeight: FontWeight.w800, color: color)),
    );
  }
}

class _ActionsMenu extends StatelessWidget {
  final _UserData user;
  final bool compact;
  const _ActionsMenu({required this.user, this.compact = false});

  void _handle(BuildContext context, String action) {
    if (action == "View") {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => _UserDetailsPage(user: user)),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text("$action -> ${user.name}"),
          duration: const Duration(seconds: 1)),
    );
    // TODO: wire this up to your backend, e.g.:
    // UserService.approve(user.id) / .block(user.id) / .suspend(user.id)
  }

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return PopupMenuButton<String>(
        icon: const Icon(Icons.more_vert_rounded, size: 18, color: _kMuted),
        onSelected: (v) => _handle(context, v),
        itemBuilder: (context) => const [
          PopupMenuItem(value: "Approve", child: Text("Approve")),
          PopupMenuItem(value: "Block", child: Text("Block")),
          PopupMenuItem(value: "Suspend", child: Text("Suspend")),
          PopupMenuItem(value: "View", child: Text("View")),
        ],
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _iconAction(
            context, Icons.check_circle_outline_rounded, _kBrand, "Approve"),
        _iconAction(context, Icons.block_rounded, _kRed, "Block"),
        _iconAction(
            context, Icons.pause_circle_outline_rounded, _kAmber, "Suspend"),
        _iconAction(context, Icons.visibility_outlined, _kBlue, "View"),
      ],
    );
  }

  Widget _iconAction(
      BuildContext context, IconData icon, Color color, String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Tooltip(
        message: label,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => _handle(context, label),
          child: Container(
            padding: const EdgeInsets.all(6),
            child: Icon(icon, size: 17, color: color),
          ),
        ),
      ),
    );
  }
}


// =================================================================
// A-03: USER DETAILS PAGE  (opened by tapping a user row/card, or
// via the "View" action)
// Sections: Personal Info, Aadhaar, PAN, DL, Wallet, Ride History,
// Penalties.
// =================================================================
class _UserDetailsPage extends StatelessWidget {
  final _UserData user;
  const _UserDetailsPage({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 760;
          final maxWidth = isWide ? 760.0 : double.infinity;
          return SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: maxWidth),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _quickStatsRow(),
                            const SizedBox(height: 18),
                            _sectionCard(
                              title: "Personal Info",
                              icon: Icons.person_outline_rounded,
                              accent: _kBrand,
                              child: _personalInfoBody(),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _sectionCard(
                                    title: "Aadhaar",
                                    icon: Icons.badge_outlined,
                                    accent: _kBlue,
                                    child: _docBody(
                                      label: "Aadhaar Number",
                                      value: user.aadhaarNumber,
                                      verified: user.kyc == _KycStatus.verified,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: _sectionCard(
                                    title: "PAN",
                                    icon: Icons.credit_card_outlined,
                                    accent: _kViolet,
                                    child: _docBody(
                                      label: "PAN Number",
                                      value: user.panNumber,
                                      verified: user.kyc == _KycStatus.verified,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            _sectionCard(
                              title: "Driving License (DL)",
                              icon: Icons.directions_car_filled_outlined,
                              accent: _kAmber,
                              child: _dlBody(),
                            ),
                            const SizedBox(height: 16),
                            _sectionCard(
                              title: "Wallet",
                              icon: Icons.account_balance_wallet_outlined,
                              accent: _kBrand,
                              child: _walletBody(),
                            ),
                            const SizedBox(height: 16),
                            _sectionCard(
                              title: "Ride History",
                              icon: Icons.history_rounded,
                              accent: _kBlue,
                              child: _rideHistoryBody(),
                            ),
                            const SizedBox(height: 16),
                            _sectionCard(
                              title: "Penalties",
                              icon: Icons.report_gmailerrorred_rounded,
                              accent: _kRed,
                              child: _penaltiesBody(),
                            ),
                            const SizedBox(height: 24),
                            _actionButtons(context),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ---------------- Header ----------------
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 20, 22),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [_kBrand, _kBrandLight],
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            tooltip: "Back",
          ),
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white,
            child: Text(user.name[0],
                style: const TextStyle(
                    color: _kBrand, fontWeight: FontWeight.w800, fontSize: 20)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("User Details",
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4)),
                const SizedBox(height: 2),
                Text(user.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(user.phone,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.9), fontSize: 12.5)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _KycBadge(status: user.kyc),
              const SizedBox(height: 6),
              _RideStatusBadge(status: user.rideStatus),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- Quick stats ----------------
  Widget _quickStatsRow() {
    return Row(
      children: [
        Expanded(
            child: _quickStat("Wallet",
                "\u20b9${user.wallet.toStringAsFixed(2)}", Icons.account_balance_wallet_rounded, _kBrand)),
        const SizedBox(width: 12),
        Expanded(
            child: _quickStat("Total Rides", "${user.totalRides}",
                Icons.route_rounded, _kBlue)),
        const SizedBox(width: 12),
        Expanded(
            child: _quickStat("Rating", user.rating.toStringAsFixed(1),
                Icons.star_rounded, _kAmber)),
      ],
    );
  }

  Widget _quickStat(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 10),
          Text(value,
              style: const TextStyle(
                  fontSize: 15.5, fontWeight: FontWeight.w800, color: _kText)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(fontSize: 11.5, color: _kMuted)),
        ],
      ),
    );
  }

  // ---------------- Generic section card ----------------
  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Color accent,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _kBorder),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 17, color: accent),
              ),
              const SizedBox(width: 10),
              Text(title,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w800, color: _kText)),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  // ---------------- Personal Info body ----------------
  Widget _personalInfoBody() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _infoTile("Email", user.email)),
            Expanded(child: _infoTile("Joined On", user.joinedOn)),
          ],
        ),
        const SizedBox(height: 14),
        _infoTile("Address", user.address),
      ],
    );
  }

  Widget _infoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 11.5, fontWeight: FontWeight.w600, color: _kMuted)),
          const SizedBox(height: 5),
          Text(value,
              style: const TextStyle(
                  fontSize: 13.5, fontWeight: FontWeight.w700, color: _kText)),
        ],
      ),
    );
  }

  // ---------------- Aadhaar / PAN body ----------------
  Widget _docBody({
    required String label,
    required String value,
    required bool verified,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 11.5, fontWeight: FontWeight.w600, color: _kMuted)),
        const SizedBox(height: 6),
        Text(value,
            style: const TextStyle(
                fontSize: 14.5, fontWeight: FontWeight.w800, color: _kText)),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: (verified ? _kBrand : _kAmber).withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(verified ? Icons.verified_rounded : Icons.hourglass_top_rounded,
                  size: 13, color: verified ? _kBrand : _kAmber),
              const SizedBox(width: 4),
              Text(verified ? "Verified" : "Pending",
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: verified ? _kBrand : _kAmber)),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------- DL body ----------------
  Widget _dlBody() {
    final verified = user.kyc == _KycStatus.verified && user.dlNumber != "Not submitted";
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("License Number",
                  style: const TextStyle(
                      fontSize: 11.5, fontWeight: FontWeight.w600, color: _kMuted)),
              const SizedBox(height: 5),
              Text(user.dlNumber,
                  style: const TextStyle(
                      fontSize: 13.5, fontWeight: FontWeight.w800, color: _kText)),
            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Expiry",
                  style: const TextStyle(
                      fontSize: 11.5, fontWeight: FontWeight.w600, color: _kMuted)),
              const SizedBox(height: 5),
              Text(user.dlExpiry,
                  style: const TextStyle(
                      fontSize: 13.5, fontWeight: FontWeight.w800, color: _kText)),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: (verified ? _kBrand : _kAmber).withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(verified ? "Verified" : "Pending",
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: verified ? _kBrand : _kAmber)),
        ),
      ],
    );
  }

  // ---------------- Wallet body ----------------
  Widget _walletBody() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Available Balance",
                  style: TextStyle(
                      fontSize: 11.5, fontWeight: FontWeight.w600, color: _kMuted)),
              const SizedBox(height: 6),
              Text("\u20b9${user.wallet.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w900, color: _kBrand)),
            ],
          ),
        ),
        OutlinedButton.icon(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            foregroundColor: _kText,
            side: const BorderSide(color: _kBorder),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          icon: const Icon(Icons.receipt_long_rounded, size: 16),
          label: const Text("Statement"),
        ),
      ],
    );
  }

  // ---------------- Ride history body ----------------
  Widget _rideHistoryBody() {
    if (user.rideHistory.isEmpty) {
      return _emptySection("No rides yet");
    }
    return Column(
      children: user.rideHistory
          .map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: _kBlue.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(Icons.pedal_bike_rounded,
                          size: 17, color: _kBlue),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(r.route,
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: _kText)),
                          const SizedBox(height: 2),
                          Text("${r.date} \u00b7 ${r.status}",
                              style: const TextStyle(
                                  fontSize: 11.5, color: _kMuted)),
                        ],
                      ),
                    ),
                    Text(r.fare,
                        style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: _kText)),
                  ],
                ),
              ))
          .toList(),
    );
  }

  // ---------------- Penalties body ----------------
  Widget _penaltiesBody() {
    if (user.penalties.isEmpty) {
      return _emptySection("No penalties on record");
    }
    return Column(
      children: user.penalties
          .map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: _kRed.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(Icons.report_problem_rounded,
                          size: 17, color: _kRed),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.reason,
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: _kText)),
                          const SizedBox(height: 2),
                          Text(p.date,
                              style: const TextStyle(
                                  fontSize: 11.5, color: _kMuted)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(p.amount,
                            style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: _kText)),
                        const SizedBox(height: 2),
                        Text(p.paid ? "Paid" : "Unpaid",
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: p.paid ? _kBrand : _kRed)),
                      ],
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }

  Widget _emptySection(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(text, style: const TextStyle(fontSize: 12.5, color: _kMuted)),
    );
  }

  // ---------------- Footer actions ----------------
  Widget _actionButtons(BuildContext context) {
    Widget actionBtn(String label, IconData icon, Color color, {bool filled = false}) {
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: filled
              ? ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text("$label -> ${user.name}"),
                          duration: const Duration(seconds: 1)),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: Icon(icon, size: 16),
                  label: Text(label),
                )
              : OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text("$label -> ${user.name}"),
                          duration: const Duration(seconds: 1)),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: color,
                    side: BorderSide(color: color.withOpacity(0.4)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: Icon(icon, size: 16),
                  label: Text(label),
                ),
        ),
      );
    }

    return Row(
      children: [
        actionBtn("Block", Icons.block_rounded, _kRed),
        actionBtn("Suspend", Icons.pause_circle_outline_rounded, _kAmber),
        actionBtn("Approve", Icons.check_circle_outline_rounded, _kBrand, filled: true),
      ],
    );
  }
}