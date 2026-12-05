import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/app_image.dart';
import 'package:flutter_application_1/widgets/custom_button.dart';
import 'package:flutter_application_1/widgets/custom_info.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';
import 'package:flutter_application_1/widgets/newsfeed_card.dart';
import 'package:flutter_application_1/widgets/user_avatar.dart';

/// Lab 3: Facebook-style profile page.
/// Cover photo, profile picture, name, followers/following,
/// Follow + Message buttons, and Posts / About / Photos tabs.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _tabIndex = 0;

  // Enhancement 2: my own numbers of followers and following.
  int _followers = numOfFollowers;
  bool _isFollowing = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.index != _tabIndex) {
        setState(() => _tabIndex = _tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
      _followers += _isFollowing ? 1 : -1;
    });
  }

  // 1250 -> 1.3K
  String _formatCount(int n) {
    if (n >= 1000000) {
      return '${(n / 1000000).toStringAsFixed(n % 1000000 == 0 ? 0 : 1)}M';
    }
    if (n >= 1000) {
      return '${(n / 1000).toStringAsFixed(n % 1000 == 0 ? 0 : 1)}K';
    }
    return n.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: fbDarkPrimary,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            SizedBox(height: ScreenUtil().setHeight(55)),
            _profileDetails(),
            SizedBox(height: ScreenUtil().setHeight(10)),
            TabBar(
              controller: _tabController,
              indicatorColor: fbPrimary,
              dividerColor: Colors.white12,
              tabs: [
                _tab('Posts'),
                _tab('About'),
                _tab('Photos'),
              ],
            ),
            // Only the selected tab is built, so the page is exactly as tall
            // as its content. (The snippet used a SizedBox(height: 2000)
            // around a TabBarView, which left a big empty space.)
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: KeyedSubtree(
                key: ValueKey(_tabIndex),
                child: [_posts(), _about(), _photos()][_tabIndex],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(String label) {
    return Tab(
      child: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(15),
        color: fbTextColorWhite,
      ),
    );
  }

  // ---------- Cover photo + profile picture ----------
  Widget _header() {
    final avatarRadius = ScreenUtil().setWidth(50);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        AppImage(
          source: coverPhoto,
          width: double.infinity,
          height: 200,
          fallback: Container(height: 200, color: fbLightPrimary),
        ),
        Positioned(
          bottom: -50,
          left: ScreenUtil().setWidth(20),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Dark ring around the picture, like Facebook.
              CircleAvatar(
                radius: avatarRadius + 4,
                backgroundColor: fbDarkPrimary,
                child: UserAvatar(
                  name: profileName,
                  imagePath: profilePicture,
                  radius: avatarRadius,
                  backgroundColor: fbPrimary,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.grey[300],
                  child: const Icon(
                    Icons.camera_alt,
                    size: 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------- Name, followers, buttons ----------
  Widget _profileDetails() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Enhancement 1: my name
          CustomText(
            text: profileName,
            fontSize: ScreenUtil().setSp(20),
            color: fbTextColorWhite,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: ScreenUtil().setHeight(10)),
          // Enhancement 2: my followers and following
          Row(
            children: [
              _count(_formatCount(_followers), 'Followers'),
              SizedBox(width: ScreenUtil().setWidth(5)),
              Icon(Icons.circle, size: ScreenUtil().setSp(5), color: Colors.grey),
              SizedBox(width: ScreenUtil().setWidth(5)),
              _count(_formatCount(numOfFollowing), 'Following'),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(10)),
          Row(
            children: [
              CustomButton(
                buttonName: _isFollowing ? 'Following' : 'Follow',
                buttonType: 'elevated',
                icon: _isFollowing ? Icons.check : Icons.person_add_alt_1,
                backgroundColor: _isFollowing ? fbLightPrimary : fbPrimary,
                fontColor: Colors.white,
                onPressed: _toggleFollow,
              ),
              SizedBox(width: ScreenUtil().setWidth(10)),
              CustomButton(
                buttonName: 'Message',
                buttonType: 'outlined',
                icon: Icons.chat_bubble_outline,
                fontColor: fbTextColorWhite,
                outlineColor: Colors.white54,
                onPressed: () {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      const SnackBar(
                        content: Text('Messages coming soon'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _count(String number, String label) {
    return Row(
      children: [
        CustomText(
          text: number,
          fontSize: ScreenUtil().setSp(15),
          color: fbTextColorWhite,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(width: ScreenUtil().setWidth(5)),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(15),
          color: Colors.grey,
        ),
      ],
    );
  }

  // ---------- Enhancement 3: wall posts (reusing NewsfeedCard) ----------
  Widget _posts() {
    return Column(
      children: const [
        NewsfeedCard(
          userName: profileName,
          avatarPath: profilePicture,
          postContent: 'Finished Lab Activity 3: a profile page in Flutter!',
          hashtag: '#Flutter',
          date: 'Today at 10:30 PM',
          imagePath: 'https://picsum.photos/seed/mhark_code/800/500', // network
          numOfLikes: 120,
          numOfComments: 14,
          numOfShares: 3,
        ),
        NewsfeedCard(
          userName: profileName,
          avatarPath: profilePicture,
          postContent: 'Avengers: Doomsday hype is real.',
          hashtag: '#AvengersAssemble',
          date: 'Yesterday at 8:15 PM',
          imagePath: 'assets/images/doomsday.jpg', // asset
          numOfLikes: 340,
          numOfComments: 52,
          numOfShares: 9,
        ),
        NewsfeedCard(
          userName: profileName,
          avatarPath: profilePicture,
          postContent: 'Back to coding the payroll system tonight.',
          date: '2 days ago at 9:00 PM',
          imagePath: '', // empty -> text-only post
          numOfLikes: 58,
          numOfComments: 6,
        ),
      ],
    );
  }

  // ---------- Enhancement 4: About tab ----------
  Widget _about() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(8)),
      child: const Column(
        children: [
          CustomInfo(
            icon: Icons.work_outline,
            name: 'Work',
            post: 'Developer',
            description:
                'Flutter mobile apps and web front-end. Back-end programmer '
                'on team projects.',
          ),
          CustomInfo(
            icon: Icons.business_center_outlined,
            name: 'Project',
            post: 'WPC Construction Supply Payroll System',
            description: 'Java Swing + PostgreSQL',
          ),
          CustomInfo(
            icon: Icons.school_outlined,
            name: 'Education',
            post: 'College student',
            description: 'Section INF248MWA',
          ),
          CustomInfo(
            icon: Icons.language,
            name: 'Website',
            post: 'mhark.dev',
            description: 'My portfolio',
          ),
          CustomInfo(
            icon: Icons.code,
            name: 'GitHub',
            post: 'rxckai',
          ),
          CustomInfo(
            icon: Icons.favorite_border,
            name: 'Hobbies',
            post: 'Coding and content creation',
            description: 'Making videos and animated shorts',
          ),
        ],
      ),
    );
  }

  // ---------- Enhancement 5: Photos tab with GridView ----------
  static const List<String> _photoList = [
    'assets/images/doomsday.jpg', // asset
    'https://picsum.photos/seed/mhark1/300/300', // network
    'assets/images/post_cast.jpg',
    'https://picsum.photos/seed/mhark2/300/300',
    'assets/images/post_profx.jpg',
    'https://picsum.photos/seed/mhark3/300/300',
    'https://picsum.photos/seed/mhark4/300/300',
    'https://picsum.photos/seed/mhark5/300/300',
    '', // empty -> fallback tile
  ];

  Widget _photos() {
    return GridView.count(
      primary: false,
      // The grid is inside a SingleChildScrollView, so it takes only the
      // height it needs and lets the page do the scrolling.
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
      crossAxisSpacing: 6,
      mainAxisSpacing: 6,
      crossAxisCount: 3,
      children: <Widget>[
        for (final photo in _photoList)
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AppImage(source: photo),
          ),
      ],
    );
  }
}
