import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants.dart';
import 'course_overview_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Header albastru cu profil
            _buildHeader(),
            const SizedBox(height: 10),
            // 2. Cardul "Learned today"
            _buildProgressCard(),
            const SizedBox(height: 20),
            // 3. Banner-ul "What do you want to learn today"
            _buildLearningBanners(context),
            const SizedBox(height: 25),
            // 4. Secțiunea "Learning Plan"
            _buildLearningPlan(),
            const SizedBox(height: 25),
            // 5. Cardul "Meetup"
            _buildMeetupCard(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: AppColors.primaryBlue,
      padding: const EdgeInsets.only(top: 55, left: 20, right: 20, bottom: 45),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, Kristin',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Let's start learning",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
          // Avatar SVG
          SizedBox(
            width: 48,
            height: 48,
            child: SvgPicture.asset(
              'assets/svg/Avatar.svg',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard() {
    return Transform.translate(
      offset: const Offset(0, -25),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Learned today', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                Text('My courses', style: TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 8),
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: '46min ',
                    style: TextStyle(color: AppColors.textDark, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text: '/ 60min',
                    style: TextStyle(color: AppColors.textGrey, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: const LinearProgressIndicator(
                value: 46 / 60,
                backgroundColor: Color(0xFFF0F0F0),
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.orangeButton),
                minHeight: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLearningBanners(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CourseOverviewScreen()),
              );
            },
            child: Container(
              width: 290,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.lightBlueCard,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        width: 150,
                        child: Text(
                          'What do you want to learn today',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const CourseOverviewScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.orangeButton,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        child: const Text('Get Started', style: TextStyle(color: Colors.white, fontSize: 13)),
                      )
                    ],
                  ),
                  // SVG Illustration cu personajul
                  Positioned(
                    right: 0,
                    bottom: 0,
                    top: 0,
                    child: SvgPicture.asset(
                      'assets/svg/illustration.svg',
                      width: 120,
                      fit: BoxFit.contain,
                    ),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(width: 15),
          Container(
            width: 200,
            decoration: BoxDecoration(
              color: const Color(0xFFDFF0FF),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLearningPlan() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Learning Plan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                _buildPlanItem('Packaging Design', 40, 48, 0.8),
                const Divider(height: 20),
                _buildPlanItem('Product Design', 6, 24, 0.25),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanItem(String title, int current, int total, double percent) {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            value: percent,
            strokeWidth: 3,
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.textDark),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14))),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(text: '$current', style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 14)),
              TextSpan(text: '/$total', style: const TextStyle(color: AppColors.textGrey, fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }

Widget _buildMeetupCard() {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 20),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: AppColors.lightPurpleCard,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Meetup',
                style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold, 
                  color: Color(0xFF4A154B),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Off-line exchange of learning experience',
                style: TextStyle(
                  fontSize: 12, 
                  color: Color(0xFF6B4C7D),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 5),
        // Aici combinăm cele 3 fișiere SVG separate într-un Stack suprapus
        SizedBox(
          height: 60,
          width: 100, // Lățimea totală a zonei pentru cele 3 avataruri
          child: Stack(
            children: [
              // Persoana 1 (din stânga)
              Positioned(
                left: 0,
                child: SvgPicture.asset(
                  'assets/svg/Group 136.svg', // Pune numele exact al primului fișier SVG
                  height: 50,
                ),
              ),
              // Persoana 2 (din mijloc - ușor decalată spre dreapta)
              Positioned(
                left: 25,
                child: SvgPicture.asset(
                  'assets/svg/Avatar 03.svg', // Pune numele exact al celui de-al doilea fișier
                  height: 50,
                ),
              ),
              // Persoana 3 (din dreapta - decalată și mai mult spre dreapta)
              Positioned(
                left: 50,
                child: SvgPicture.asset(
                  'assets/svg/Group 137.svg', // Pune numele exact al celui de-al treilea fișier
                  height: 50,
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