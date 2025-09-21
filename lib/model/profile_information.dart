class ProfileInformation {
  String? profileUserName;
  String? profileImage;
  String? profileNumberOfFollowers;
  String? profileNumberOfFollowing;
  List<String> profileListOfImages = [];
  List<String> profileListOfReels = [];

  ProfileInformation({
    required this.profileUserName,
    required this.profileImage,
    required this.profileNumberOfFollowers,
    required this.profileNumberOfFollowing,
    required this.profileListOfImages,
    required this.profileListOfReels
  });
}