import 'package:flutter/material.dart';
import 'watch_room.dart';
import 'friends_area.dart';
import 'market_wall.dart';
import 'notify_list.dart';
import 'menu_panel.dart';
import 'message_dummy.dart';

class MainTabsPage extends StatefulWidget {
  const MainTabsPage({super.key});

  @override
  State<MainTabsPage> createState() => _MainTabsPageState();
}

class _MainTabsPageState extends State<MainTabsPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            'facebook',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1877F2),
              letterSpacing: -1,
            ),
          ),
          actions: [
            _circleButton(Icons.add, () {}),
            _circleButton(Icons.search, () {}),
            _circleButton(Icons.message, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MessageDummy()),
              );
            }),
            const SizedBox(width: 10),
          ],
          bottom: const TabBar(
            indicatorColor: Color(0xFF1877F2),
            labelColor: Color(0xFF1877F2),
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(icon: Icon(Icons.home, size: 28)),
              Tab(icon: Icon(Icons.ondemand_video, size: 28)),
              Tab(icon: Icon(Icons.people, size: 28)),
              Tab(icon: Icon(Icons.storefront, size: 28)),
              Tab(icon: Icon(Icons.notifications, size: 28)),
              Tab(icon: Icon(Icons.menu, size: 28)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            FeedColumn(),
            WatchRoom(),
            FriendsArea(),
            MarketWall(),
            NotifyList(),
            MenuPanel(),
          ],
        ),
      ),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onPressed) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.black, size: 22),
        onPressed: onPressed,
      ),
    );
  }
}

class FeedColumn extends StatelessWidget {
  const FeedColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _createPostCard(),
          const Divider(height: 8, thickness: 8, color: Color(0xFFCFD0D1)),
          _storiesStrip(),
          const Divider(height: 8, thickness: 8, color: Color(0xFFCFD0D1)),
          _recentPosts(),
        ],
      ),
    );
  }

  Widget _createPostCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      color: Colors.white,
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Text("What's on your mind?"),
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.photo_library, color: Colors.green),
        ],
      ),
    );
  }

  Widget _storiesStrip() {
    return Container(
      height: 200,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _musicStory(),
          const SizedBox(width: 6),
          _createStory(),
          const SizedBox(width: 6),
        ],
      ),
    );
  }

  Widget _musicStory() {
    return Container(
      width: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF26A69A), Color(0xFF4DB6AC)],
        ),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.music_note, color: Colors.black),
          ),
          SizedBox(height: 50),
          Text(
            'Music',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _createStory() {
    return Container(
      width: 110,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: const Center(
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                  ),
                  alignment: Alignment.bottomCenter,
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Create story',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 25,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _recentPosts() {
    return Column(
      children: [
        _postCard(
          name: 'Akaki Kality Council office',
          time: '3d',
          text:
              'It has been stated that the trees planted in the winter should be taken care of...',
          images: [
            'https://picsum.photos/300/300?random=881',
            'https://picsum.photos/300/300?random=882',
            'https://picsum.photos/300/300?random=883',
            'https://picsum.photos/300/300?random=884',
          ],
          likes: '125',
          comments: '45 shares',
        ),
        const Divider(thickness: 8, color: Color(0xFFCFD0D1)),
        _postCard(
          name: 'Travel Days',
          time: '5h',
          text:
              'Missing these summer vibes! ☀️🌴 Who else is ready for a vacation?',
          images: ['https://picsum.photos/400/300?random=901'],
          likes: '1.2K',
          comments: '203 comments',
        ),
        const Divider(thickness: 8, color: Color(0xFFCFD0D1)),
        _postCard(
          name: 'Tech Crunch',
          time: '1d',
          text: 'The new gadget everyone is talking about. Review coming soon.',
          images: [
            'https://picsum.photos/300/300?random=902',
            'https://picsum.photos/300/300?random=903',
          ],
          likes: '504',
          comments: '89 comments',
        ),
      ],
    );
  }

  Widget _postCard({
    required String name,
    required String time,
    required String text,
    required List<String> images,
    String likes = '0',
    String comments = '0 comments',
  }) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: Icon(Icons.business, color: Colors.white),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            time,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.public,
                            size: 12,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
                const SizedBox(width: 10),
                const Icon(Icons.close),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text, style: const TextStyle(fontSize: 15)),
                const SizedBox(height: 4),
                if (text.length > 50)
                  const Text('See more', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                if (name.contains('Council'))
                  const Row(
                    children: [
                      Icon(Icons.settings, size: 14, color: Colors.grey),
                      SizedBox(width: 4),
                      Text(
                        'Rate this translation',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          if (images.length == 1)
            Image.network(
              images[0],
              fit: BoxFit.cover,
              height: 250,
              width: double.infinity,
            )
          else
            SizedBox(
              height: 350,
              child: GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 2,
                crossAxisSpacing: 2,
                children: images
                    .map((img) => Image.network(img, fit: BoxFit.cover))
                    .toList(),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.thumb_up,
                    size: 10,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 4),
                Text(likes, style: TextStyle(color: Colors.grey[600])),
                const Spacer(),
                Text(comments, style: TextStyle(color: Colors.grey[600])),
              ],
            ),
          ),
          const Divider(height: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _actionButton(Icons.thumb_up_outlined, 'Like'),
              _actionButton(Icons.comment_outlined, 'Comment'),
              _actionButton(Icons.share_outlined, 'Share'),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.grey[600]),
      label: Text(label, style: TextStyle(color: Colors.grey[600])),
    );
  }
}
