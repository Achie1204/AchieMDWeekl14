import 'package:flutter/material.dart';

import '../services/notification_service.dart';
import '../widgets/info_card.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  final NotificationService
      _notificationService =
      NotificationService();

  @override
  void initState() {

    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {

      _notificationService.initialize(
        context,
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        centerTitle: true,

        title: const Text(

          "Push Notification Lab",

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            children: [

              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(30),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(30),

                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.pink.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Column(

                  children: [

                    Container(

                      padding:
                          const EdgeInsets.all(25),

                      decoration: BoxDecoration(

                        shape: BoxShape.circle,

                        gradient: LinearGradient(
                          colors: [
                            Colors.pink.shade200,
                            Colors.pinkAccent,
                          ],
                        ),
                      ),

                      child: const Icon(
                        Icons.notifications_active,
                        size: 70,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(

                      "Notifications Enabled",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 25,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(

                      "Firebase Cloud Messaging",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 30),

                    const InfoCard(
                      icon: Icons.info_outline,
                      title:
                          "Waiting for notifications...",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Row(

                children: [

                  Expanded(
                    child: buildStatCard(
                      "FCM",
                      "Connected",
                      Icons.cloud_done,
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: buildStatCard(
                      "LIVE",
                      "Realtime",
                      Icons.wifi,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(20),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.pink.withOpacity(0.05),
                      blurRadius: 15,
                    ),
                  ],
                ),

                child: const Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(
                      "Terminal Output",

                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Check terminal for FCM token.",
                      style: TextStyle(
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStatCard(
    String value,
    String label,
    IconData icon,
  ) {

    return Container(

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color:
                Colors.pink.withOpacity(0.05),
            blurRadius: 15,
          ),
        ],
      ),

      child: Column(

        children: [

          Icon(
            icon,
            size: 35,
            color: Colors.pinkAccent,
          ),

          const SizedBox(height: 10),

          Text(

            value,

            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            label,

            style: const TextStyle(
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}