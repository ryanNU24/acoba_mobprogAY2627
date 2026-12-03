import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:surname_mobprog/widgets/custom_text.dart';

import '../constants.dart';

class NewsfeedCard extends StatefulWidget {
  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImage,
    this.imageAsset,
    this.avatarAsset,
  });

  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String? imageAsset;
  final String? avatarAsset;

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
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
    final imageAsset = widget.imageAsset;
    final avatarAsset = widget.avatarAsset;
    final showImage = widget.hasImage ?? (imageAsset != null);

    const placeholder = Placeholder(
      color: Colors.blueGrey,
      strokeWidth: 1,
    );

    return Card(
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  foregroundImage:
                      avatarAsset == null ? null : AssetImage(avatarAsset),
                  child: const Icon(Icons.person),
                ),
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
                child: imageAsset == null
                    ? placeholder
                    : Image.asset(
                        imageAsset,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            placeholder,
                      ),
              ),
            ],
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                '$likeCount likes · ${_comments.length} comments',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            const Divider(),
            Wrap(
              alignment: WrapAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: _liked ? fbPrimary : fbDarkPrimary,
                  ),
                  onPressed: () => setState(() => _liked = !_liked),
                  icon: Icon(
                    _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  ),
                  label: Text(_liked ? 'Liked' : 'Like'),
                ),
                TextButton.icon(
                  onPressed: () => _commentFocus.requestFocus(),
                  icon: const Icon(Icons.chat_bubble_outline),
                  label: const Text('Comment'),
                ),
                TextButton.icon(
                  onPressed: _sharePost,
                  icon: const Icon(Icons.share_outlined),
                  label: const Text('Share'),
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                const CircleAvatar(radius: 16, child: Icon(Icons.person)),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    focusNode: _commentFocus,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _submitComment(),
                    decoration: InputDecoration(
                      hintText: 'Write a comment…',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        tooltip: 'Send comment',
                        onPressed: _submitComment,
                        icon: const Icon(Icons.send),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (_comments.isNotEmpty)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () =>
                      setState(() => _showComments = !_showComments),
                  child: Text(_showComments ? 'Hide comments' : 'View comments'),
                ),
              ),
            if (_showComments)
              for (final comment in _comments)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(comment),
                ),
          ],
        ),
      ),
    );
  }
}