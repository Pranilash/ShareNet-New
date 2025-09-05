import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/item.dart';
import '../widgets/item_card.dart';

class ProfileScreen extends StatefulWidget {
  final Function(ThemeMode) onThemeChanged;
  final ThemeMode themeMode;
  ProfileScreen({Key? key, required this.onThemeChanged, required this.themeMode}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final User user = User(
    id: 'u1',
    name: 'John Doe',
    profileImageUrl: 'https://via.placeholder.com/100',
    isSignedIn: true,
  );

  final List<Item> uploads = [
    Item(
      id: '1',
      title: 'Desk Lamp',
      description: 'LED lamp, gently used.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'John Doe',
      status: ItemStatus.requested,
    ),
    Item(
      id: '2',
      title: 'Backpack',
      description: 'Large backpack, good for travel.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'John Doe',
      status: ItemStatus.received,
    ),
  ];

  final List<Item> requests = [
    Item(
      id: '3',
      title: 'Laptop Charger',
      description: 'Request for HP laptop charger.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'Eve',
      status: ItemStatus.requested,
    ),
    Item(
      id: '4',
      title: 'Drawing Kit',
      description: 'Request for drawing kit for art class.',
      imageUrl: 'https://via.placeholder.com/150',
      owner: 'Frank',
      status: ItemStatus.returned,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        actions: [
          IconButton(
            icon: Icon(widget.themeMode == ThemeMode.dark ? Icons.wb_sunny : Icons.nightlight_round),
            tooltip: 'Toggle Dark/Light Mode',
            onPressed: () {
              widget.onThemeChanged(widget.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
            },
          ),
        ],
      ),
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(user.profileImageUrl),
                    ),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(user.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blueAccent),
                          onPressed: () {
                            // TODO: Implement edit name
                          },
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        // TODO: Implement upload/change DP
                      },
                      child: Text('Edit Profile Picture', style: TextStyle(color: Colors.blueAccent)),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    TabBar(
                      controller: _tabController,
                      tabs: [
                        Tab(text: 'My Uploads'),
                        Tab(text: 'My Requests'),
                      ],
                      indicatorColor: Colors.blueAccent,
                      labelColor: Colors.blueAccent,
                      unselectedLabelColor: Colors.grey,
                    ),
                    Container(
                      height: 400,
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          _buildItemList(uploads, 'No uploads yet.'),
                          _buildItemList(requests, 'No requests yet.'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pending Items', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    ...uploads.where((item) => item.status == ItemStatus.requested).map((item) => ListTile(
                      leading: Icon(Icons.pending_actions, color: Colors.orange),
                      title: Text(item.title),
                      subtitle: Text('Pending to be received'),
                    )),
                    ...requests.where((item) => item.status == ItemStatus.returned).map((item) => ListTile(
                      leading: Icon(Icons.assignment_return, color: Colors.blue),
                      title: Text(item.title),
                      subtitle: Text('Pending to be returned'),
                    )),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Rental Reminders', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    ListTile(
                      leading: Icon(Icons.timer, color: Colors.red),
                      title: Text('Backpack'),
                      subtitle: Text('Return by: 2025-09-10'),
                      trailing: TextButton(
                        onPressed: () {
                          // TODO: Contact owner to extend time
                        },
                        child: Text('Extend', style: TextStyle(color: Colors.blueAccent)),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItemList(List<Item> items, String emptyText) {
    if (items.isEmpty) {
      return Center(child: Text(emptyText));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ItemCard(item: items[index]);
      },
    );
  }
}
