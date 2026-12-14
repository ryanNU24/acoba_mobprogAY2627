# Mark Ryan Acoba
### INF 247
### 2018-300209

Laboratory 0: Lorem Ipsum

Lab Activity 4A: I reused `DetailScreen` for posts and notifications. Each of the 10 notifications uses its matching newsfeed post, so tapping it shows the original caption, photo, and like count. I used `setState` to increase the count when Like is tapped. I used `Navigator.push` with `MaterialPageRoute` to pass the post directly to `DetailScreen(...)`. A named route uses a registered path such as `/detail` and can receive route arguments. `DetailScreen(...)` is an unnamed constructor with named arguments such as `userName:`. A named constructor would look like `DetailScreen.fromPost(...)`.