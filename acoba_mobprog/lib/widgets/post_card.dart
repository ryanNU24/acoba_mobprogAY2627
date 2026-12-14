import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_info.dart' show MediaAvatar, mediaImageProvider;
import 'custom_text.dart';
class PostCard extends StatefulWidget {
 const PostCard({
   super.key,
   required this.userName,
   required this.postContent,
   required this.date,
   this.numOfLikes,
   this.hasImage,
   this.imageUrl,
   this.profileImageUrl,
 });
 final String userName;
 final String postContent;
 final String date;
 final int? numOfLikes;
 final bool? hasImage;
 final String? imageUrl;
 final String? profileImageUrl;
 @override
 State<PostCard> createState() => _PostCardState();
}
class _PostCardState extends State<PostCard> {
 final _commentController = TextEditingController();
 final _commentFocus = FocusNode();
 final _comments = <String>[];
 bool _liked = false;
 bool _showComments = false;
 @override
 void dispose() {
   _commentController.dispose();
   _commentFocus.dispose();
   super.dispose();
 }
 void _submitComment() {
   final comment = _commentController.text.trim();
   if (comment.isEmpty) return;
   setState(() {
     _comments.add(comment);
     _showComments = true;
   });
   _commentController.clear();
   _commentFocus.unfocus();
 }
 Future<void> _sharePost() async {
   await Clipboard.setData(ClipboardData(text: widget.postContent));
   if (!mounted) return;
   ScaffoldMessenger.of(context).showSnackBar(
     const SnackBar(content: Text('Post text copied to clipboard.')),
   );
 }
 @override
 Widget build(BuildContext context) {
   final likeCount = (widget.numOfLikes ?? 0) + (_liked ? 1 : 0);
   final image = mediaImageProvider(widget.imageUrl);
   final showImage = widget.hasImage ?? (image != null);
   const placeholder = Placeholder(color: Colors.blueGrey, strokeWidth: 1);
   return Card(
     margin: const EdgeInsets.all(10),
     clipBehavior: Clip.antiAlias,
     child: InkWell(
       onTap: () {
         Navigator.of(context).push<void>(
           MaterialPageRoute<void>(
             builder: (context) => DetailScreen(
               userName: widget.userName,
               postContent: widget.postContent,
               date: widget.date,
               numOfLikes: likeCount,
               postImage: showImage ? image : null,
               avatar: MediaAvatar(source: widget.profileImageUrl),
               showPlaceholder: showImage,
             ),
           ),
         );
       },
       child: Padding(
         padding: const EdgeInsets.all(12),
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.stretch,
           children: [
             Row(
               children: [
                 MediaAvatar(source: widget.profileImageUrl),
                 const SizedBox(width: 10),
                 Expanded(
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       CustomText(
                         text: widget.userName,
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                       ),
                       CustomText(
                         text: widget.date,
                         fontSize: ScreenUtil().setSp(12),
                         color: Colors.grey,
                       ),
                     ],
                   ),
                 ),
               ],
             ),
             const SizedBox(height: 8),
             CustomText(
               text: widget.postContent,
               fontSize: ScreenUtil().setSp(12),
               color: Colors.black,
             ),
             if (showImage) ...[
               const SizedBox(height: 8),
               AspectRatio(
                 aspectRatio: 1,
                 child: image == null
                     ? placeholder
                     : Image(
                         image: image,
                         fit: BoxFit.cover,
                         errorBuilder: (context, error, stackTrace) =>
                             placeholder,
                       ),
               ),
             ],
             Wrap(
               alignment: WrapAlignment.spaceBetween,
               children: [
                 TextButton.icon(
                   style: TextButton.styleFrom(
                     foregroundColor: _liked ? fbPrimary : fbDarkPrimary,
                   ),
                   onPressed: () => setState(() => _liked = !_liked),
                   icon: const Icon(Icons.thumb_up, size: 22),
                   label: Text('$likeCount'),
                 ),
                 TextButton.icon(
                   style: TextButton.styleFrom(foregroundColor: fbDarkPrimary),
                   onPressed: _commentFocus.requestFocus,
                   icon: const Icon(Icons.comment, size: 22),
                   label: const Text('Comment'),
                 ),
                 TextButton.icon(
                   style: TextButton.styleFrom(foregroundColor: fbDarkPrimary),
                   onPressed: _sharePost,
                   icon: const Icon(Icons.redo, size: 22),
                   label: const Text('Share'),
                 ),
               ],
             ),
             Row(
               children: [
                 const Icon(Icons.person, size: 22),
                 const SizedBox(width: 8),
                 Expanded(
                   child: TextField(
                     controller: _commentController,
                     focusNode: _commentFocus,
                     textInputAction: TextInputAction.send,
                     onSubmitted: (_) => _submitComment(),
                     decoration: InputDecoration(
                       hintText: 'Write a comment...',
                       hintStyle: const TextStyle(fontSize: 12),
                       isDense: true,
                       filled: true,
                       fillColor: Colors.grey.shade200,
                       contentPadding: const EdgeInsets.symmetric(
                         horizontal: 12,
                         vertical: 8,
                       ),
                       border: OutlineInputBorder(
                         borderRadius: BorderRadius.circular(14),
                         borderSide: BorderSide.none,
                       ),
                     ),
                   ),
                 ),
               ],
             ),
             Align(
               alignment: Alignment.centerLeft,
               child: TextButton(
                 style: TextButton.styleFrom(
                   foregroundColor: Colors.black87,
                   padding: EdgeInsets.zero,
                 ),
                 onPressed: () =>
                     setState(() => _showComments = !_showComments),
                 child: Text(_showComments ? 'Hide comments' : 'View comments'),
               ),
             ),
             if (_showComments) ...[
               if (_comments.isEmpty) const Text('No comments yet.'),
               for (final comment in _comments)
                 Padding(
                   padding: const EdgeInsets.symmetric(vertical: 4),
                   child: Text(comment),
                 ),
             ],
           ],
         ),
       ),
     ),
   );
 }
}