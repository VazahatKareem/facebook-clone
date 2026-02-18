import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../../../core/theme/app_theme.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Top AppBar with Logo and Icons
          SliverAppBar(
            floating: true,
            title: Row(
              children: [
                _buildAssetImage('assets/fb_logo.png', height: 35),
                const SizedBox(width: 8),
                const Text('facebook'),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {},
                style: IconButton.styleFrom(backgroundColor: Colors.grey[200]),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.chat_bubble),
                onPressed: () {},
                style: IconButton.styleFrom(backgroundColor: Colors.grey[200]),
              ),
              const SizedBox(width: 8),
            ],
          ),

          // Main Navigation Tabs (The "Video" button is here)
          SliverPersistentHeader(
            pinned: true,
            delegate: _NavigationHeaderDelegate(controller: controller),
          ),

          // Post Composer
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: _buildAssetProvider(
                      'assets/profile.png',
                      'https://picsum.photos/id/1027/150/150',
                    ),
                    radius: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "What's on your mind?",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: Divider(height: 1, thickness: 1)),

          // Quick Action Buttons
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _actionButton(Icons.videocam, "Live", Colors.red),
                  _actionButton(Icons.photo_library, "Photo", Colors.green),
                  _actionButton(Icons.video_call, "Room", Colors.purple),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 10)),

          // Story Bar
          SliverToBoxAdapter(
            child: Container(
              height: 200,
              padding: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return _StoryItem(index: index);
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 10)),

          // Dummy Feed
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _PostItem(index: index),
              childCount: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String text, Color color) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: color, size: 20),
      label: Text(text, style: const TextStyle(color: Colors.black54)),
    );
  }
}

// Global Image Helpers for Asset-First Loading
Widget _buildAssetImage(
  String assetPath, {
  double? height,
  double? width,
  BoxFit fit = BoxFit.contain,
  String? networkUrl,
}) {
  return Image.asset(
    assetPath,
    height: height,
    width: width,
    fit: fit,
    errorBuilder: (context, error, stackTrace) {
      if (networkUrl != null) {
        return Image.network(
          networkUrl,
          height: height,
          width: width,
          fit: fit,
          loadingBuilder: (c, child, progress) => progress == null
              ? child
              : Container(
                  height: height,
                  width: width,
                  color: Colors.grey[200],
                ),
          errorBuilder: (c, e, s) => _buildFallbackIcon(assetPath, height),
        );
      }
      return _buildFallbackIcon(assetPath, height);
    },
  );
}

Widget _buildFallbackIcon(String path, double? size) {
  return Icon(
    path.contains('logo') ? Icons.facebook : Icons.image,
    color: AppTheme.facebookBlue,
    size: size ?? 24,
  );
}

ImageProvider _buildAssetProvider(String assetPath, String networkUrl) {
  // Current limitation: Cannot easily check asset existence synchronously in a provider
  // We prioritize the asset path logic in the data layer usually,
  // but here we wired it to be easily switched when the project matures.
  return NetworkImage(networkUrl);
}

class _NavigationHeaderDelegate extends SliverPersistentHeaderDelegate {
  final HomeController controller;
  _NavigationHeaderDelegate({required this.controller});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(0, Icons.home_filled, "Feed"),
          _navItem(1, Icons.ondemand_video, "Video"),
          _navItem(2, Icons.storefront, "Marketplace"),
          _navItem(3, Icons.person_outline, "Profile"),
          _navItem(4, Icons.notifications_none, "Notifications"),
          _navItem(5, Icons.menu, "Menu"),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    return Obx(() {
      final isSelected = controller.currentTab.value == index;
      return Expanded(
        child: InkWell(
          onTap: () => controller.changeTab(index),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isSelected
                      ? AppTheme.facebookBlue
                      : Colors.transparent,
                  width: 3,
                ),
              ),
            ),
            child: Icon(
              icon,
              color: isSelected ? AppTheme.facebookBlue : Colors.grey,
              size: 28,
            ),
          ),
        ),
      );
    });
  }

  @override
  double get maxExtent => 50;
  @override
  double get minExtent => 50;
  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      true;
}

class _StoryItem extends StatelessWidget {
  final int index;
  const _StoryItem({required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(left: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[300],
        image: DecorationImage(
          image: _buildAssetProvider(
            'assets/story$index.png',
            'https://picsum.photos/seed/story$index/200/400',
          ),
          fit: BoxFit.cover,
          onError: (e, s) {},
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: AppTheme.facebookBlue,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: CircleAvatar(
                radius: 12,
                backgroundImage: _buildAssetProvider(
                  'assets/user$index.png',
                  'https://picsum.photos/seed/user$index/50/50',
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Text(
              "User ${index + 1}",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _PostItem extends StatelessWidget {
  final int index;
  const _PostItem({required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: _buildAssetProvider(
                    'assets/post_user$index.png',
                    'https://picsum.photos/seed/post_user$index/100/100',
                  ),
                  radius: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Awesome User ${index + 1}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Text(
                            "2h • ",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          Icon(Icons.public, size: 12, color: Colors.grey[600]),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              "Look at this amazing Facebook clone UI built with GetX! 🚀 #Flutter #GetX",
            ),
          ),
          _buildAssetImage(
            'assets/post_img$index.png',
            networkUrl: 'https://picsum.photos/seed/post_img$index/500/300',
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.thumb_up,
                      color: AppTheme.facebookBlue,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${10 + index * 5}",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
                Text(
                  '${5 + index} Comments • ${index} Shares',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          const Divider(height: 1, indent: 12, endIndent: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _btn(Icons.thumb_up_alt_outlined, "Like"),
              _btn(Icons.chat_bubble_outline, "Comment"),
              _btn(Icons.share_outlined, "Share"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _btn(IconData icon, String text) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.grey[600], size: 20),
      label: Text(text, style: TextStyle(color: Colors.grey[600])),
    );
  }
}
