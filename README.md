### Denmark Jay D. Belleza

### 2024-1005391

### INF241

Laboratory 0: In this activity, I learned how to install and configure Flutter and create my first mobile application using Visual Studio Code. Initially, I encountered some difficulties when setting up the project, selecting the correct configurations, and launching the emulator. I learned that Flutter requires the proper SDK installation and system dependencies to function correctly. To resolve these problems, I used the built-in tools in VS Code and terminal commands such as flutter doctor to identify configuration issues and flutter pub get to install the required packages. After successfully completing the setup, I modified the default application to display my name, Hallee, on the screen and ran it successfully. Overall, this activity helped me understand the basics of Flutter development and taught me the importance of properly configuring the development environment before starting to code.

Lab Activity 1: Discussion In newsfeed_card.dart, image rendering is handled dynamically using the hasImage boolean property alongside optional postImagePath and avatarImagePath parameters. When hasImage is true, the widget checks if a postImagePath is provided to display an asset image (Image.asset), or falls back to a Placeholder widget when no image path is supplied. When hasImage is false, the image area is omitted so text-only posts keep a compact layout. For user avatars, CircleAvatar loads an AssetImage if avatarImagePath is given and defaults to an icon otherwise. I also had a problem about gradle version and thats the part that got me stressed out XD

## Lab Activity 2A: List Widgets

In this activity, the Flutter social media application Hexfire was enhanced to support dynamic list rendering and multi-tab navigation for a 10-post news feed and for a 20-item notifications screen. Each feed post was configured with dynamic like counts, timestamps, conditional image rendering, and distinct local image assets (`lebron.png`, `flight.jpg`, `diff.jpg`, `Tennis.jpg`, `locked.jpg`, and `Deu.jpg`). Additionally, the user interface was customized with an emerald teal color palette in `constants.dart`, custom Hexfire app branding, a dynamic `AppBar` title that updates per active screen, and a third `Profile` tab in the `BottomNavigationBar` synchronized with `PageView`. I enjoyed making enhancements to this activity. I’ve also noticed that I’m becoming more comfortable with configuring the app, compared to previous activities.

## Lab Activity 3: discussion

In Lab Activity 3A, I built `ProfileScreen` and integrated reusable widgets (`CustomButton`, `PostCard`, and `CustomInformation`) across the app while renaming `newsfeed_card` to `post_card` and `notification` to `custom_info`. Reusing widgets across screens meant passing clear parameters like labels, button styles, follower/following counts, and image paths so each widget could fit into `NewsFeedScreen`, `NotificationScreen`, and the `Posts`, `About`, and `Photos` (`GridView.count`) tabs on my profile. Some challenges I ran into were mismatched parentheses/brackets while editing code, handling asset images, network links, and empty strings without breaking the UI, and sizing the `TabBarView` inside a scrollable profile layout. I fixed those by checking brackets carefully, adding fallback handling and `errorBuilder` checks for empty or broken images, and testing everything on the emulator. Honestly, it took a bit of trial and error to get all the pieces lined up, but seeing the profile tabs and reusable widgets work together felt really rewarding XD.

## Lab Activity 4: Discussion

### Named Routes vs. Navigation using `MaterialPageRoute`
- **`MaterialPageRoute` (`Navigator.push`)**: Builds the destination screen widget directly inline when navigating. It is straightforward and convenient for passing typed constructor arguments immediately (such as `userName`, `postContent`, and `numOfLikes` to `DetailScreen`), though repeating `MaterialPageRoute` across many screens can make route management harder to centralize in larger apps.
- **Named Routes (`Navigator.pushNamed` / `routes` in `MaterialApp`)**: Maps string route names (like `'/detail'`) to screen builders centrally inside `MaterialApp`. This keeps navigation targets organized in one place and decouples callers from directly importing every destination widget, though passing dynamic or complex arguments often requires `RouteSettings` (`ModalRoute.of(context)?.settings.arguments`) or `onGenerateRoute`.

### Named Constructors vs. Default Constructors and Passing Values
- Default Constructor: The main constructor of a class (for example, `DetailScreen({super.key, required this.userName, ...})`). In Dart, a class has a default constructor by default unless defined otherwise, and it can use positional or named parameters (`{...}`) to receive values when instantiated.
- Named Constructor: An additional constructor with a custom identifier after the class name (for example, `ClassName.customName(...)`). It lets you create instances with preset defaults, clearer intent, or custom initialization logic while still assigning values to the class's `final` fields.
- How Values Are Passed: When a parent widget creates a child screen or widget—such as `PostCard` or `CustomInformation` opening `DetailScreen`—it passes values through the constructor parameters. Those parameters populate `final` fields on the widget (or get copied into `State` in `initState()` when values need to mutate, like `_currentLikes` in `DetailScreen`).
