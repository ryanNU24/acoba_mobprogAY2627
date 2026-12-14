import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';
import 'newsfeed_screen.dart';
class NotificationScreen extends StatelessWidget {
 const NotificationScreen({super.key});
 @override
 Widget build(BuildContext context) {
   final posts = NewsfeedScreen.posts;
   return ListView.separated(
     itemCount: posts.length,
     separatorBuilder: (context, index) => const Divider(height: 1),
     itemBuilder: (context, index) {
       final post = posts[index];
       return CustomInformation(
         name: post.name,
         post: 'Update ${index + 1}',
         description: 'Shared on Facebook.',
         openDetails: true,
         date: post.date,
         numOfLikes: post.likes,
         imageUrl: post.avatarAsset,
         postImageUrl: post.imageAsset,
         postContent: post.message,
         showPostPlaceholder: post.showPlaceholder,
       );
     },
   );
 }
}