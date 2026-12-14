import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
class CustomInformation extends StatelessWidget {
 const CustomInformation({
   super.key,
   required this.name,
   required this.post,
   required this.description,
   this.imageUrl,
   this.icon,
   this.openDetails = false,
   this.date = '',
   this.numOfLikes = 0,
   this.postImageUrl,
   this.postContent,
   this.showPostPlaceholder = false,
 });
 final String name;
 final String post;
 final String description;
 final String? imageUrl;
 final Widget? icon;
 final bool openDetails;
 final String date;
 final int numOfLikes;
 final String? postImageUrl;
 final String? postContent;
 final bool showPostPlaceholder;
 @override
 Widget build(BuildContext context) {
   final avatar = icon ?? MediaAvatar(source: imageUrl);
   return InkWell(
     onTap: openDetails
         ? () {
             Navigator.of(context).push<void>(
               MaterialPageRoute<void>(
                 builder: (context) => DetailScreen(
                   userName: name,
                   postContent: postContent ?? description,
                   date: date,
                   numOfLikes: numOfLikes,
                   postImage: mediaImageProvider(postImageUrl),
                   showPlaceholder: showPostPlaceholder,
                   avatar: avatar,
                 ),
               ),
             );
           }
         : null,
     child: Padding(
       padding: EdgeInsets.all(ScreenUtil().setSp(15)),
       child: Row(
         children: [
           avatar,
           SizedBox(width: ScreenUtil().setWidth(10)),
           Expanded(
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 CustomText(
                   text: name,
                   fontSize: ScreenUtil().setSp(20),
                   color: Colors.black,
                   fontWeight: FontWeight.w800,
                 ),
                 CustomText(
                   text: 'Posted: $post',
                   fontSize: ScreenUtil().setSp(13),
                   color: Colors.black,
                 ),
                 CustomText(
                   text: description,
                   fontSize: ScreenUtil().setSp(12),
                   color: Colors.black,
                   fontStyle: FontStyle.italic,
                 ),
                 if (date.isNotEmpty)
                   CustomText(
                     text: date,
                     fontSize: ScreenUtil().setSp(12),
                     color: Colors.grey,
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
ImageProvider<Object>? mediaImageProvider(String? source) {
 final path = source?.trim();
 if (path == null || path.isEmpty) return null;
 final uri = Uri.tryParse(path);
 if (uri != null &&
     uri.hasAuthority &&
     (uri.scheme == 'https' || uri.scheme == 'http')) {
   return NetworkImage(path);
 }
 return AssetImage(path);
}
class MediaAvatar extends StatelessWidget {
 const MediaAvatar({super.key, this.source, this.radius = 20});
 final String? source;
 final double radius;
 @override
 Widget build(BuildContext context) {
   final image = mediaImageProvider(source);
   const fallback = Icon(Icons.person);
   return CircleAvatar(
     radius: radius,
     child: image == null
         ? fallback
         : ClipOval(
             child: Image(
               image: image,
               width: radius * 2,
               height: radius * 2,
               fit: BoxFit.cover,
               errorBuilder: (context, error, stackTrace) => fallback,
             ),
           ),
   );
 }
}