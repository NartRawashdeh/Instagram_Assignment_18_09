import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:nart_assignment_18_09_2025/screen/main_screen.dart';

import '../model/profile_information.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
        "assets/images/Emp1.jpg",
      ],
      profileListOfReels: [
        "My Trips***assets/images/Emp1.jpg",
        "2025***assets/images/Emp1.jpg",
        "2024***assets/images/Emp1.jpg",
        "2023***assets/images/Emp1.jpg",
        "2022***assets/images/Emp1.jpg",
        "2021***assets/images/Emp1.jpg",
      ],
    ),
  ];

  List<String> reelsSplit = [];

  final int _selectedIndex = 0;

  void _navigate(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => MainScreen()),
        );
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
        /*
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProfileScreen()),
        );
        */
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    double mediaQueryWidth = MediaQuery.of(context).size.width;
    double mediaQueryHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("${profileData[0].profileUserName}"),
        actions: [
          IconButton(
            onPressed: null,
            icon: Image.asset("assets/images/Menu.png"),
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
            icon: Image.asset("assets/images/Tab1Holo.png"),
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(
                  width: mediaQueryWidth * 0.25,
                  height: mediaQueryHeight * 0.1,
                  child: CircleAvatar(
                    backgroundImage: AssetImage(
                      profileData[0].profileImage.toString(),
                    ),
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              height: mediaQueryHeight * 0.05,
                              width: mediaQueryWidth * 0.3,
                            ),

                            SizedBox(
                              width: mediaQueryWidth * 0.1,
                              height: mediaQueryHeight * 0.1,
                              child: Text(
                                style: TextStyle(fontWeight: FontWeight.w500),
                                "${profileData[0].profileListOfImages.length}\nPosts",
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            SizedBox(height: mediaQueryHeight * 0.05),
                            SizedBox(
                              width: mediaQueryWidth * 0.17,
                              height: mediaQueryHeight * 0.1,
                              child: Text(
                                style: TextStyle(fontWeight: FontWeight.w500),
                                "${profileData[0].profileNumberOfFollowers}\nFollowers",
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: mediaQueryWidth * 0.05),
                        Column(
                          children: [
                            SizedBox(height: mediaQueryHeight * 0.05),
                            SizedBox(
                              width: mediaQueryWidth * 0.17,
                              height: mediaQueryHeight * 0.1,
                              child: Text(
                                style: TextStyle(fontWeight: FontWeight.w500),
                                "${profileData[0].profileNumberOfFollowing}\nFollowing",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
                  child: Text(
                    style: TextStyle(fontWeight: FontWeight.w500),
                    profileData[0].profileUserName.toString(),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
                  child: Text("Software engineer @Microsoft"),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
                  child: Text("Everything is designed."),
                ),
              ],
            ),
            SizedBox(height: mediaQueryHeight * 0.01),
            Row(
              children: [
                Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(5),
                  margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
                  width: mediaQueryWidth * 0.92,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: InkWell(child: Text("Edit Profile")),
                ),
                SizedBox(height: mediaQueryHeight * 0.05),
              ],
            ),
            Row(
              children: [
                SizedBox(
                  height: mediaQueryHeight * 0.14,
                  width: mediaQueryWidth,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: profileData[0].profileListOfReels.length - 1,
                    separatorBuilder: (BuildContext context, int index) =>
                        Divider(),
                    itemBuilder: (BuildContext context, int index) {
                      reelsSplit = profileData[0].profileListOfReels[index + 1]
                          .split("***");
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(5),
                            child: ClipOval(
                              child: Image.asset(
                                //profileData[0].profileListOfReels[index].substring(profileData[0].profileListOfReels[index].indexOf("***")),
                                //"${profileData[0].profileListOfReels[index].split("***")}",
                                reelsSplit[1].toString(),
                                width: 80,
                                height: 80,
                              ),
                            ),
                          ),
                          //Text(profileData[0].profileListOfReels[index].substring(0,profileData[0].profileListOfReels[index].indexOf("***"))),
                          //Text("${profileData[0].profileListOfReels[index].split("***")}"),
                          Text(reelsSplit[0].toString()),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(
              height: mediaQueryHeight * 0.075,
              width: mediaQueryWidth,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  SizedBox(
                    width: mediaQueryWidth * 0.5,
                    child: Center(child: Icon(Icons.grid_on_sharp)),
                  ),
                  SizedBox(
                    width: mediaQueryWidth * 0.5,
                    child: Center(child: Icon(Icons.person)),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                SizedBox(
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: profileData[0].profileListOfImages.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      return Image.asset(
                        profileData[0].profileListOfImages[index],
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
