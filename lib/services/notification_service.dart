import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class NotificationService {

  final FirebaseMessaging
      _firebaseMessaging =
      FirebaseMessaging.instance;

  Future<void> initialize(
    BuildContext context,
  ) async {

    await _firebaseMessaging
        .requestPermission();

    String? token =
        await _firebaseMessaging.getToken();

    print("FCM TOKEN:");
    print(token);

    await FirebaseMessaging.instance
        .subscribeToTopic("spamtest");

    print("Subscribed to spamtest");

    FirebaseMessaging.onMessage.listen(

      (RemoteMessage message) {

        if (message.notification != null) {

          ScaffoldMessenger.of(context)
              .showSnackBar(

            SnackBar(

              backgroundColor:
                  Colors.pinkAccent,

              behavior:
                  SnackBarBehavior.floating,

              content: Text(

                '${message.notification!.title}\n'
                '${message.notification!.body}',
              ),
            ),
          );
        }
      },
    );
  }
}