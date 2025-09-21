import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nart_assignment_18_09_2025/screen/profile_screen.dart';
import 'package:nart_assignment_18_09_2025/screen/registration_screen.dart';
import '../model/friends_list.dart';
import '../model/messages.dart';
import '../model/post_items.dart';
import '../model/profile_information.dart';
import 'login_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<ProfileInformation> profileData = [
    ProfileInformation(
      profileUserName: "Hasan",
      profileImage: "assets/images/Emp1.jpg",
      profileNumberOfFollowers: "100",
      profileNumberOfFollowing: "200",
      profileListOfImages: [
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
      ],
      profileListOfReels: [
        "2025",
        "assets/images/Emp1.jpg",
        "2024",
        "assets/images/Emp1.jpg",
        "My Trips",
        "assets/images/Emp1.jpg",
        "",
        "assets/images/Emp1.jpg",
        "",
        "assets/images/Emp1.jpg",
      ],
    ),
  ];

  List<Friend_list> friendsList = [
    Friend_list(FriendName: "Ahmad", FriendAvatar: "assets/images/Emp1.jpg"),
    Friend_list(FriendName: "Ali", FriendAvatar: "assets/images/Emp1.jpg"),
    Friend_list(FriendName: "Sara", FriendAvatar: "assets/images/Emp1.jpg"),
    Friend_list(FriendName: "Dana", FriendAvatar: "assets/images/Emp1.jpg"),
    Friend_list(FriendName: "Yassin", FriendAvatar: "assets/images/Emp1.jpg"),
    Friend_list(FriendName: "Abdallah", FriendAvatar: "assets/images/Emp1.jpg"),
    Friend_list(FriendName: "Anas", FriendAvatar: "assets/images/Emp1.jpg"),
    Friend_list(FriendName: "Jessica", FriendAvatar: "assets/images/Emp1.jpg"),
    Friend_list(FriendName: "Rami", FriendAvatar: "assets/images/Emp1.jpg"),
    Friend_list(FriendName: "Dania", FriendAvatar: "assets/images/Emp1.jpg"),
  ];
  List<Messages> messagesListData = [
    Messages(
      senderName: "Anas",
      senderImage: "assets/images/Emp1.jpg",
      senderLastActive: "1h ago",
    ),
    Messages(
      senderName: "Ahmad",
      senderImage: "assets/images/Emp1.jpg",
      senderLastActive: "2h ago",
    ),
    Messages(
      senderName: "Dana",
      senderImage: "assets/images/Emp1.jpg",
      senderLastActive: "2h ago",
    ),
    Messages(
      senderName: "Zaid",
      senderImage: "assets/images/Emp1.jpg",
      senderLastActive: "3h ago",
    ),
    Messages(
      senderName: "Rami",
      senderImage: "assets/images/Emp1.jpg",
      senderLastActive: "10m ago",
    ),
    Messages(
      senderName: "Ruba",
      senderImage: "assets/images/Emp1.jpg",
      senderLastActive: "10h ago",
    ),
    Messages(
      senderName: "Sami",
      senderImage: "assets/images/Emp1.jpg",
      senderLastActive: "10h ago",
    ),
    Messages(
      senderName: "Khalid",
      senderImage: "assets/images/Emp1.jpg",
      senderLastActive: "10h ago",
    ),
    Messages(
      senderName: "Sara",
      senderImage: "assets/images/Emp1.jpg",
      senderLastActive: "10h ago",
    ),
  ];

  List<Post_Items> Post = [
    Post_Items(
      PostOwnerImage: "assets/images/Emp1.jpg",
      PostOwnerName: "Ahmad",
      PostOwnerLocation: "Jordan, Amman",
      PostImage: "assets/images/Emp1.jpg",
      PostLikedBy: [],
      PostText: "This is my first post",
      PostTime: "2 days ago",
    ),
    Post_Items(
      PostOwnerImage: "assets/images/Emp1.jpg",
      PostOwnerName: "Ahmad",
      PostOwnerLocation: "Jordan, Amman",
      PostImage: "assets/images/Emp1.jpg",
      PostLikedBy: [],
      PostText: "This is my Second post",
      PostTime: "2 days ago",
    ),
    Post_Items(
      PostOwnerImage: "assets/images/Emp1.jpg",
      PostOwnerName: "Ahmad",
      PostOwnerLocation: "Jordan, Amman",
      PostImage: "assets/images/Emp1.jpg",
      PostLikedBy: [],
      PostText: "This is my Third post",
      PostTime: "2 days ago",
    ),
  ];

  final int _selectedIndex = 0;

  void _navigate(BuildContext context, int index) {
    switch (index) {
      case 0:
        /*
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => MainScreen()),
        );
         */
        break;
      case 1:
        /*
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ),
        );
         */
        break;
      case 2:
        /*
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ),
        );
        */
        break;
      case 3:
        /*
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ),
        );
         */
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProfileScreen()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    double mediaQueryWidth = MediaQuery.of(context).size.width;
    double mediaQueryHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          onPressed: null,
          icon: Image.asset(
            "assets/images/CameraIcon.png",
            alignment: AlignmentGeometry.center,
          ),
        ),
        title: SizedBox(
          width: 100,
          child: Image.asset("assets/images/InstagramLogoSmall.png"),
        ),
        actions: [
          IconButton(
            onPressed: null,
            icon: Image.asset("assets/images/IGTV.png"),
          ),
          IconButton(
            onPressed: null,
            icon: Image.asset("assets/images/Messanger.png"),
            alignment: AlignmentGeometry.center,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => _navigate(context, index),
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Tab1.png"),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Tab2Holo.png"),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Tab3Holo.png"),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Tab4Holo.png"),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              backgroundImage: AssetImage(
                profileData[0].profileImage.toString(),
              ),
            ),
            label: '',
          ),
        ],
      ),
      endDrawer: Drawer(
        width: mediaQueryWidth,
        child: Column(
          children: [
            SizedBox(
              height: mediaQueryHeight * 0.15,
              child: DrawerHeader(
                child: Center(
                  child: Text(
                    style: TextStyle(fontWeight: FontWeight.w500),
                    profileData[0].profileUserName.toString(),
                  ),
                ),
              ),
            ),
            Container(
              width: mediaQueryWidth * 0.8,
              height: mediaQueryHeight * 0.06,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Ask Meta AI or search",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: mediaQueryHeight * 0.13,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: messagesListData.length,
                separatorBuilder: (BuildContext context, int index) =>
                    Divider(),
                itemBuilder: (BuildContext context, int index) {
                  return Column(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          messagesListData[index].senderImage,
                          width: 80,
                          height: 80,
                        ),
                      ),
                      Text(messagesListData[index].senderName),
                    ],
                  );
                },
              ),
            ),
            SizedBox(
              height: mediaQueryHeight * 0.05,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Row(
                  spacing: mediaQueryWidth * 0.56,
                  children: [
                    Text(
                      "Messages",
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      "Requests",
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: mediaQueryHeight * 0.61,
              child: ListView.separated(
                itemCount: messagesListData.length,
                separatorBuilder: (BuildContext context, int index) =>
                    Divider(),
                itemBuilder: (BuildContext context, int index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage("assets/images/Emp1.jpg"),
                    ),
                    title: Text(messagesListData[index].senderName),
                    subtitle: Text(messagesListData[index].senderLastActive),
                    trailing: Image.asset("assets/images/CameraIcon.png"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: mediaQueryWidth,
                    height: mediaQueryHeight * 0.13,
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return SizedBox(width: 25);
                      },
                      physics: AlwaysScrollableScrollPhysics(),
                      itemCount: friendsList.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            ClipOval(
                              child: Image.asset(
                                friendsList[index].FriendAvatar ?? "",
                                width: 80,
                                height: 80,
                              ),
                            ),
                            Text(friendsList[index].FriendName ?? "-"),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: mediaQueryWidth,
                height: mediaQueryHeight * 0.66,
                child: Card(
                  child: ListView.separated(
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 25);
                    },
                    itemCount: Post.length,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10),
                          Row(
                            children: [
                              SizedBox(
                                child: CircleAvatar(
                                  backgroundImage: AssetImage(
                                    Post[index].PostOwnerImage ?? "",
                                  ),
                                ),
                              ),
                              SizedBox(
                                child: Text(Post[index].PostOwnerName ?? ""),
                              ),
                              SizedBox(width: mediaQueryWidth * 0.7),
                              SizedBox(
                                child: Image.asset(
                                  "assets/images/MoreIcon.png",
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          SizedBox(
                            child: Image.asset(Post[index].PostImage ?? ""),
                          ),
                          SizedBox(height: 15),
                          SizedBox(
                            child: Column(
                              spacing: 5,
                              children: [
                                Row(
                                  spacing: 10,
                                  children: [
                                    SizedBox(width: mediaQueryWidth * 0.01),
                                    Image.asset("assets/images/Like.png"),
                                    Image.asset("assets/images/Comment.png"),
                                    Image.asset("assets/images/Messanger.png"),
                                    SizedBox(width: mediaQueryWidth * 0.55),
                                    Image.asset("assets/images/Save.png"),
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(width: 10),
                                    Text(
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                      Post[index].PostOwnerName.toString(),
                                    ),
                                    Text(" "),
                                    Text(Post[index].PostText.toString()),
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(width: 10),
                                    Text(Post[index].PostTime.toString()),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
