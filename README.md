# Products App

This Flutter app implements two tasks:
- Task 1: Product listing and details using DummyJSON (https://dummyjson.com/products) with pagination (limit & skip) and infinite scroll simulation.
- Task 2: Product listing using FakeStore (https://fakestoreapi.com/products).

How to run:
1. Ensure Flutter SDK is installed.
2. Unzip and open this folder in VS Code or Android Studio.
3. Run `flutter pub get`
4. Run the app with `flutter run`

Notes:
- DummyJSON screen fetches paginated results (limit & skip) and loads more when scrolled to bottom.
- FakeStore screen fetches all products then displays them.
- Product details show carousel, details, and dummy reviews/warranty/shipping/return info.
- Uses google_fonts (Poppins) and carousel_slider.
