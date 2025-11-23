
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/view/7_create_profile.dart';
import 'package:smarthire/widget/app_dropdown_button.dart';
import 'package:smarthire/view/11_job_apply_selecttitle.dart';



class SmarthireDashboard extends StatelessWidget {
   SmarthireDashboard({super.key});


  String languageapplication = "English";
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 178,
                    height: 30,
                    child: SvgPicture.asset(
                      'assets/logo/smarthire.svg',
                      fit: BoxFit.contain,
                    )
                  ),
                   /*app_dropdown_button (header: "a", options: ["En", "Hi"],
                    value: languageapplication, ddheight: 20,
                    onChanged: (selected) => languageapplication = selected),
*/

                 DropdownButton<String>(
                    value: "English",
                    items: [
                      DropdownMenuItem(value: "English", child: Text("English")),
                    ],
                    onChanged: null,
                  ),
/**/                  const CircleAvatar(
                    backgroundColor: Colors.red,
                    child: Text("S", style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),

            // Greeting Hi, Ram Malik
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Hi, Ram Malik",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Job Banner - Jobs available in SIS
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  const Text(
                    "Jobs available in SIS",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "9K+",
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.red,
                    ),
                    onPressed: () {},
                    child: const Text("APPLY NOW"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Complete your Profile 80%
/*            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Complete your Profile 80%",
                    style: TextStyle(color: Colors.white),
                  ),
                  Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                ],
              ),
            ),*/
            Container(

              color: AppColors.headline,
              height: 64,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

              child: AppButton(
                text: "Complete your profile ",
                height: 24,
                width: 320,
                paddingLR: 0,
                paddingTB: 0,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const JobApplicationScreen()),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Stats
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  ListTile(
                    title: Text("Employees working"),
                    trailing: Text("5000K+"),
                  ),
                  Divider(),
                  ListTile(
                    title: Text("Recruit Last Month"),
                    trailing: Text("1500K+"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Testimonial
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "What our employee says",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Rohan Mohan Malik", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("Security Department", style: TextStyle(color: Colors.black54)),
                        SizedBox(height: 8),
                        Text(
                          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been...",
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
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
}