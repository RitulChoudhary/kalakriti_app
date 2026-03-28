# 🎨 KalaKriti - Enhanced DIY Creation Platform

## ✨ Features Implemented

### 🎯 **Core Features**
- ✅ **360° Product View** - Auto-rotating product images with swipe gestures
- ✅ **Resin Art & Handcrafted Attire** - Specialized categories for your creations
- ✅ **Aesthetic Gradients** - Purple/pink gradients for resin art, pink gradients for attire
- ✅ **Shimmer Placeholders** - Beautiful loading animations
- ✅ **Always-Visible Pricing** - No hover required to see prices
- ✅ **Discount Badges** - Animated discount percentage badges
- ✅ **Featured Products** - Star badges for featured items
- ✅ **Shopping Cart** - Full cart functionality with badge counter
- ✅ **Product Detail Pages** - Detailed view with 360° rotation
- ✅ **Advanced Animations** - Pulse, fade, slide animations throughout

### 🎨 **Design Elements**
- **Color Schemes**:
  - Resin Art: Purple gradient (#667eea → #764ba2)
  - Handcrafted Attire: Pink gradient (#F093FB → #F5576C)
  - Accent: Gold for featured items
- **Typography**: Playfair Display (headings) + Poppins (body)
- **Animations**: 
  - Pulse animations on hero section
  - Fade-in animations on scroll
  - Hover scale effects
  - Shimmer loading states
  - 360° auto-rotation

### 📦 **12 Sample Products**
- 6 Resin Art items (coasters, trays, jewelry boxes, clocks, wall art)
- 6 Handcrafted Attire items (kurtis, dresses, palazzos, dupattas, kaftans)
- Each with multiple 360° view images
- Pricing with discounts
- Material information
- Stock counts

## 🚀 Quick Start

### Prerequisites
1. **Flutter SDK** (3.11.4 or higher)
2. **Chrome** (for web development)
3. **Git** (already installed)

### Installation Steps

```powershell
# Navigate to project
cd C:\Users\richoudh\Desktop\kalakriti\kalakriti_app\kalakriti_web

# Install dependencies
flutter pub get

# Enable web support
flutter config --enable-web

# Run the application
flutter run -d chrome
```

## 📸 Adding Your Own Photos

### Method 1: Replace Image URLs in Product Model

Edit `lib/models/product.dart`:

```dart
Product(
  id: '13',
  name: 'Your Resin Art Name',
  description: 'Detailed description of your creation',
  imageUrl: 'YOUR_MAIN_IMAGE_URL',
  imageUrls360: [
    'YOUR_IMAGE_ANGLE_1_URL',
    'YOUR_IMAGE_ANGLE_2_URL',
    'YOUR_IMAGE_ANGLE_3_URL',
    'YOUR_IMAGE_ANGLE_4_URL',
  ],
  category: 'Resin Art', // or 'Handcrafted Attire'
  price: 2999.00,
  originalPrice: 3999.00, // Optional for discounts
  material: 'Epoxy Resin, Gold Leaf, Dried Flowers',
  isFeatured: true, // Shows star badge
  stockCount: 5,
  tags: ['resin', 'handmade', 'unique'],
),
```

### Method 2: Upload Images to Cloud Storage

**Free Image Hosting Options:**

1. **ImgBB** (https://imgbb.com/)
   - Upload image → Get direct link
   - Format: `https://i.ibb.co/xxxxx/image.jpg`

2. **Cloudinary** (https://cloudinary.com/)
   - Free tier: 25GB storage
   - Format: `https://res.cloudinary.com/your-cloud/image/upload/v1/image.jpg`

3. **Firebase Storage** (Recommended for production)
   ```bash
   # Setup Firebase
   flutter pub add firebase_core firebase_storage
   ```

4. **GitHub** (For development)
   - Upload to repository
   - Use raw URL: `https://raw.githubusercontent.com/user/repo/main/images/photo.jpg`

### Method 3: Local Assets (For Testing)

1. Create `assets/images/` folder in project root
2. Add images to folder
3. Update `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/images/
```
4. Use in code: `'assets/images/your-photo.jpg'`

## 🎨 Customization Guide

### Change Color Schemes

**For Resin Art Products:**
```dart
// In lib/main.dart, search for Color(0xFF667eea) and Color(0xFF764ba2)
gradient: LinearGradient(
  colors: [Color(0xFFYOUR_COLOR_1), Color(0xFFYOUR_COLOR_2)],
)
```

**For Handcrafted Attire:**
```dart
// Search for Color(0xFFF093FB) and Color(0xFFF5576C)
gradient: LinearGradient(
  colors: [Color(0xFFYOUR_COLOR_1), Color(0xFFYOUR_COLOR_2)],
)
```

### Add New Categories

Edit `lib/main.dart` line 53-61:
```dart
final List<String> categories = [
  'All',
  'Resin Art',
  'Handcrafted Attire',
  'Your New Category', // Add here
];
```

### Modify Animations

**Change 360° rotation speed:**
```dart
// In lib/widgets/product_360_view.dart line 36
Timer.periodic(const Duration(seconds: 2), // Change duration
```

**Adjust hover animations:**
```dart
// In lib/main.dart line 478
transform: Matrix4.identity()..scale(isHovered ? 1.03 : 1.0), // Change scale
```

## 📱 Features Breakdown

### 1. **360° Product View**
- Auto-rotates through 4 angles
- Swipe to manually rotate
- Tap to stop auto-rotation
- Shimmer loading placeholder

### 2. **Product Cards**
- **Always visible**: Price, category, name
- **Discount badge**: Shows percentage off
- **Featured star**: Gold star for featured items
- **Gradient shadows**: Category-specific colors
- **Shimmer placeholder**: While images load
- **Click to view**: Opens detail page

### 3. **Product Detail Page**
- Large 360° view
- Material information
- Stock availability
- Quantity selector
- Add to cart button
- Tags display
- Related products

### 4. **Shopping Cart**
- Badge counter on header
- Add/remove items
- Quantity management
- Total calculation

## 🛠️ Technical Stack

### Packages Used
```yaml
google_fonts: ^6.1.0           # Beautiful typography
cached_network_image: ^3.3.1   # Image caching
animate_do: ^3.3.4             # Fade/slide animations
shimmer: ^3.0.0                # Loading placeholders
provider: ^6.1.1               # State management
badges: ^3.1.2                 # Cart badge counter
carousel_slider: ^4.2.1        # Future carousel feature
flutter_animate: ^4.5.0        # Advanced animations
smooth_page_indicator: ^1.1.0  # Page indicators
url_launcher: ^6.2.5           # Open URLs
```

## 📂 Project Structure

```
lib/
├── main.dart                    # Main app & home page
├── models/
│   └── product.dart            # Product model & sample data
├── providers/
│   └── cart_provider.dart      # Shopping cart state
├── pages/
│   └── product_detail_page.dart # Product detail view
└── widgets/
    └── product_360_view.dart   # 360° rotation widget
```

## 🎯 How to Add Your Photos

### Step-by-Step for Resin Art:

1. **Take 4 photos** of your resin art from different angles (0°, 90°, 180°, 270°)
2. **Upload to ImgBB or Cloudinary**
3. **Copy the direct image URLs**
4. **Edit `lib/models/product.dart`**:

```dart
Product(
  id: 'resin_001',
  name: 'Ocean Blue Resin Tray',
  description: 'Handcrafted resin tray with ocean waves and gold accents',
  imageUrl: 'https://i.ibb.co/xxxxx/main.jpg',
  imageUrls360: [
    'https://i.ibb.co/xxxxx/angle1.jpg',
    'https://i.ibb.co/xxxxx/angle2.jpg',
    'https://i.ibb.co/xxxxx/angle3.jpg',
    'https://i.ibb.co/xxxxx/angle4.jpg',
  ],
  category: 'Resin Art',
  price: 2499.00,
  originalPrice: 3299.00,
  material: 'Epoxy Resin, Mica Powder, Gold Leaf',
  isFeatured: true,
  stockCount: 3,
  tags: ['resin', 'ocean', 'tray', 'gold'],
),
```

### Step-by-Step for Handcrafted Attire:

```dart
Product(
  id: 'attire_001',
  name: 'Hand Embroidered Silk Kurti',
  description: 'Pure silk kurti with intricate hand embroidery',
  imageUrl: 'https://i.ibb.co/xxxxx/main.jpg',
  imageUrls360: [
    'https://i.ibb.co/xxxxx/front.jpg',
    'https://i.ibb.co/xxxxx/side.jpg',
    'https://i.ibb.co/xxxxx/back.jpg',
    'https://i.ibb.co/xxxxx/detail.jpg',
  ],
  category: 'Handcrafted Attire',
  price: 3999.00,
  originalPrice: 5499.00,
  material: 'Pure Silk, Cotton Thread',
  isFeatured: true,
  stockCount: 5,
  tags: ['kurti', 'silk', 'embroidery', 'ethnic'],
),
```

## 🚀 Build for Production

### Web Build
```powershell
flutter build web --release
```
Output: `build/web/`

### Deploy Options

**1. Firebase Hosting** (Recommended)
```powershell
npm install -g firebase-tools
firebase login
firebase init hosting
firebase deploy
```

**2. Netlify**
- Drag & drop `build/web` folder to Netlify

**3. Vercel**
```powershell
npm i -g vercel
vercel --prod
```

## 🎨 Color Reference

```dart
// Resin Art Gradient
Primary: #667eea (Purple Blue)
Secondary: #764ba2 (Deep Purple)

// Handcrafted Attire Gradient
Primary: #F093FB (Light Pink)
Secondary: #F5576C (Rose Pink)

// Discount Badge
#FF6B6B → #EE5A6F (Red gradient)

// Featured Star
#FFD700 → #FFA500 (Gold gradient)

// Background
#FFFBF5 (Warm white)
```

## 📞 Support & Resources

- **Flutter Docs**: https://docs.flutter.dev/
- **Package Docs**: https://pub.dev/
- **Color Picker**: https://colorhunt.co/
- **Free Images**: https://unsplash.com/
- **Image Hosting**: https://imgbb.com/

## 🎯 Next Steps

1. ✅ Add your own product photos
2. ✅ Customize colors to match your brand
3. ✅ Update product descriptions
4. ✅ Test 360° views with your images
5. ✅ Deploy to web hosting

---

**Created with ❤️ for KalaKriti - Where Art Meets Passion**
