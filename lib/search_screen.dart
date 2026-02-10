import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  bool isLiked = false;
  
  // Izohlar ro'yxati
  List<Map<String, String>> comments = [
    {"user": "user1", "comment": "Ajoyib rasm! 🔥"},
    {"user": "user2", "comment": "Zo'r bo'libdi 👍"},
    {"user": "user3", "comment": "Menga yoqdi ❤️"},
  ];

  void _openBottomSheet(BuildContext context) {
    final TextEditingController commentController = TextEditingController();
    
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
      ),
      backgroundColor: Colors.white,
      isScrollControlled: true,
      builder: (BuildContext ctx) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
              ),
              child: Container(
                height: MediaQuery.of(ctx).size.height * 0.7,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Tutqich chiziq
                    Container(
                      width: 50,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      "Izohlar",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const Divider(),

                    // Izohlar ro'yxati
                    Expanded(
                      child: ListView.builder(
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            leading: CircleAvatar(
                              radius: 20,
                              backgroundImage: NetworkImage(
                                "https://i.ytimg.com/vi/jhZ36wV8euA/sddefault.jpg",
                              ),
                            ),
                            title: Text(
                              comments[index]["user"]!,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(comments[index]["comment"]!),
                          );
                        },
                      ),
                    ),

                    const Divider(),

                    // Izoh yozish qismi
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundImage: NetworkImage(
                            "https://i.ytimg.com/vi/jhZ36wV8euA/sddefault.jpg",
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: commentController,
                            decoration: InputDecoration(
                              hintText: "Izoh yozing...",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        IconButton(
                          onPressed: () {
                            if (commentController.text.trim().isNotEmpty) {
                              setModalState(() {
                                comments.add({
                                  "user": "Siz",
                                  "comment": commentController.text.trim(),
                                });
                              });
                              setState(() {}); // Asosiy ekranni ham yangilash
                              commentController.clear();
                            }
                          },
                          icon: const Icon(Icons.send, color: Colors.blue),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // Stories qismi
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    7,
                    (index) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          gradient: const SweepGradient(
                            colors: [
                              Colors.blue,
                              Colors.yellow,
                              Colors.red,
                              Colors.green,
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: CircleAvatar(
                            radius: 40,
                            backgroundImage: NetworkImage(
                              "https://i.ytimg.com/vi/jhZ36wV8euA/sddefault.jpg",
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Post qismi
              Expanded(
                child: ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                leading: CircleAvatar(
                                  radius: 30,
                                  backgroundImage: NetworkImage(
                                    "https://i.ytimg.com/vi/jhZ36wV8euA/sddefault.jpg",
                                  ),
                                ),
                                title: const Text("Asilbek_xusanov2106"),
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              height: 300,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(
                                    "https://i.ytimg.com/vi/jhZ36wV8euA/sddefault.jpg",
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isLiked = !isLiked;
                                    });
                                  },
                                  iconSize: 28,
                                  color: isLiked ? Colors.red : Colors.black,
                                  icon: Icon(
                                    isLiked ? Icons.favorite : Icons.favorite_border,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    _openBottomSheet(context);
                                  },
                                  iconSize: 28,
                                  icon: const Icon(Icons.comment_outlined),
                                ),
                                IconButton(
                                  onPressed: () {},
                                  iconSize: 28,
                                  icon: const Icon(Icons.send_outlined),
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () {},
                                  iconSize: 28,
                                  icon: const Icon(Icons.bookmark_border),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${comments.length} ta izoh",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  const Text(
                                    "Asilbek_xusanov2106",
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  const Text("Bu juda zo'r rasm! 📸"),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class New extends StatefulWidget {
  const New({super.key});

  @override
  State<New> createState() => _NewState();
}

class _NewState extends State<New> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      home: Scaffold(
        
        appBar: AppBar(
          backgroundColor: Colors.grey[800],
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: double.infinity,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey[600]
              ),
              child: Center(
                child: Row(
                  children: [
                    SizedBox(width: 7,),
                    Icon(Icons.search,color: Colors.grey[350],),
                    SizedBox(width: 10,),
                    Text("search",style: TextStyle(color: Colors.grey[350]),)
                  ],
                ),
              ),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/2/2c/Rotating_earth_%28large%29.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://i.pinimg.com/originals/6d/d5/42/6dd5429a12db23dd8cf5fe3d89382d58.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://novawebbusiness.com/wp-content/uploads/2022/12/Wow-gif.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/a/aa/SmallFullColourGIF.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://i.pinimg.com/originals/57/61/5b/57615b8c0092a66c1d4058b1692955cc.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://colinbendell.cloudinary.com/image/upload/c_crop,f_auto,g_auto,h_350,w_400/v1512090971/Wizard-Clap-by-Markus-Magnusson.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://i.pinimg.com/originals/5f/6e/5f/5f6e5f70945d4c615e55c4ee5ab921ac.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhvP6l78DIFL-CGhfmcrBgHQi6FVXdTby1bjI9LQ4ARjTB3zEwLe0tRs9Rmg2LN6dpxS0WP5vGZDVGok9YJ33T5sohRKVcrzsLqDQK6Y0JJ7stDAZhpdjBGUymyE51QipY25_WK8wFoMlg/s1600/original.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://cdn.svgator.com/images/2022/11/Chart-run-cycle.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://www.thisiscolossal.com/wp-content/uploads/2018/08/Isopoly_05.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://cdn.pixabay.com/animation/2023/01/19/17/23/17-23-21-162_512.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://shortpixel.com/blog/wp-content/uploads/2023/12/cfec502ad05e363536b08c13088e77e3_compressed.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/0/02/SwiralTestav.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://fcit.usf.edu/matrix/wp-content/uploads/2017/01/DanceBot-3-Med.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://cdn.pixabay.com/animation/2023/01/22/07/18/07-18-28-799_512.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/2/2c/Rotating_earth_%28large%29.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/2/2c/Rotating_earth_%28large%29.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/2/2c/Rotating_earth_%28large%29.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/2/2c/Rotating_earth_%28large%29.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/2/2c/Rotating_earth_%28large%29.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/2/2c/Rotating_earth_%28large%29.gif"),fit: BoxFit.cover)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.video_library_outlined,color: Colors.white,),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Follow extends StatefulWidget {
  const Follow({super.key});

  @override
  State<Follow> createState() => _FollowState();
}

class _FollowState extends State<Follow> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Container(width: 100, height: 100, color: Colors.black),
        ),
      ),
    );
  }
}
class vvuvu extends StatefulWidget {
  const vvuvu({super.key});

  @override
  State<vvuvu> createState() => _vvuvuState();
}

class _vvuvuState extends State<vvuvu> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(),
      ),
    );
  }
}