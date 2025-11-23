import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/view/7_create_profile.dart';
import 'package:smarthire/view/13_job_profile.dart';
import 'package:flutter/material.dart';

class JobApplicationScreen extends StatefulWidget {
  const JobApplicationScreen({Key? key}) : super(key: key);

  @override
  State<JobApplicationScreen> createState() => _JobApplicationScreenState();
}

class _JobApplicationScreenState extends State<JobApplicationScreen> {
  String? selectedPost;

  final List<String> jobPosts = [
    'Security Guard',
    'Security Supervisor',
    'Security Inspector',
    'Security Officer',
    'Security Specialist',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job application'),
        leading: const Icon(Icons.arrow_back),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select post for which you are applying?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            ...jobPosts.map((post) => RadioListTile<String>(
              title: Text(post),
              value: post,
              groupValue: selectedPost,
              onChanged: (value) {
                setState(() {
                  selectedPost = value;
                });
              },
            )),
            //const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedPost != null
                    ? () {
                  final int index = jobPosts.indexOf(selectedPost!);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => job_profile(
                        activeIndex: index,
                        jobtitle: selectedPost!,
                      ),
                    ),
                  );
                }
                    : null,
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.resolveWith<Color>(
                        (Set<MaterialState> states) {
                      if (states.contains(MaterialState.disabled)) {
                        return Colors.grey;
                      }
                      return Colors.red;
                    },
                  ),
                ),
                child: const Text('Next'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}