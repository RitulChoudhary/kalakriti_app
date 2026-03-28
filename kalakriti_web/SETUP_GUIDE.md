# KalaKriti - DIY Creation Website Setup Guide

## 🎨 What's Included

Your enhanced DIY creation website now features:

- ✨ **Modern UI** with Google Fonts (Playfair Display + Poppins)
- 🖼️ **12 Sample Products** with real image URLs from Unsplash
- 🎯 **Category Filtering** (8 categories)
- 💫 **Smooth Animations** using animate_do package
- 🖱️ **Hover Effects** on product cards
- 📱 **Responsive Grid Layout**
- 🎨 **Professional Color Scheme** (Brown/Tan theme)
- 🛒 **Shopping Cart UI** elements
- ❤️ **Wishlist Icons**
- 📦 **Cached Network Images** for better performance

## 📋 Prerequisites

### 1. Install Flutter SDK

**Download and Install:**
1. Visit: https://docs.flutter.dev/get-started/install/windows
2. Download Flutter SDK ZIP (latest stable)
3. Extract to `C:\src\flutter`
4. Add to PATH: `C:\src\flutter\bin`

**Verify Installation:**
```powershell
flutter --version
flutter doctor
```

### 2. Install Chrome (for Web Development)
Flutter web requires Chrome for development. Download from: https://www.google.com/chrome/

## 🚀 Running the Application

### Step 1: Navigate to Project Directory
```powershell
cd C:\Users\richoudh\Desktop\kalakriti\kalakriti_app\kalakriti_web
```

### Step 2: Install Dependencies
```powershell
flutter pub get
```

### Step 3: Enable Web Support
```powershell
flutter config --enable-web
```

### Step 4: Run the Application
```powershell
flutter run -d chrome
```

Or for a specific browser:
```powershell
# For Chrome
flutter run -d chrome

# For Edge
flutter run -d edge

# For web server (any browser)
flutter run -d web-server
```

## 🎯 Quick Start Commands

```powershell
# Full setup and run
cd C:\Users\richoudh\Desktop\kalakriti\kalakriti_app\kalakriti_web
flutter pub get
flutter run -d chrome
```

## 📸 Adding Your Own Products

### Option 1: Edit the Product Model

Open `lib/models/product.dart` and modify the `getSampleProducts()` method:

```dart
Product(
  id: '13',
  name: 'Your Product Name',
  description: 'Your product description',
  imageUrl: 'YOUR_IMAGE_URL_HERE',  // ← Add your image URL
  category: 'Wall Decor',  // Choose from existing categories
  price: 999.00,
  tags: ['tag1', 'tag2', 'tag3'],
),
```

### Option 2: Use Your Own Image URLs

**Free Image Sources:**
- Unsplash: https://unsplash.com/
- Pexels: https://www.pexels.com/
- Pixabay: https://pixabay.com/

**URL Format:**
```
https://images.unsplash.com/photo-XXXXXXXXX?w=800
```

### Option 3: Host Your Own Images

1. Upload images to:
   - Firebase Storage
   - Cloudinary
   - ImgBB
   - Your own server

2. Get the public URL
3. Add to product model

## 🎨 Customization Guide

### Change Colors

Edit `lib/main.dart` - line 19-27:

```dart
theme: ThemeData(
  primarySwatch: Colors.brown,  // ← Change primary color
  scaffoldBackgroundColor: const Color(0xFFFAF9F6),  // ← Background
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF8B4513),  // ← Main brand color
  ),
),
```

### Change Fonts

Edit `lib/main.dart` - line 22:

```dart
textTheme: GoogleFonts.robotoTextTheme(),  // ← Change font family
```

Available fonts: https://fonts.google.com/

### Add New Categories

Edit `lib/main.dart` - line 42-51:

```dart
final List<String> categories = [
  'All',
  'Your New Category',  // ← Add here
  // ... existing categories
];
```

## 🛠️ Build for Production

### Build Web App
```powershell
flutter build web
```

Output will be in: `build/web/`

### Deploy Options

1. **Firebase Hosting**
   ```powershell
   firebase deploy
   ```

2. **Netlify**
   - Drag and drop `build/web` folder

3. **GitHub Pages**
   - Push `build/web` to gh-pages branch

4. **Vercel**
   - Connect repository and deploy

## 📦 Installed Packages

- `google_fonts: ^6.1.0` - Beautiful typography
- `cached_network_image: ^3.3.1` - Image caching
- `flutter_staggered_grid_view: ^0.7.0` - Advanced grid layouts
- `animate_do: ^3.3.4` - Smooth animations
- `url_launcher: ^6.2.5` - Open URLs

## 🐛 Troubleshooting

### Issue: Flutter not recognized
**Solution:** Restart PowerShell after installing Flutter

### Issue: Web not enabled
**Solution:** Run `flutter config --enable-web`

### Issue: Images not loading
**Solution:** Check internet connection and image URLs

### Issue: Hot reload not working
**Solution:** Press `r` in terminal or save file again

## 📱 Platform Support

Currently configured for:
- ✅ Web (Chrome, Edge, Firefox, Safari)
- ✅ Windows Desktop
- ✅ Android (requires Android Studio)
- ✅ iOS (requires macOS)
- ✅ Linux Desktop
- ✅ macOS Desktop

## 🎓 Next Steps

1. **Add Backend**: Integrate with Firebase/Supabase
2. **Add Cart Functionality**: Implement shopping cart
3. **Add Authentication**: User login/signup
4. **Add Payment**: Integrate Razorpay/Stripe
5. **Add Admin Panel**: Manage products
6. **Add Search**: Product search functionality
7. **Add Reviews**: Customer reviews and ratings

## 📞 Support

For Flutter documentation: https://docs.flutter.dev/
For package documentation: https://pub.dev/

---

**Created with ❤️ for KalaKriti DIY Creations**
