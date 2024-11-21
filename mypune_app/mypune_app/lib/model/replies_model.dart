//import 'package:forum/models/author_model.dart';
import 'package:mypune_app/model/author_model.dart';

class Reply {
  Author author;
  String content;
  int likes;

  Reply({required this.author, required this.content, required this.likes});
}

List<Reply> replies = [
  Reply(
      author: mike,
      content:
          "Vetal Tekdi and Pataleshwar Cave Temple are serene spots, while Pagdandi Café offers a cozy retreat. For nature enthusiasts, Bhigwan Bird Sanctuary is perfect during winters.",
      likes: 10),
  Reply(
      author: john,
      content:
          "Vetal Tekdi and Pataleshwar Cave Temple are serene spots, while Pagdandi Café offers a cozy retreat. For nature enthusiasts, Bhigwan Bird Sanctuary is perfect during winters.",
      likes: 120),
  Reply(
      author: mark,
      content:
          "Vetal Tekdi and Pataleshwar Cave Temple are serene spots, while Pagdandi Café offers a cozy retreat. For nature enthusiasts, Bhigwan Bird Sanctuary is perfect during winters.",
      likes: 67),
  Reply(
      author: sam,
      content:
          "Vetal Tekdi and Pataleshwar Cave Temple are serene spots, while Pagdandi Café offers a cozy retreat. For nature enthusiasts, Bhigwan Bird Sanctuary is perfect during winters.",
      likes: 34),
  Reply(
      author: adam,
      content:
          "Vetal Tekdi and Pataleshwar Cave Temple are serene spots, while Pagdandi Café offers a cozy retreat. For nature enthusiasts, Bhigwan Bird Sanctuary is perfect during winters.",
      likes: 89),
  Reply(
      author: luther,
      content:
          "Vetal Tekdi and Pataleshwar Cave Temple are serene spots, while Pagdandi Café offers a cozy retreat. For nature enthusiasts, Bhigwan Bird Sanctuary is perfect during winters.",
      likes: 12),
  Reply(
      author: justin,
      content:
          "Vetal Tekdi and Pataleshwar Cave Temple are serene spots, while Pagdandi Café offers a cozy retreat. For nature enthusiasts, Bhigwan Bird Sanctuary is perfect during winters.",
      likes: 27),
];
