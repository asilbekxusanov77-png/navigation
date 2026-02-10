import 'package:flutter/material.dart';

class Reels extends StatelessWidget {
  const Reels({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> reelsImages = [
      "https://i.pinimg.com/736x/05/84/21/05842137140f3fd41e2c1d858f36f9d9.jpg",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS4CWCgZRElpIrUkn57jd9ET26yS-eOYvkdsA&s",
      "https://cdn.pixabay.com/photo/2016/02/18/23/26/table-tennis-1208378_640.jpg",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxiK7K_qS9LTbUCDMXP5jRsvrSi8LNV5w6Eg&s",
      "https://i.pinimg.com/736x/fa/30/ee/fa30eeb9e2caa976c876c6734dc7ec6b.jpg",
      "https://i.pinimg.com/736x/3d/91/89/3d918971e813c1ae1a46549047304466.jpg",
      "https://www.shutterstock.com/image-photo/table-tennis-player-cover-ping-260nw-2370117373.jpg",
      "https://i.pinimg.com/474x/42/79/34/4279345326072d5b651315821199145d.jpg",
      "https://i.pinimg.com/736x/21/ca/5e/21ca5e74e408e1be6f9a69e678ff30bc.jpg",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR629lfwT4z6xXts6p0NiZRzd_2EBUIdDbEvA&s",
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: reelsImages.length,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              // Background image
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(reelsImages[index]),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Top bar
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Reels",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                      Icon(
                        Icons.camera_alt_outlined,
                        color: Colors.white,
                        size: 28,
                      ),
                    ],
                  ),
                ),
              ),
              // Bottom section with user info and action buttons
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Left side - user info and caption
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  backgroundImage: NetworkImage(reelsImages[index]),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  "user_${index + 1}",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.white),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    "Follow",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Amazing reel #${index + 1} 🔥",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                            ),
                            SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.music_note, color: Colors.white, size: 14),
                                SizedBox(width: 4),
                                Text(
                                  "Original audio",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Right side - action buttons
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildActionButton(Icons.favorite_border, ),
                          SizedBox(height: 24),
                          _buildActionButton(Icons.mode_comment_outlined,),
                          SizedBox(height: 24),
                          _buildActionButton(Icons.send_outlined,),
                          SizedBox(height: 24),
                          Icon(Icons.more_vert, color: Colors.white, size: 28),
                          SizedBox(height: 16),
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.white, width: 2),
                              image: DecorationImage(
                                image: NetworkImage(reelsImages[index]),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildActionButton(IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        SizedBox(height: 4),
      ],
    );
  }
}