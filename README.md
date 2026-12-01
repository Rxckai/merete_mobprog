# Fcebook_Clone

A Facebook newsfeed clone built with Flutter.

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
- **Profile tab:** The third tab is my own profile page (`lib/screens/profile_screen.dart`) for **Mhark Denver Merete**. It has a red cover, my profile picture, a bio I can change with **Edit bio** (a dialog that saves with `setState`), a **Follow** button that updates the follower count, and my own posts using the same `NewsfeedCard` widget.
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
