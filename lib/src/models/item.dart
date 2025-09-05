class Item {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String owner;
  final ItemStatus status;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.owner,
    required this.status,
  });
}

enum ItemStatus {
  requested,
  received,
  returned,
}
