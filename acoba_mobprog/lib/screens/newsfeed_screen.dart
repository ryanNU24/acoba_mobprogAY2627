import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
class NewsfeedScreen extends StatelessWidget {
 const NewsfeedScreen({super.key});
 static const posts = [
   FeedPost(
     'Ryan',
     'Kamusta?',
     'December 1',
     108,
     avatarAsset: 'assets/images/profile_photo.jpg',
   ),
   FeedPost(
     'Roben Juanatas',
     'Kicking off the holiday season!',
     'December 2',
     809,
     imageAsset: 'assets/images/owl.jpg',
   ),
   FeedPost(
     'Mia',
     'Our group finished the app prototype.',
     'December 3',
     31,
   ),
   FeedPost(
     'Alex',
     'Here’s a look at our project board.',
     'December 4',
     47,
     showPlaceholder: true,
   ),
   FeedPost(
     'Sam',
     'Anyone up for a study session?',
     'December 5',
     16,
   ),
   FeedPost(
     'Ella',
     'Photos from the campus fair.',
     'December 6',
     62,
     showPlaceholder: true,
   ),
   FeedPost(
     'Noah',
     'Thanks for helping with the demo!',
     'December 7',
     23,
   ),
   FeedPost(
     'Lia',
     'A sneak peek at our poster.',
     'December 8',
     39,
     showPlaceholder: true,
   ),
   FeedPost(
     'Kai',
     'Good luck on the practical exam!',
     'December 9',
     54,
   ),
   FeedPost(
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
     itemCount: posts.length,
     itemBuilder: (context, index) {
       final post = posts[index];
       return PostCard(
         key: ValueKey(index),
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
class FeedPost {
 const FeedPost(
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