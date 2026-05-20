import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      
      home: const SettingsPage(),

      // home: const DeveloperProfilePage(),
    );
  }
}









// ================= SETTINGS PAGE =================

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Widget settingTile(
    IconData icon,
    Color color,
    String title,
    String subtitle,
  ) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(.15),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(icon, color: color),
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),

      subtitle: subtitle.isEmpty
          ? null
          : Text(
              subtitle,
              style: const TextStyle(color: Colors.grey),
            ),

      trailing: const Icon(Icons.chevron_right),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffeef1f4),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(vertical: 30),

                decoration: const BoxDecoration(
                  color: Colors.blueGrey,

                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(35),
                    bottomRight: Radius.circular(35),
                  ),
                ),

                child: Column(
                  children: [

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        Icon(
                          Icons.settings,
                          color: Colors.white,
                          size: 35,
                        ),

                        SizedBox(width: 8),

                        Text(
                          "Settings",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        const CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.white24,
                          child: Text(
                            "👩‍💻",
                            style: TextStyle(fontSize: 40),
                          ),
                        ),

                        const SizedBox(width: 20),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            const Text(
                              "Abeda Rabbani",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            const Text(
                              "CSE • 63rd Batch",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 15),

                            OutlinedButton(
                              onPressed: () {},

                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                  color: Colors.white54,
                                ),

                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(30),
                                ),
                              ),

                              child: const Text(
                                "Edit Profile →",
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Padding(
                padding: EdgeInsets.only(left: 20),

                child: Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    "ACCOUNT",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),

                decoration: BoxDecoration(
                  color: const Color(0xfff7f2f8),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  children: [

                    settingTile(
                      Icons.person_outline,
                      Colors.blue,
                      "My Profile",
                      "View & edit your info",
                    ),

                    const Divider(),

                    settingTile(
                      Icons.remove_red_eye_outlined,
                      Colors.red,
                      "Privacy",
                      "Manage permissions",
                    ),

                    const Divider(),

                    settingTile(
                      Icons.security,
                      Colors.green,
                      "Security",
                      "Password & 2FA",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Padding(
                padding: EdgeInsets.only(left: 20),

                child: Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    "PREFERENCES",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),

                decoration: BoxDecoration(
                  color: const Color(0xfff7f2f8),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  children: [

                    settingTile(
                      Icons.dark_mode_outlined,
                      Colors.deepPurple,
                      "Dark Mode",
                      "",
                    ),

                    const Divider(),

                    settingTile(
                      Icons.notifications_none,
                      Colors.orange,
                      "Notifications",
                      "",
                    ),

                    const Divider(),

                    settingTile(
                      Icons.language,
                      Colors.teal,
                      "Language",
                      "Bangla",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15),

                child: SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    onPressed: () {},

                    icon: const Icon(Icons.logout),

                    label: const Text(
                      "Log Out",
                      style: TextStyle(fontSize: 22),
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,

                      padding:
                          const EdgeInsets.symmetric(vertical: 18),

                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}