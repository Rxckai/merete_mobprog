# Mhark Denver H. Merete

**Section:** INF248MWA

## Lab Activity 1: discussion

### Laboratory Discussion: How I integrated the Image into `newsfeed_card.dart` and made it dynamic

**1. I made the image path a parameter of the card.**
Before, the card had a `bool? hasImage`, and the image path `'assets/images/doomsday.jpg'` was hardcoded inside the card. That meant every post with `hasImage: true` showed the same picture. I replaced it with a nullable `String? imagePath`:

```dart
final String? imagePath; // null = no image
```

Each post now passes its own image, or leaves it out:

```dart
NewsfeedCard(userName: 'Avengers Doomsday', imagePath: 'assets/images/doomsday.jpg', ...) // with image
NewsfeedCard(userName: 'Juan Dela Cruz', postContent: '...')                             // text only
```

**2. I show the image only when there is one.**
Inside the card's `Column`, I used a collection `if`. When `imagePath` is `null`, the image widget is not built at all, so a text-only post has no empty space where the image would be:

```dart
if (widget.imagePath != null) PostImage(imagePath: widget.imagePath!),
```

This replaces the old ternary `hasImage == true ? Image(...) : const SizedBox.shrink()`. It is shorter, and it doesn't need an empty placeholder widget.

**3. I moved the image into its own widget, `PostImage`, which uses the Image class.**
`PostImage` uses `Image.asset(imagePath)` with `width: double.infinity` and `fit: BoxFit.cover`, so any picture fills the width of the card. Two `Image` callbacks make it safer:
- `errorBuilder` shows a grey "broken image" box if the file path is wrong, instead of crashing the app.
- `frameBuilder` fades the image in when it finishes loading.

Because the image is now a parameter, to add a new post with a different picture I only have to put the file in `assets/images/` (already listed in `pubspec.yaml`) and pass its path. The card itself doesn't need to change.

For this activity I enhanced the newsfeed post card so it looks closer to a real Facebook post. Instead of writing everything inside one big widget, I split the card into smaller reusable widgets.

### Enhancement 1: Widget for the image area
I created a `PostImage` widget (`lib/widgets/post_image.dart`) for the post's image. It uses the **Image class** (`Image.asset`) from the Flutter widgets library:
- `fit: BoxFit.cover` and `width: double.infinity` make the image fill the card's width.
- `frameBuilder` fades the image in once it has loaded.
- `errorBuilder` shows a placeholder icon instead of crashing if the image file is missing.
- Tapping the image opens it full screen, where it can be zoomed with `InteractiveViewer`. A `Hero` animation makes the transition smooth.

### Enhancement 2: Avatar for the user profile image
I replaced the plain `Icon(Icons.person)` with a `UserAvatar` widget (`lib/widgets/user_avatar.dart`) built on `CircleAvatar`. When a profile picture is given (`avatarPath`), it is cropped into a circle with `AssetImage`. When there is no picture, the avatar shows the user's initials on a colored circle. I also used this widget in the "Write a comment..." row.

### Enhancement 3: Widget-based Like, Comment and Share buttons
I created a reusable `PostActionButton` widget (`lib/widgets/post_action_button.dart`) to replace the three `TextButton.icon` buttons. It uses `Expanded` so the three buttons share the row equally, and `InkWell` for the tap ripple.
- `NewsfeedCard` is now a `StatefulWidget`, so tapping **Like** updates the screen with `setState()`. The like count goes up by one, and the button turns blue. Tapping again un-likes the post.
- **Comment** moves the cursor to the "Write a comment..." field. Sending a comment increases the comment count.
- **Share** increases the share count and shows a SnackBar.
- Above the buttons there is a summary row with the number of likes, comments and shares (e.g. 100K, 42 Comments, 5 Shares), like in the reference design.

### What I learned
Breaking the UI into small widgets makes the code easier to read and reuse. The same `UserAvatar` and `PostActionButton` can now be used in any other screen. I also learned the difference between a `StatelessWidget` and a `StatefulWidget`: the card needed state so the like count could change when the user taps the button.

## Lab Activity 2: discussion

### Laboratory Discussion: How I made the posts and the notifications efficiently

**Posts.** In Lab 1, every post was typed out as its own `NewsfeedCard(...)` inside a `ListView`. For 10 posts that would be a lot of repeated code. Now I keep the post data in one list (`_posts` in `newsfeed_screen.dart`). Each item holds the name, text, date, number of likes, comments and shares, and whether the post has an image or a placeholder. I show the list with `ListView.builder`, which builds one `NewsfeedCard` per item:

```dart
return ListView.builder(
  itemCount: _posts.length,
  itemBuilder: (context, index) {
    final post = _posts[index];
    return NewsfeedCard(userName: post['userName'], date: post['date'], ...);
  },
);
```

`ListView.builder` only builds the cards that are on the screen, so it stays fast even with more posts. To add a post, I only add one more item to the list.

**Notifications.** I made one reusable widget, `NotificationWidget` (`lib/widgets/notification.dart`). It shows the person's profile picture, the name in bold, "Posted: ...", an italic description, and a "more" icon, with a divider under it. `NotificationScreen` (`lib/screens/notification_screen.dart`) uses `ListView.builder` with `itemCount: 20`, so the 20 notifications come from one widget instead of 20 copies of the same code.

### How I accomplished the enhancements

- **Enhancement 1 (dynamic post):** Each post in the list gets its own values (likes, comments, shares) and its own date. I added a `hasPlaceholder` option to `NewsfeedCard`. A post with an image shows the image, a post with `hasPlaceholder: true` shows Flutter's `Placeholder()` widget, and the rest show text only:
  ```dart
  if (widget.imagePath != null)
    PostImage(imagePath: widget.imagePath!)
  else if (widget.hasPlaceholder)
    SizedBox(height: ScreenUtil().setHeight(250), child: const Placeholder()),
  ```
- **Enhancement 2 (dynamic AppBar title):** I made a list of titles, `[appName, 'Notifications', 'Profile']`. The AppBar shows `_titles[_selectedIndex]`, so the title changes when I switch tabs.
- **Enhancement 3 (more BottomNavigationBarItem):** I added a third item, **Profile**, and a third page in the `PageView`.
- **Profile tab:** The third tab is a simple profile page (`lib/screens/profile_screen.dart`) that shows my profile picture, my name **Mhark Denver Merete**, and a short bio.
- **Smoother tab switching:** The bottom bar now shows labels and outlined/filled icons. Tapping a tab next to the current one slides to it with `animateToPage`, and tapping Home → Profile jumps straight there so the Notifications page doesn't flash in between. Each tab is wrapped in a small `_KeepAlive` widget (`AutomaticKeepAliveClientMixin`), so the newsfeed keeps its scroll position when I come back to it.
- **Enhancement 4 (app name):** I renamed the app to **avengersbook**. The name is stored once as `appName` in `constants.dart` and used for the AppBar and the `MaterialApp` title.
- **Enhancement 5 (color palette):** I changed the colors in `constants.dart` to an Avengers palette: red `0xFFE62429` and `0xFFB0151A` for the title, icons and likes, black `0xFF0B0B0B` for the background, dark grey `0xFF1C1C1E` for the cards, and `0xFFF5F5F5` for the text. I also switched the app to a dark theme (`Brightness.dark`) and changed the hardcoded black text in the widgets to light colors so it stays readable on the black background.

### Challenges and how I addressed them

1. **Wrong file names.** The lab's folder structure uses `notification_screen.dart`, `notification.dart` and `constants.dart`, but my files were named `notifications_screen.dart`, `notification_widget.dart` and `constant.dart`. I renamed them with `git mv` and updated all the imports.
2. **The notification widget did not compile.** My old `notification_widget.dart` had `const new({super.key});` instead of a real constructor, and it only returned an empty `Container()`. I rewrote it as a `StatelessWidget` with `userName`, `postTitle` and `description` fields.
3. **Image, placeholder or nothing.** At first I wasn't sure how to support three cases in one card. I used a collection `if` / `else if` inside the `Column`, so nothing is built at all for a text-only post.
4. **Title did not change when swiping.** The `PageView` can also be swiped, not only tapped. Because `onPageChanged` already updates `_selectedIndex` with `setState`, the AppBar title and the selected nav icon both follow the swipe.
5. **Extra folder in my repository.** A copy of my `Downloads` folder had been committed by mistake. I removed it so the repository only has `flutter_application_1`, `images` and this `README.md`.

### Screenshots (Before and After Enhancement)

| Before | After (Newsfeed) | After (Notifications) |
|---|---|---|
| ![Before](images/lab2_before.png) | ![After newsfeed](images/lab2_after_newsfeed.png) | ![After notifications](images/lab2_after_notifications.png) |

## Lab Activity 3: discussion

### Laboratory Discussion: How I integrated the widgets into another screen

In Lab 1 and Lab 2 I split the newsfeed post into small widgets: `NewsfeedCard`, `UserAvatar`, `PostImage`, `PostActionButton` and `CustomText`. In this lab I reused them on a new screen, the **Profile** tab (`lib/screens/profile_screen.dart`), instead of writing the same UI again.

- **Wall posts (Enhancement 3).** The Posts tab uses the same `NewsfeedCard` as the newsfeed. I only pass different values: my name, my profile picture, my own text and images. Like, comment and share already work, because that logic is inside the card.
- **Profile picture.** The big picture on top of the cover photo is the same `UserAvatar` used in the posts and notifications, just with a bigger `radius`.
- **New reusable widgets.** I added `CustomButton` (from the snippet) for **Follow** and **Message**, and `CustomInfo` for each row in the About tab (icon, heading, info, description).
- **Shared values.** My name, profile picture, cover photo and follower numbers are stored once in `constants.dart` (`profileName`, `profilePicture`, `coverPhoto`, `numOfFollowers`, `numOfFollowing`). The AppBar, the Profile tab and the "Write a comment..." avatar all read from there, so I only change them in one place.

### How I accomplished the enhancements

- **Enhancement 1 (my name + asset and network images).** The AppBar title on the Profile tab and the name under the picture show **Mhark Denver Merete**. I made a new widget, `AppImage` (`lib/widgets/app_image.dart`). It checks the value:
  - starts with `http://` or `https://` → `Image.network` (with a loading spinner)
  - anything else → `Image.asset`
  - `null` or empty `''` → a fallback widget
  - fails to load (wrong path, no internet) → the same fallback

  `UserAvatar` and `PostImage` now use it, so `newsfeed_screen` and `notification_screen` accept both kinds of images. When an avatar is empty, the person's initials are shown. When a post image is empty, the post is shown as text only. Examples in the data: Thor and Bucky's posts use network images, Shang-Chi, Bob and Gambit use network avatars, and Mr. Fantastic and Ghost have an empty avatar.
- **Enhancement 2 (followers and following).** The numbers come from `numOfFollowers` (1250) and `numOfFollowing` (348) and are shortened like Facebook (1250 → 1.3K). Tapping **Follow** changes it to **Following** and adds one follower.
- **Enhancement 3 (wall posts).** Three `NewsfeedCard` posts: one with a network image, one with an asset image, and one with an empty image (text only).
- **Enhancement 4 (About tab).** `CustomInfo` rows about me: work, project, education, website, GitHub and hobbies.
- **Enhancement 5 (Photos tab).** A `GridView.count` with 3 columns. It mixes asset and network photos, and one empty value that shows the fallback tile.

### Challenges and how I addressed them

1. **The snippet's button type check did nothing.** `widget.buttonType == widget.buttonType.toLowerCase();` only compares the two values and throws the result away. I saved the lowercase value in a variable (`final type = widget.buttonType.toLowerCase();`) and used it in the `if`. I also gave the elevated button the same padding as the outlined one, because the snippet's padding was swapped (30 tall, 10 wide).
2. **`PostCard` did not exist.** The snippet uses `PostCard`, but my project already has `NewsfeedCard`, so I used that (that's also what Enhancement 3 asks for).
3. **Too much empty space under the tabs.** The snippet puts `TabBarView` inside `SizedBox(height: 2000)`, so short tabs like About had a big blank area. Swiping the `TabBarView` also fought with the `PageView` in `HomeScreen`, which is also swiped left and right. I used a `TabController` and only build the selected tab (`[_posts(), _about(), _photos()][_tabIndex]`) inside an `AnimatedSwitcher`. Now the page is exactly as tall as its content, and swiping still changes the bottom tabs.
4. **GridView inside a scroll view.** A `GridView` inside a `SingleChildScrollView` has no height limit and throws an error. I added `shrinkWrap: true` and `NeverScrollableScrollPhysics()` so the grid takes only the space it needs and the page does the scrolling.
5. **Same image twice → Hero crash.** `PostImage` used the image path as its `Hero` tag. Now the same picture (`doomsday.jpg`) is in the newsfeed and on my wall, and both pages are kept alive, so two Heroes had the same tag. I changed `PostImage` to a `StatefulWidget` that creates its own unique tag (`Object()`).
6. **Network images in a release build.** Android only adds the `INTERNET` permission to debug builds. I added it to `android/app/src/main/AndroidManifest.xml` so network images also load in the release APK.
7. **Dark theme.** The snippet uses a white background and black text, but my app is black and red. I changed the colors to `fbDarkPrimary`, `fbTextColorWhite` and `fbPrimary` so the profile matches the rest of the app.

### Screenshots (Before and After Enhancement)

| Before | After (Posts) | After (About) | After (Photos) |
|---|---|---|---|
| ![Before](images/lab3_before.png) | ![After posts](images/lab3_after_posts.png) | ![After about](images/lab3_after_about.png) | ![After photos](images/lab3_after_photos.png) |

## Lab Activity 4A: discussion

### Laboratory Discussion: How I added the Detail Screen and reused my widgets

For this activity I added a **detail screen** for one post. It opens when a post or a notification is tapped, and it shows the post's image, the profile picture, the name, the date, the post text, and the Like / Comment / Share buttons.

- **New screen.** `DetailScreen` is in `lib/screens/detail_screen.dart`. It gets the post's details through its constructor: `userName`, `postContent`, `date`, `numOfLikes`, `imageUrl` and `profileImageUrl`.
- **Code reusability.** I did not write new image or avatar code for the screen. It reuses the widgets I already have: `AppImage` for the post image (asset or network), `UserAvatar` for the profile picture, and `CustomText` for all the text. The same `DetailScreen` is opened from three places: the newsfeed, my profile wall, and the notifications.
- **Navigation.** Both the post and the notification open the screen with `Navigator.push` and a `MaterialPageRoute`, and pass their own values to it. The back arrow in the `AppBar` returns to the list.

### How I accomplished the enhancements

- **Enhancement 1 (clickable PostCard).** My post card is `NewsfeedCard`. I wrapped its content in an `InkWell`, so tapping the post opens its `DetailScreen`, the same way the notification does. The card passes its current number of likes, so if I already liked the post, the detail screen shows the updated number. The Like, Comment and Share buttons and the comment box inside the card still work on their own, because they handle their own taps first.
- **Enhancement 2 (notification icon as image).** The notification row now shows the person's profile picture with `UserAvatar`. I added a `usePersonIcon` option to `UserAvatar`: when the picture is empty (for example **Ghost**) or fails to load, a person icon is shown instead of the initials. The notification row is also clickable now and shows a date under the description.
- **Enhancement 3 (likes increase on the DetailScreen).** `DetailScreen` is a `StatefulWidget`. The number of likes is copied into a state variable in `initState()`, and the Like button calls `setState()` to add one like every time it is tapped. After the first tap, the thumbs-up icon becomes filled.

### Challenges and how I addressed them

1. **My images are assets, but the snippet only uses network images.** The snippet uses `Image.network` and `NetworkImage`, which would not show my images from `assets/images/`. I used my `AppImage` and `UserAvatar` widgets instead, so the detail screen works with asset paths, network URLs, and empty values.
2. **The snippet's `StatelessWidget` can't change the likes.** A `StatelessWidget` can't update the screen, so I made `DetailScreen` a `StatefulWidget` and kept the likes in `_numOfLikes`.
3. **The date showed the text 'userName'.** In the snippet, the date line has `text: 'userName'` in quotes, so it would print the word "userName". I changed it to show the real `date`.
4. **Dark theme.** The snippet uses a white background and `fbDarkPrimary` for the buttons. In my app `fbDarkPrimary` is black, so the buttons would be invisible. I used the black background with `fbPrimary` (red) for Like and white for Comment and Share.
5. **File names.** The lab's folder pattern has `post_card.dart` and `custom_info.dart` for the post and notification. In my project they are `newsfeed_card.dart` and `notification.dart` (my `custom_info.dart` is used for the About tab since Lab 3), so I added the changes there.

### Screenshots (Before and After Enhancement)

| Before | After (Post tapped) | After (Notifications) | After (Likes increased) |
|---|---|---|---|
| ![Before](images/lab4a_before.png) | ![After post](images/lab4a_after_detail.png) | ![After notifications](images/lab4a_after_notifications.png) | ![After likes](images/lab4a_after_likes.png) |
