import 'package:flutter/material.dart';
import '../models/item.dart';
import '../widgets/item_card.dart';

class FeedScreen extends StatefulWidget {
  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final List<Item> items = [
    Item(
      id: '1',
      title: 'Textbooks',
      description: 'Surplus math and science textbooks.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'Alice',
      status: ItemStatus.requested,
    ),
    Item(
      id: '2',
      title: 'Desk Lamp',
      description: 'LED lamp, gently used.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'Bob',
      status: ItemStatus.received,
    ),
    Item(
      id: '3',
      title: 'Backpack',
      description: 'Large backpack, good for travel.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'Carol',
      status: ItemStatus.returned,
    ),
    Item(
      id: '4',
      title: 'Laptop Charger',
      description: 'Request for HP laptop charger.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'Eve',
      status: ItemStatus.requested,
    ),
  ];

  String _filter = 'All';
  String _searchQuery = '';

  List<Item> get filteredItems {
    List<Item> filtered = items;
    if (_filter == 'Requested') {
      filtered = filtered.where((item) => item.status == ItemStatus.requested).toList();
    } else if (_filter == 'Uploaded') {
      filtered = filtered.where((item) => item.status != ItemStatus.requested).toList();
    }
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((item) => item.title.toLowerCase().contains(_searchQuery.toLowerCase()) || item.description.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Feed')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: Text('All'),
                  selected: _filter == 'All',
                  onSelected: (selected) {
                    setState(() => _filter = 'All');
                  },
                ),
                SizedBox(width: 8),
                ChoiceChip(
                  label: Text('Requested'),
                  selected: _filter == 'Requested',
                  onSelected: (selected) {
                    setState(() => _filter = 'Requested');
                  },
                ),
                SizedBox(width: 8),
                ChoiceChip(
                  label: Text('Uploaded'),
                  selected: _filter == 'Uploaded',
                  onSelected: (selected) {
                    setState(() => _filter = 'Uploaded');
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search items...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                return ItemCard(item: filteredItems[index]);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.feed), label: 'Feed'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/home');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/notifications');
              break;
            case 2:
              // Already on Feed
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/chat');
              break;
            case 4:
              Navigator.pushReplacementNamed(context, '/profile');
              break;
          }
        },
      ),
    );
  }
}
