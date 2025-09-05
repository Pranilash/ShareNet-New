import 'package:flutter/material.dart';
import '../models/item.dart';

class ItemDetailScreen extends StatelessWidget {
  final Item item;
  final VoidCallback? onRequest;

  const ItemDetailScreen({Key? key, required this.item, this.onRequest}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  item.imageUrl,
                  height: 180,
                  width: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset('assets/image.png', height: 180, width: 180, fit: BoxFit.cover);
                  },
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(item.title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(item.description, style: TextStyle(fontSize: 16)),
            SizedBox(height: 8),
            Text('Owner: ${item.owner}', style: TextStyle(fontSize: 14, color: Colors.grey[700])),
            SizedBox(height: 8),
            _statusBadge(item.status),
            Spacer(),
            if (item.status == ItemStatus.requested)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Share Item'),
                        content: Text('Do you want to share your item with ${item.owner}?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Cancel'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('You offered to share your item!')),
                              );
                            },
                            child: Text('Share'),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    backgroundColor: Colors.blueAccent,
                  ),
                  child: Text('Share with requester', style: TextStyle(color: Colors.white)),
                ),
              ),
            if (item.status != ItemStatus.requested)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Request Item'),
                        content: Text('Do you want to request this item from ${item.owner}?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Cancel'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Request sent!')),
                              );
                            },
                            child: Text('Request'),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    backgroundColor: Colors.green,
                  ),
                  child: Text('Request', style: TextStyle(color: Colors.white)),
                ),
              ),
          ],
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
