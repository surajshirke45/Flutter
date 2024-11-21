class Author{
  String name;
  String imageUrl;

  Author({
    required this.name,
    required this.imageUrl
  });
}

final Author mark = Author(
  name: 'Person1',
  imageUrl: 'assets/images/author1.jpg'
);

final Author john = Author(
  name: 'Person2',
  imageUrl: 'assets/images/author2.jpg'
);

final Author mike = Author(
  name: 'Person3',
  imageUrl: 'assets/images/author3.jpg'
);

final Author adam = Author(
  name: 'Person4',
  imageUrl: 'assets/images/author4.jpg'
);
final Author justin = Author(
  name: 'Person5',
  imageUrl: 'assets/images/author5.jpg'
);
final Author sam = Author(
  name: 'Person6',
  imageUrl: 'assets/images/author6.jpg'
);
final Author luther = Author(
  name: 'Person7',
  imageUrl: 'assets/images/author7.jpg'
);

final List<Author> authors = [
  luther,
  sam,
  justin,
  adam,
  mike,
  john,
  mark
];
