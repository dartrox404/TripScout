# 🧭 TripScout — Flutter Travel Discovery App

A beautifully crafted travel discovery app built with Flutter. Explore destinations across Europe, browse curated trips, and dive into detailed destination pages — all wrapped in a clean, premium UI.

> ⚠️ **Note:** Demo/static data used — UI practice project. Live API integration coming soon.

---

## 📱 Screenshots

<!-- Replace with your mockup image -->

![TripScout Mockup](assets/images/ui.png)

---

## ✨ Features

- 🛫 **Onboarding Screen** — Elegant welcome with overlapping circular image collage
- 🗺️ **Destination Feed** — Cards showing trip name, date range & location
- 🌍 **Country Filter Tabs** — Browse by Europe, France, Austria, Netherlands
- 📄 **Detail Screen** — Full destination info with rating & description
- 🎨 **Serif Display Typography** — Premium travel-magazine aesthetic
- 📐 **Centralized Constants** — AppColors, AppSizes, AppTextStyles all separated
- 📁 **Clean Folder Structure** — Models, data, screens, widgets properly organized

---

## 🛠️ Tech Stack

| Package         | Purpose           |
| --------------- | ----------------- |
| Flutter         | Cross-platform UI |
| Dart            | Language          |
| flutter_animate | Entry animations  |
| iconsax         | Modern icon set   |
| google_nav_bar  | Bottom navigation |
| google_fonts    | Typography        |

---

## 📁 Project Structure

```
lib/
  core/
    constants/
      app_colors.dart
      app_sizes.dart
      app_text_styles.dart
  data/
    models/
      destination_model.dart
    destination_data.dart
  screens/
    onboarding/
      onboarding_screen.dart
    home/
      home_screen.dart
    details/
      details_screen.dart
  widgets/
    destination_card.dart
    category_tab.dart
```

---

## 🚀 Getting Started

```bash
# Clone the repo
git clone https://github.com/dartrox404/TripScout.git

# Go into the project
cd TripScout

# Install dependencies
flutter pub get

# Run
flutter run
```

**Requirements:** Flutter 3.x · Dart 3.x

---

## 👨‍💻 Author

**Arslan Javed** — Flutter Developer  
🔗 [GitHub](https://github.com/dartrox404) · [LinkedIn](https://www.linkedin.com/in/arslan-javed-060aaa35b)
