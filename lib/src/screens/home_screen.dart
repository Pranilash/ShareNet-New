import 'package:flutter/material.dart';
import '../models/item.dart';
import '../widgets/item_card.dart';
import '../../widgets/quick_actions_widget.dart';

class HomeScreen extends StatelessWidget {
  final List<Item> allItems = [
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
      title: 'Calculator',
      description: 'Scientific calculator, barely used.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'Dave',
      status: ItemStatus.requested,
    ),
    Item(
      id: '5',
      title: 'Laptop Charger',
      description: 'Request for HP laptop charger.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'Eve',
      status: ItemStatus.requested,
    ),
    Item(
      id: '6',
      title: 'Drawing Kit',
      description: 'Request for drawing kit for art class.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'Frank',
      status: ItemStatus.requested,
    ),
  ];

  List<Item> get latestItems => allItems.where((item) => item.status == ItemStatus.requested || item.status == ItemStatus.received).toList();
  List<Item> get recentRequests => allItems.where((item) => item.status == ItemStatus.requested).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text('ShareNet Home', style: Theme.of(context).textTheme.titleLarge),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.background,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const QuickActionsWidget(),
                Text('Latest Uploads', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: GridView.builder(
                    key: ValueKey(latestItems.length),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: latestItems.length,
                    itemBuilder: (context, index) {
                      return Semantics(
                        label: 'Item card for ${latestItems[index].title}',
                        child: ItemCard(item: latestItems[index], onRequest: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Request sent for ${latestItems[index].title}')),
                          );
                        }),
                      );
                    },
                  ),
                ),
                SizedBox(height: 24),
                Text('Recent Requests', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Container(
                  height: 220,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: recentRequests.length,
                    separatorBuilder: (context, _) => SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      return Semantics(
                        label: 'Recent request for ${recentRequests[index].title}',
                        child: Container(
                          width: 180,
                          child: ItemCard(item: recentRequests[index]),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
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
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              // Already on Home
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/notifications');
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/feed');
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
