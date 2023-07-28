# Genofax-Flutter Project Installation Guide

This guide provides step-by-step instructions on how to install and set up a Flutter project on your development machine.

## Prerequisites

Before proceeding with the installation, make sure you have the following prerequisites installed on your system:

- Flutter SDK: [Install Flutter](https://flutter.dev/docs/get-started/install)
- Dart SDK: [Install Dart](https://dart.dev/get-dart)
- Flutter IDE (Android Studio or Visual Studio Code): Choose one as your preferred Flutter development environment.
- Android device or emulator to run the application (for Android projects).
- iOS device or simulator to run the application (for iOS projects).

## Installation Steps

Follow these steps to install and set up your Flutter project:

1. **Clone or Download the Project:**

   Clone the project repository from GitHub using Git or download it as a ZIP file and extract it to a location of your choice.

   ```
   git clone https://github.com/teleaus/genofax_flutter.git
   ```

2. **Install Flutter SDK:**

   If you haven't already installed the Flutter SDK, follow the official Flutter installation guide for your operating system: [Install Flutter](https://flutter.dev/docs/get-started/install)

3. **Set Up Flutter IDE:**

   Choose your preferred Flutter IDE and set it up to work with Flutter projects:

   - **Android Studio**:
     - Install Android Studio: [Download Android Studio](https://developer.android.com/studio)
     - Install Flutter and Dart plugins in Android Studio: Search for "Flutter" and "Dart" in the plugins marketplace and install the official plugins.
     - Configure Flutter SDK path in Android Studio preferences/settings.

   - **Visual Studio Code**:
     - Install Visual Studio Code: [Download Visual Studio Code](https://code.visualstudio.com/download)
     - Install Flutter and Dart extensions in Visual Studio Code: Search for "Flutter" and "Dart" in the extensions marketplace and install the official plugins.

4. **Open the Project in Flutter IDE:**

   Launch the Flutter IDE (Android Studio or Visual Studio Code) and open the project directory you cloned or downloaded earlier.

5. **Install Required Dependencies:**

   In the terminal, navigate to the project directory and run the following command to fetch and install the project dependencies:

   ```
   flutter pub get
   ```

6. **Run the Application:**

   Connect your Android or iOS device to your computer or start an emulator/simulator.

   - For Android:
     ```
     flutter run
     ```

   - For iOS:
     ```
     flutter run -d iOS
     ```

   This will build and run the Flutter application on your connected device or emulator.

7. **Verify Installation:**

   The Flutter application should now be running on your device or emulator. Verify that the application functions as expected and explore its features.

## Troubleshooting

If you encounter any issues during the installation or running the Flutter project, refer to the [Flutter documentation](https://flutter.dev/docs) or the [Flutter community](https://flutter.dev/community) for assistance.

If you still experience problems, please contact our developer team at [abu.raihan@teleaus.com](mailto:abu.raihan@teleaus.com) for further assistance.

## Conclusion

Congratulations! You have successfully installed the Android project on your device or emulator. Enjoy using the application and feel free to reach out if you have any questions or concerns.
