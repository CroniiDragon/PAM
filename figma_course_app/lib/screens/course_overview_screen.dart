import 'package:flutter/material.dart';
import '../constants.dart';

class CourseOverviewScreen extends StatelessWidget {
  const CourseOverviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Course Overview', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Banner-ul Cursului cu SVG-ul tău
                  _buildVideoBanner(),
                  const SizedBox(height: 20),
                  const Text('React Front To back', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 16, color: AppColors.textGrey),
                      const SizedBox(width: 4),
                      const Text('6h 30min  •  7 lessons', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF7E6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.star, size: 16, color: Colors.amber),
                            SizedBox(width: 4),
                            Text('4.9', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber, fontSize: 13)),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Tabs
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Lessons', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.orangeButton)),
                          const SizedBox(height: 4),
                          Container(height: 2, width: 55, color: AppColors.orangeButton)
                        ],
                      ),
                      const SizedBox(width: 30),
                      const Text('Description', style: TextStyle(fontSize: 15, color: AppColors.textGrey)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Lista de lecții
                  _buildLessonTile('Introduction to React', '04:28 min', true),
                  _buildLessonTile('Understanding React', '06:12 min', false),
                  _buildLessonTile('Create first React project', '43:58 min', false),
                  _buildLessonTile('Build React', '26:18 min', false),
                ],
              ),
            ),
          ),
          // Bară de înscriere jos
          _buildBottomEnrollBar(),
        ],
      ),
    );
  }

  Widget _buildVideoBanner() {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Imaginea PNG completă exportată din Figma
            Image.asset(
              'assets/images/course_overview_banner.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.contain,

            ),
            // Doar butonul portocaliu de Play suprapus pe mijloc
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: AppColors.orangeButton,
                size: 36,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonTile(String title, String duration, bool isActive) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: isActive ? AppColors.orangeButton : AppColors.orangeButton.withOpacity(0.1),
            child: Icon(
              Icons.play_arrow,
              color: isActive ? Colors.white : AppColors.orangeButton,
              size: 22,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 3),
                Text(duration, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.orangeButton, size: 20),
        ],
      ),
    );
  }

  Widget _buildBottomEnrollBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('Free', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.orangeButton)),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.orangeButton,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Enroll Now', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
          )
        ],
      ),
    );
  }
}