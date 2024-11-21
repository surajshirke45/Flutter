import 'package:flutter/material.dart';
import 'package:mypune_app/model/post_model.dart';
import 'package:mypune_app/view/post_screen.dart';

class Posts extends StatefulWidget {
  const Posts({super.key});

  @override
  PostsState createState() => PostsState();
}

class PostsState extends State<Posts> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: questions
          .map((question) => GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PostScreen(
                        question: question,
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 180,
                  margin:
                      EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        offset: Offset(0, 4),
                        blurRadius: 10.0,
                      )
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(15.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Author and Question Row
                        _buildAuthorRow(context, question),
                        // Content Preview
                        _buildContentPreview(question),
                        // Stats Row
                        _buildStatsRow(question),
                      ],
                    ),
                  ),
                ),
              ))
          .toList(),
    );
  }

  Widget _buildAuthorRow(BuildContext context, Question question) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(question.author.imageUrl),
              radius: 24,
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question.author.name,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  question.createdAt,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        Icon(
          Icons.bookmark_border,
          color: Colors.black,
        ),
      ],
    );
  }

  Widget _buildContentPreview(Question question) {
    return Container(
      alignment: Alignment.centerLeft,
      child: Text(
        question.content.length > 80
            ? "${question.content.substring(0, 80)}..."
            : question.content,
        style: TextStyle(
          color: Colors.black,
          fontSize: 14,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildStatsRow(Question question) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStat(Icons.thumb_up_alt_outlined, "${question.votes} votes"),
        _buildStat(Icons.comment_outlined, "${question.repliesCount} replies"),
        _buildStat(Icons.visibility_outlined, "${question.views} views"),
      ],
    );
  }

  Widget _buildStat(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.black,
        ),
        SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
