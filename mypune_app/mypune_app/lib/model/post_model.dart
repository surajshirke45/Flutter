//import 'package:forum/models/author_model.dart';
//import 'package:forum/models/replies_model.dart';
import 'package:mypune_app/model/author_model.dart';
import 'package:mypune_app/model/replies_model.dart';

class Question {
  String question;
  String content;
  int votes;
  int repliesCount;
  int views;
  String createdAt;
  Author author;
  List<Reply> replies;

  Question(
      {required this.question,
      required this.content,
      required this.votes,
      required this.repliesCount,
      required this.views,
      required this.createdAt,
      required this.author,
      required this.replies});
}

List<Question> questions = [
  Question(
      author: mike,
      question: 'Hidden gems in pune',
      content:
          "Pune is known for its rich culture and heritage, but there are lesser-known spots that only locals might know. Share your recommendations for unique places to explore, from quaint cafes to historical landmarks.",
      createdAt: "1h ago",
      views: 120,
      votes: 100,
      repliesCount: 80,
      replies: replies),
  Question(
      author: john,
      question: 'Best trekking spots around Pune for beginners?',
      content:
          "Pune is surrounded by stunning forts and trekking trails. Which are the best options for beginners or those looking for short, easy hikes?",
      createdAt: "2h ago",
      views: 20,
      votes: 10,
      repliesCount: 10,
      replies: replies),
  Question(
      author: sam,
      question: ' What are the best street food joints in Pune',
      content:
         "Pune’s street food is legendary! From vada pavs to mastani, where can one find the best and most authentic flavors of Pune?",
      createdAt: "4h ago",
      views: 220,
      votes: 107,
      repliesCount: 67,
      replies: replies),
  Question(
      author: mark,
      question: ' What are the top educational institutions in Pune?',
      content:
      "Pune is often referred to as the Oxford of the East. Which schools, colleges, or universities stand out for their academic excellence or unique programs?",
          
      createdAt: "10h ago",
      views: 221,
      votes: 109,
      repliesCount: 67,
      replies: replies),
  Question(
      author: justin,
      question: 'pune schools',
      content:
          "Pune is often referred to as the Oxford of the East. Which schools, colleges, or universities stand out for their academic excellence or unique programs?",
      createdAt: "24h ago",
      views: 325,
      votes: 545,
      repliesCount: 120,
      replies: replies),
];
