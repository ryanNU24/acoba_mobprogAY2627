import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants.dart';
class DetailScreen extends StatefulWidget {
 const DetailScreen({
   super.key,
   required this.userName,
   required this.postContent,
   required this.date,
   this.numOfLikes = 0,
   this.postImage,
   this.avatar,
   this.showPlaceholder = false,
 });
 final String userName;
 final String postContent;
 final String date;
 final int numOfLikes;
 final ImageProvider<Object>? postImage;
 final Widget? avatar;
 final bool showPlaceholder;
 @override
 State<DetailScreen> createState() => _DetailScreenState();
}
class _DetailScreenState extends State<DetailScreen> {
 late int _likes;
 final _comments = <String>[];
 bool _writingComment = false;
 @override
 void initState() {
   super.initState();
   _likes = widget.numOfLikes;
 }
 void _incrementLikes() {
   setState(() => _likes++);
 }
 void _submitComment(String value) {
   final comment = value.trim();
   if (comment.isEmpty) return;
   setState(() {
     _comments.add(comment);
     _writingComment = false;
   });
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
   final image = widget.postImage;
   final textTheme = Theme.of(context).textTheme;
   const placeholder = Placeholder(color: Colors.blueGrey, strokeWidth: 1);
   return Scaffold(
     appBar: AppBar(
       centerTitle: true,
       title: Text(widget.userName),
     ),
     body: ListView(
       children: [
         if (image != null || widget.showPlaceholder)
           AspectRatio(
             aspectRatio: 1,
             child: image == null
                 ? placeholder
                 : Image(
                     image: image,
                     fit: BoxFit.cover,
                     errorBuilder: (context, error, stackTrace) => placeholder,
                   ),
           ),
         Padding(
           padding: const EdgeInsets.all(16),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             children: [
               Row(
                 children: [
                   widget.avatar ??
                       const CircleAvatar(child: Icon(Icons.person)),
                   const SizedBox(width: 10),
                   Expanded(
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(widget.userName, style: textTheme.titleMedium),
                         if (widget.date.isNotEmpty)
                           Text(widget.date, style: textTheme.bodySmall),
                       ],
                     ),
                   ),
                 ],
               ),
               const SizedBox(height: 12),
               Text(widget.postContent, style: textTheme.bodyLarge),
               const Divider(height: 24),
               Wrap(
                 alignment: WrapAlignment.spaceBetween,
                 children: [
                   TextButton.icon(
                     onPressed: _incrementLikes,
                     icon: const Icon(Icons.thumb_up),
                     label: Text(_likes == 0 ? 'Like' : '$_likes'),
                     style: TextButton.styleFrom(
                       foregroundColor: fbDarkPrimary,
                     ),
                   ),
                   TextButton.icon(
                     onPressed: () => setState(() => _writingComment = true),
                     icon: const Icon(Icons.comment),
                     label: const Text('Comment'),
                   ),
                   TextButton.icon(
                     onPressed: _sharePost,
                     icon: const Icon(Icons.redo),
                     label: const Text('Share'),
                   ),
                 ],
               ),
               if (_writingComment)
                 TextField(
                   autofocus: true,
                   textInputAction: TextInputAction.send,
                   onSubmitted: _submitComment,
                   decoration: const InputDecoration(
                     hintText: 'Write a comment...',
                   ),
                 ),
               for (final comment in _comments)
                 Padding(
                   padding: const EdgeInsets.symmetric(vertical: 4),
                   child: Text(comment),
                 ),
             ],
           ),
         ),
       ],
     ),
   );
 }
}