import 'package:flutter/material.dart';
import '../models/item.dart';
import '../screens/item_detail_screen.dart';

class ItemCard extends StatelessWidget {
  final Item item;
  final VoidCallback? onRequest;

  const ItemCard({Key? key, required this.item, this.onRequest}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 280,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ItemDetailScreen(item: item, onRequest: onRequest),
            ),
          );
        },
        child: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 16,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                child: SizedBox(
                  height: 140,
                  width: double.infinity,
                  child: Image.network(
                    item.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        'assets/item_placeholder.png',
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Roboto')), // Instagram-like font
                      SizedBox(height: 6),
                      Text(item.description, style: TextStyle(color: Colors.grey[800], fontSize: 14), maxLines: 2, overflow: TextOverflow.ellipsis),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.blueAccent,
                                child: Icon(Icons.person, size: 14, color: Colors.white),
                              ),
                              SizedBox(width: 6),
                              Text('By ${item.owner}', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                            ],
                          ),
                          _statusBadge(item.status),
                        ],
                      ),
                      Spacer(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusBadge(ItemStatus status) {
    String text;
    Color color;
    switch (status) {
      case ItemStatus.requested:
        text = 'Requested';
        color = Colors.orange;
        break;
      case ItemStatus.received:
        text = 'Received';
        color = Colors.green;
        break;
      case ItemStatus.returned:
        text = 'Returned';
        color = Colors.blue;
        break;
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text, style: TextStyle(color: color, fontSize: 12)),
    );
  }
}
