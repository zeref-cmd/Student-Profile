import 'package:flutter/material.dart';

void main() {
  runApp(const StudentProfileApp());
}

class StudentProfileApp extends StatelessWidget {
  const StudentProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Profile',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C5B9E),
        ),
        scaffoldBackgroundColor: const Color(0xFFFAF8F9),
        splashFactory: InkRipple.splashFactory,
      ),
      home: const StudentProfilePage(),
    );
  }
}

class AppColors {
  static const accent = Color(0xFF6C5B9E); 
  static const accentDark = Color(0xFF564A82); 
  static const accentSoft = Color(0xFFE7E3F2); 
  static const terracotta = Color(0xFFC17B5D); 
  static const sage = Color(0xFF6E9481); 
  static const sageSoft = Color(0xFFE3ECE6);

  static const ink = Color(0xFF2A2733); 
  static const inkSoft = Color(0xFF75727F); 
  static const inkFaint = Color(0xFFBFBBC7); 

  static const cardWhite = Colors.white;
  static const cardBorder = Color(0xFFEFEBF3);
  static const divider = Color(0xFFEEEAF1);

  
  static const headerGradient = [
    Color(0xFF7A6BA8),
    Color(0xFF6C5B9E),
    Color(0xFF564A82),
  ];

  
  static const bgGradient = [
    Color(0xFFF7F0EE),
    Color(0xFFF4F1F8),
    Color(0xFFEEF3F0),
  ];
}

class AppSpace {
  static const xs = 6.0;
  static const sm = 10.0;
  static const md = 16.0;
  static const lg = 22.0;
  static const xl = 30.0;
}

List<BoxShadow> softShadow({double opacity = 0.07, double blur = 22}) {
  return [
    BoxShadow(
      color: AppColors.accent.withOpacity(opacity),
      blurRadius: blur,
      offset: const Offset(0, 10),
    ),
  ];
}

class StudentProfilePage extends StatefulWidget {
  const StudentProfilePage({super.key});

  @override
  State<StudentProfilePage> createState() => _StudentProfilePageState();
}

class _StudentProfilePageState extends State<StudentProfilePage> {
  bool showMore = false;

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.accent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(AppSpace.md),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Student Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.bgGradient,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // =========================================================
              // PROFILE HEADER
              // =========================================================
              _profileHeader(),

              const SizedBox(height: AppSpace.xl),

              // =========================================================
              // PERSONAL INFORMATION
              // =========================================================
              _sectionHeader('01', 'Personal Information'),
              const SizedBox(height: AppSpace.md - 2),
              _sectionCard(
                padding: const EdgeInsets.symmetric(vertical: AppSpace.xs),
                child: Column(
                  children: [
                    _infoTile(Icons.badge_outlined, 'Full Name',
                        'Jhon Michael D. Fabiala'),
                    _infoTile(Icons.person_outline, 'Nickname', 'Jm/Emm'),
                    _infoTile(Icons.cake_outlined, 'Age', '20 years old'),
                    _infoTile(Icons.calendar_month_outlined, 'Birthday',
                        'June 22, 2006'),
                    _infoTile(Icons.location_on_outlined, 'Address',
                        'St. Joseph 7'),
                    _infoTile(
                        Icons.movie_outlined, 'Hobby', 'Watching Movies'),
                    _infoTile(
                        Icons.format_quote_outlined,
                        'Motto',
                        'If you can overthink the worst, go and overthink '
                        'the best.'),
                    _infoTile(Icons.school_outlined, 'Course / Program',
                        'Bachelor of Science in Information Technology'),
                    _infoTile(Icons.timeline_outlined, 'Year Level',
                        '3rd Year'),
                    _infoTile(Icons.groups_2_outlined, 'Section', '3 IT-B',
                        isLast: true),
                  ],
                ),
              ),

              const SizedBox(height: AppSpace.xl),

              
              _sectionHeader('02', 'Academic Information'),
              const SizedBox(height: AppSpace.md - 2),
              _sectionCard(
                padding: const EdgeInsets.all(AppSpace.lg - 2),
                child: Column(
                  children: [
                    _academicItem(Icons.favorite_border, 'Favorite Subject',
                        'Programming'),
                    const SizedBox(height: AppSpace.lg - 4),
                    _academicItem(
                        Icons.code, 'Programming Language', 'Dart'),
                    const SizedBox(height: AppSpace.lg - 4),
                    _academicItem(Icons.computer_outlined, 'Technical Skill',
                        'Flutter, MySQL, and PHP'),
                    const SizedBox(height: AppSpace.lg - 4),
                    _academicItem(Icons.work_outline, 'Career Goal',
                        'Become a successful IT professional'),
                    const SizedBox(height: AppSpace.lg - 4),
                    _academicItem(Icons.lightbulb_outline,
                        'Academic Interest', 'Mobile and Web Development'),
                  ],
                ),
              ),

              const SizedBox(height: AppSpace.xl),

              _sectionHeader('03', 'More About Me'),
              const SizedBox(height: AppSpace.md - 2),
              _sectionCard(
                padding: const EdgeInsets.all(AppSpace.lg),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: const BoxDecoration(
                        color: AppColors.accentSoft,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.emoji_people_outlined,
                        size: 32,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: AppSpace.md - 2),
                    const Text(
                      'Get to Know Me',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: AppSpace.sm - 3),
                    const Text(
                      'I am a BSIT student who enjoys learning '
                      'programming and exploring different technologies.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.inkSoft,
                        fontSize: 13.5,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: AppSpace.lg - 4),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() => showMore = !showMore);
                        },
                        icon: Icon(
                          showMore
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          size: 18,
                        ),
                        label: Text(showMore ? 'Show Less' : 'Show More'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),

         
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeInOut,
                      child: showMore
                          ? Column(
                              children: [
                                const SizedBox(height: AppSpace.md - 1),
                                Container(
                                  width: double.infinity,
                                  padding:
                                      const EdgeInsets.all(AppSpace.md),
                                  decoration: BoxDecoration(
                                    color: AppColors.sageSoft,
                                    borderRadius:
                                        BorderRadius.circular(14),
                                    border: const Border(
                                      left: BorderSide(
                                        color: AppColors.sage,
                                        width: 3,
                                      ),
                                    ),
                                  ),
                                  child: const Text(
                                    'My goal is to continuously improve my '
                                    'technical skills and gain more '
                                    'experience in software and '
                                    'application development.',
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      height: 1.6,
                                      color: AppColors.ink,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : const SizedBox(width: double.infinity),
                    ),

                    const SizedBox(height: AppSpace.sm),
                    TextButton(
                      onPressed: () =>
                          _showSnack('Thank you for viewing my profile!'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.accent,
                      ),
                      child: const Text(
                        'Say Hello',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpace.xl),
            ],
          ),
        ),
      ),
    );
  }

  
  Widget _profileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 100, 24, AppSpace.xl),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.headerGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
      ),
      child: Column(
        children: [
   
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white24,
            ),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                border: Border.fromBorderSide(
                  BorderSide(color: AppColors.terracotta, width: 3),
                ),
              ),
              child: const CircleAvatar(
                radius: 52,
                backgroundColor: Colors.white,
                child: ClipOval(
                  child: SizedBox(
                    width: 96,
                    height: 96,
                    
                    child: _ProfileImage(),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpace.md + 2),
          const Text(
            'Jhon Michael D. Fabiala',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.16),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '"JM / EMM"',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: AppSpace.lg - 2),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: AppSpace.md,
              horizontal: AppSpace.lg - 4,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.14)),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.format_quote_rounded,
                  color: AppColors.terracotta,
                  size: 20,
                ),
                const SizedBox(height: AppSpace.xs - 1),
                const Text(
                  'If you can overthink the worst, go and overthink '
                  'the best.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.italic,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _sectionHeader(String number, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.lg),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.accentSoft,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: AppColors.accent,
              ),
            ),
          ),
          const SizedBox(width: AppSpace.sm),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(width: AppSpace.sm + 2),
          const Expanded(
            child: Divider(color: AppColors.divider, thickness: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({required Widget child, required EdgeInsets padding}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.lg - 4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: softShadow(),
        ),
        child: Card(
          elevation: 0,
          color: AppColors.cardWhite,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.cardBorder),
          ),
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }

  // ===================================================================
  // INFORMATION TILE (Personal Information list)
  // ===================================================================
  Widget _infoTile(IconData icon, String title, String value,
      {bool isLast = false}) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpace.md + 2,
            vertical: AppSpace.xs,
          ),
          leading: Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: AppColors.accentSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.accent, size: 19),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 11.5,
              color: AppColors.inkSoft,
              letterSpacing: 0.3,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
                height: 1.3,
              ),
            ),
          ),
        ),
        if (!isLast)
          const Divider(
            height: 1,
            indent: 56,
            endIndent: AppSpace.md + 2,
            color: AppColors.divider,
          ),
      ],
    );
  }

  // ===================================================================
  // ACADEMIC ITEM (Academic Information list)
  // ===================================================================
  Widget _academicItem(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.sageSoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.sage, size: 21),
        ),
        const SizedBox(width: AppSpace.md - 2),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: AppColors.inkSoft,
                  letterSpacing: 0.3,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  height: 1.35,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileImage extends StatelessWidget {
  const _ProfileImage();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/profile.png',
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return const ColoredBox(
          color: AppColors.accentSoft,
          child: Icon(
            Icons.person,
            size: 52,
            color: AppColors.accent,
          ),
        );
      },
    );
  }
}