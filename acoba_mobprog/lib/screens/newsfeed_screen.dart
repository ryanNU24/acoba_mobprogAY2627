import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const _posts = [
    _Post(
      'Ryan',
      'Kamusta?',
      'December 1',
      108,
      avatarAsset: 'assets/images/profile_photo.jpg',
    ),
    _Post(
      'Roben Juanatas',
      'Kicking off the holiday season!',
      'December 2',
      809,
      imageAsset: 'assets/images/owl.jpg',
    ),
    _Post('Mia', 'Our group finished the app prototype.', 'December 3', 31),
    _Post(
      'Alex',
      'Here’s a look at our project board.',
      'December 4',
      47,
      showPlaceholder: true,
    ),
    _Post('Sam', 'Anyone up for a study session?', 'December 5', 16),
    _Post(
      'Ella',
      'Photos from the campus fair.',
      'December 6',
      62,
      showPlaceholder: true,
    ),
    _Post('Noah', 'Thanks for helping with the demo!', 'December 7', 23),
    _Post(
      'Lia',
      'A sneak peek at our poster.',
      'December 8',
      39,
      showPlaceholder: true,
    ),
    _Post('Kai', 'Good luck on the practical exam!', 'December 9', 54),
    _Post(
      'Sofia',
      'One more photo from our exhibit.',
      'December 10',
      71,
      showPlaceholder: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];

        return PostCard(
        userName: post.name,
        postContent: post.message,
        date: post.date,
        numOfLikes: post.likes,
        hasImage: post.showPlaceholder || post.imageAsset != null,
        imageUrl: post.imageAsset,
        profileImageUrl: post.avatarAsset,
        );
      },
    );
  }
}

class _Post {
  const _Post(
    this.name,
    this.message,
    this.date,
    this.likes, {
    this.showPlaceholder = false,
    this.imageAsset,
    this.avatarAsset,
  });

  final String name;
  final String message;
  final String date;
  final int likes;
  final bool showPlaceholder;
  final String? imageAsset;
  final String? avatarAsset;
}