import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nart_assignment_18_09_2025/model/friends_list.dart';

class Post_Items {
  String? PostOwnerImage;
  String? PostOwnerName;
  String? PostOwnerLocation;
  String? PostImage;
  List<String>? PostBottomIcons = [
    "assets/Heart_Icon.png",
    "assets/Comment.png",
    "assets/Messanger.png",
    "assets/Save.png",
  ];
  List<String>? PostLikedBy;
  String? PostText;
  String? PostTime;

  Post_Items({
    required this.PostOwnerImage,
    required this.PostOwnerName,
    required this.PostOwnerLocation,
    required this.PostImage,
    required this.PostLikedBy,
    required this.PostText,
    required this.PostTime,
  });
}
