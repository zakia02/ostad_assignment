import 'package:flutter/material.dart';

class CourseGridPage extends StatelessWidget {
  const CourseGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = Course.sampleData;
    return Scaffold(
      appBar: AppBar(title: const Text("Courses")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: courses.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.70,
          ),
          itemBuilder: (context, i) => CourseCard(course: courses[i]),
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {},
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 3,
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Banner + overlay + badge
            SizedBox(
              height: 120,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(course.imagePath, fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.5),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),

                  // Badge top-right
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  _metaChip(course.batch),
                  const SizedBox(width: 6),
                  _metaChip(course.monthsLeft),
                  const SizedBox(width: 6),
                  _metaChip(course.daysLeft),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Divider(height: 1),
            const SizedBox(height: 20),
            // Meta row: e.g. “Batch ৬”, “৬ মাস বাকি”, “৬ দিন বাকি”
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                course.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Spacer(),
            // Bottom: button row
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 10),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        textStyle: const TextStyle(fontSize: 13),
                      ),
                      onPressed: () {},
                      label: Icon(Icons.arrow_forward, color: Colors.black),
                      icon: Text(
                        "বিস্তারিত দেখুন",
                        style: TextStyle(color: Colors.black),
                      ),
                      // child: const Text("বিস্তারিত দেখুন"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metaChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, color: Colors.black87),
      ),
    );
  }
}

class Course {
  final String title;
  final String imagePath;

  final String batch;
  final String monthsLeft;
  final String daysLeft;

  Course({
    required this.title,
    required this.imagePath,

    required this.batch,
    required this.monthsLeft,
    required this.daysLeft,
  });

  static final sampleData = <Course>[
    Course(
      title: "Full Stack Web Development with JavaScript (MERN)",
      imagePath: "assets/mern.jpg",

      batch: "৬ মাস বাকি",
      monthsLeft: "৬ মাস বাকি",
      daysLeft: "৬ দিন বাকি",
    ),
    Course(
      title: "Full Stack Web Development with Python, Django & React",
      imagePath: "assets/python.jpg",

      batch: "৫ মাস বাকি",
      monthsLeft: "৫ মাস বাকি",
      daysLeft: "৪১ দিন বাকি",
    ),
    Course(
      title: "Full Stack Web Development with ASP.Net Core",
      imagePath: "assets/web.jpg",

      batch: "৭ মাস বাকি",
      monthsLeft: "৭ মাস বাকি",
      daysLeft: "১০ দিন বাকি",
    ),
    Course(
      title: "SQA: Manual & Automated Testing",
      imagePath: "assets/sqa.jpg",

      batch: "৫ মাস বাকি",
      monthsLeft: "৫ মাস বাকি",
      daysLeft: "২০ দিন বাকি",
    ),
  ];
}
