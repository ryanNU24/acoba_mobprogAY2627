import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const _posts = [
    (name: 'Ryan', message: 'Kamusta?', date: 'December 1', likes: 108, placeholder: false),
    (name: 'Roben Juanatas', message: 'Kicking off the holiday season!', date: 'December 2', likes: 809, placeholder: true),
    (name: 'Mia', message: 'Our group finished the app prototype.', date: 'December 3', likes: 31, placeholder: false),
    (name: 'Alex', message: 'Here’s a look at our project board.', date: 'December 4', likes: 47, placeholder: true),
    (name: 'Sam', message: 'Anyone up for a study session?', date: 'December 5', likes: 16, placeholder: false),
    (name: 'Ella', message: 'Photos from the campus fair.', date: 'December 6', likes: 62, placeholder: true),
    (name: 'Noah', message: 'Thanks for helping with the demo!', date: 'December 7', likes: 23, placeholder: false),
    (name: 'Lia', message: 'A sneak peek at our poster.', date: 'December 8', likes: 39, placeholder: true),
    (name: 'Kai', message: 'Good luck on the practical exam!', date: 'December 9', likes: 54, placeholder: false),
    (name: 'Sofia', message: 'One more photo from our exhibit.', date: 'December 10', likes: 71, placeholder: true),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];

        return NewsfeedCard(
          userName: post.name,
          postContent: post.message,
          date: post.date,
          numOfLikes: post.likes,
          hasImage: post.placeholder,
        );
      },
    );
  }
}