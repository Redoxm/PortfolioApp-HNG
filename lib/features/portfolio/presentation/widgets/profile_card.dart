import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {},
      elevation: 4,
      icon: const CircleAvatar(radius: 16, child: Text('AL')),
      label: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 6.0),
        child: Text('Abdulbashir'),
      ),
    );
  }
}
