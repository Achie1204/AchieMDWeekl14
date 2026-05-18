import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {

  final IconData icon;
  final String title;

  const InfoCard({

    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: const Color(0xFFFFEEF3),

        borderRadius:
            BorderRadius.circular(18),
      ),

      child: Row(

        children: [

          Icon(
            icon,
            color: Colors.pinkAccent,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
            ),
          ),
        ],
      ),
    );
  }
}