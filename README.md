# 🛒 ShopEase — Product Cart App using Provider

Module 12 Assignment: Flutter Provider State Management।
কোনো Backend, Firebase, Supabase, REST API বা Database ব্যবহার করা হয়নি — সব product data অ্যাপের ভেতরে local list এ রাখা।

## ✅ Features

| Requirement | যেখানে করা হয়েছে |
|---|---|
| ৬+ product (name, price, icon, Add to Cart) | `data/product_data.dart` (৮টি product), `widgets/product_card.dart` |
| `CartProvider` using `ChangeNotifier` | `providers/cart_provider.dart` |
| Cart state এ কোনো `setState()` নেই | পুরো প্রজেক্টে `setState()` একবারও ব্যবহার হয়নি |
| AppBar এ cart count auto update | `widgets/cart_badge_button.dart` (`Consumer`) |
| Cart screen: name, price, quantity, +, −, Remove | `widgets/cart_item_tile.dart` |
| Total items, Subtotal, 10% Discount (৳2000 এর বেশি হলে), Final total | `widgets/cart_summary.dart` |
| Clear Cart button | `widgets/cart_summary.dart` |
| Empty cart message + product list এ ফেরার button | `widgets/empty_cart_view.dart` |
| **Bonus:** Search + Category filter, Provider দিয়ে | `providers/product_filter_provider.dart`, `widgets/category_chips.dart` |

## 🧠 Provider কোথায় কীভাবে ব্যবহার হয়েছে

- **`Consumer`** → AppBar cart badge, Cart summary, Product grid (filter)
- **`context.watch()`** → Cart screen, Category chips
- **`context.read()`** → Button এর action (add, +, −, remove, clear, search) — শুধু method call, rebuild দরকার নেই
- **`context.select()`** → প্রতিটি product card শুধু নিজের quantity বদলালে rebuild হয়

## 📁 Project Structure

```
lib/
├── main.dart                         # MultiProvider setup
├── models/
│   ├── product.dart
│   └── cart_item.dart
├── data/product_data.dart            # Local product list
├── providers/
│   ├── cart_provider.dart            # Cart logic (ChangeNotifier)
│   └── product_filter_provider.dart  # Bonus: search + category
├── screens/
│   ├── product_list_screen.dart
│   └── cart_screen.dart
├── widgets/
│   ├── product_card.dart
│   ├── cart_badge_button.dart
│   ├── category_chips.dart
│   ├── cart_item_tile.dart
│   ├── cart_summary.dart
│   └── empty_cart_view.dart
└── utils/currency.dart               # ৳ formatting (৳2,500)
test/
├── cart_provider_test.dart           # Discount, quantity, clear logic tests
└── widget_test.dart
```

## ▶️ How to Run

Flutter 3.27 বা নতুন version লাগবে।

```bash
flutter create product_cart_app
cd product_cart_app
# এই ZIP এর lib/, test/, pubspec.yaml, analysis_options.yaml দিয়ে replace করুন
flutter pub get
flutter run
flutter test
```

## 💰 Discount Rule

Subtotal **৳2000 এর বেশি** হলে 10% discount। ঠিক ৳2000 হলে discount নেই।
উদাহরণ: Subtotal ৳3000 → Discount ৳300 → Final ৳2700
