# MetKart Vendor App - Agent Architecture & Codebase Guide

This document is the single source of truth for AI agents and developers working on the `metkart_vendor` Flutter repository. Read this file to immediately understand the project architecture, features, routing, design system, and multi-step registration flows.

---

## 1. Project Overview & Business Domain

**MetKart Vendor** is a multi-vendor onboarding, management, and operations mobile application for the MetKart ecosystem. It allows different types of vendors and service providers to register, complete KYC verification, set up service catalogs, and manage incoming orders/bookings.

### Supported Vendor Categories
1. **Shopkeepers / Retailers**: Grocery, electronics, hardware, and retail stores.
2. **Mechanics & Auto Service Centers**: Authorized brand centers, multi-brand workshops, and independent auto garages.
3. **Restaurants & Cloud Kitchens**: Dine-in, food delivery, and local street cafes.
4. **Scrap Vendors**: Industrial scrap, recyclable pickup, and salvage dealers.

---

## 2. Technology Stack & Key Dependencies

- **Framework**: Flutter (Dart 3.x)
- **State Management & Dependency Injection**: [GetX](https://pub.dev/packages/get)
- **Navigation & Routing**: GetX named routes (`Get.toNamed`, `Get.offAllNamed`, `Get.back`)
- **UI Architecture**: Feature-first Clean Architecture (Core, Features, Routes)
- **Styling**: Centralized `AppColors`, `AppSpacing`, `AppTypography`, and `AppTheme`

---

## 3. Directory Structure (Feature-Based Architecture)

Every feature in `lib/features/` is organized into a clean, uniform, professional GetX feature architecture:
```
feature_name/
├── bindings/       # GetX dependency injection Bindings
├── controllers/    # GetX state management Controllers
├── domain/         # (Optional) Domain models and entities
└── presentation/
    ├── screens/    # Feature Views and Screen UI
    └── widgets/    # Feature-specific reusable UI components
```

### Full Repository Layout
```
lib/
├── core/
│   ├── core.dart                   # Global barrel export for all core tokens & utilities
│   ├── constants/
│   │   ├── app_assets.dart         # Asset paths (logos, illustrations, product covers)
│   │   ├── app_colors.dart         # Centralized palette (brand greens, gold, soft mint, status badges)
│   │   ├── app_constants.dart      # Business & app constants (currency, support, durations)
│   │   ├── app_spacing.dart        # SizedBox helpers (h8, h12, h16, w8, w12, border radii)
│   │   ├── app_typography.dart     # Text styles and typography rules
│   │   └── splash_constants.dart   # Splash screen animations & timing
│   ├── theme/
│   │   └── app_theme.dart          # Light ThemeData configuration
│   ├── utils/
│   │   ├── app_formatters.dart     # Currency (₹), compact numbers, date/time, phone masking
│   │   ├── app_validators.dart     # Form validation (phone, email, PAN, GST, FSSAI, bank account)
│   │   ├── responsive_utils.dart   # Responsive breakpoints, screen dimensions, device queries
│   │   └── ui_helpers.dart         # Stylized Snackbars, confirmation dialogs, haptic feedback
│   └── widgets/                    # Global reusable widgets (buttons, cards, toggles)
├── features/
│   ├── auth/                       # Login, OTP verification, password reset
│   │   ├── bindings/               # AuthBinding
│   │   ├── controllers/            # AuthController
│   │   └── presentation/
│   │       ├── screens/            # SignIn, VerifyOtp, PasswordLogin, etc.
│   │       └── widgets/            # AuthFooter, OtpInputFields, TwoToneAuthScaffold
│   ├── dashboard/                  # Main vendor operations hub
│   │   ├── bindings/               # DashboardBinding
│   │   ├── controllers/            # DashboardController
│   │   ├── domain/models/          # DashboardKpiModel, VendorHubCategoryModel, DashboardActivityModel, EcoImpactData
│   │   └── presentation/
│   │       └── screens/            # MainDashboardScreen
│   ├── earnings/                   # Balances, ledger & withdrawal flow
│   │   ├── bindings/               # EarningsBinding
│   │   ├── controllers/            # EarningsController
│   │   └── presentation/
│   │       └── screens/            # Earnings, WithdrawalDetails, SelectBank, AddBank, Success
│   ├── inventory/                  # Products catalog and management
│   │   ├── bindings/               # InventoryBinding
│   │   ├── controllers/            # InventoryController
│   │   ├── domain/models/          # InventoryProduct
│   │   └── presentation/
│   │       └── screens/            # Inventory, AddProduct, EditProduct
│   ├── orders/                     # Incoming, in-progress, completed orders
│   │   ├── bindings/               # OrdersBinding
│   │   ├── controllers/            # OrdersController
│   │   └── presentation/
│   │       └── screens/            # Orders, NewOrderDetail, OrderPreparedDetail
│   ├── registration/               # Multi-vendor onboarding workflows (Shared components + Entity-specific flows)
│   │   ├── bindings/               # RegistrationBinding (injects parent & entity controllers)
│   │   ├── controllers/            # RegistrationController (category selection)
│   │   ├── common/
│   │   │   ├── models/             # BusinessType
│   │   │   ├── validators/         # RegistrationValidators (reusable regex & form checks)
│   │   │   ├── widgets/            # RegistrationHeaderBar, ProgressBar, DocumentBox, etc.
│   │   │   └── screens/            # StartJourneyScreen
│   │   ├── shopkeeper/             # Shopkeeper entity module (ShopkeeperController & screens)
│   │   ├── restaurant/             # Restaurant entity module (RestaurantController & screens)
│   │   ├── mechanic/               # Mechanic entity module (MechanicController & screens)
│   │   └── scrap_vendor/           # Scrap Vendor entity module (ScrapVendorController & screens)
│   └── splash/                     # Animated splash screen
│       ├── bindings/               # SplashBinding
│       ├── controllers/            # SplashController
│       └── presentation/
│           ├── screens/            # SplashScreen
│           └── widgets/            # SplashIllustration
├── routes/
│   ├── app_routes.dart             # AppRoutes (pure route name constants)
│   ├── app_pages.dart              # AppPages (central aggregator combining all feature modules)
│   └── route_modules/              # Feature-based modular GetX route definitions
│       ├── splash_routes.dart      # SplashRoutes
│       ├── auth_routes.dart        # AuthRoutes (Login, OTP, Password Reset)
│       ├── dashboard_routes.dart   # DashboardRoutes (Main Dashboard)
│       ├── inventory_routes.dart   # InventoryRoutes (Inventory, Add & Edit Product)
│       ├── orders_routes.dart      # OrdersRoutes (Orders Hub, Prepared Detail, New Order)
│       ├── earnings_routes.dart    # EarningsRoutes (Earnings, Bank Accounts, Withdrawal)
│       └── registration_routes.dart # RegistrationRoutes (All entity onboarding flows)
└── main.dart                       # App entry point (GetMaterialApp using AppPages)
```

---

## 4. Multi-Step Registration Flows

Every vendor registration begins at `AppRoutes.startJourney` (`StartJourneyScreen`), where the user selects their `BusinessType`.

### 🚗 Mechanic Flow (5 Steps + Success)

| Step | Screen File | Route Name | Screen Description |
|---|---|---|---|
| **Step 1** | `start_journey_screen.dart` | `/start-journey` | Select "Mechanic" card and proceed. Displays Step 1 of 5. |
| **Step 2** | `mechanic_registration_screen.dart` | `/mechanic-registration` | Document requirements list + Select service model (Authorized Brand Center, Multi Brand Service Hub, Independent Workshop). Uses `RegistrationHeaderBar` (Step 2 of 5). |
| **Step 3** | `mechanic_information_screen.dart` | `/mechanic-information` | Workshop name, owner name, email, phone with OTP, custom map preview & location pin, address details. Uses `RegistrationHeaderBar` (Step 3 of 5). |
| **Step 4** | `mechanic_service_menu_screen.dart` | `/mechanic-service-menu` | Select services offered, workshop timings, working days, order-receiving device selection. Uses `RegistrationHeaderBar` (Step 4 of 5). |
| **Step 5** | `mechanic_documents_screen.dart` | `/mechanic-documents` | PAN card upload, Aadhaar KYC upload, GST selection/upload, Workshop & Pollution certificate selection/upload, Bank account details with mismatch validation, declaration checkbox, with "SUBMIT APPLICATION" directly navigating to Success. Uses `RegistrationHeaderBar` (Step 5 of 5). |
| **Success** | `mechanic_success_screen.dart` | `/mechanic-success` | Animated checkmark badge, "Verification in Progress" status card, 3-step onboarding timeline, notice callout, and "Go to Dashboard" button. Uses `RegistrationHeaderBar` (Step 5 of 5, 100% complete). |

### 🏪 Shopkeeper Flow (5 Steps)

| Step | Screen File | Route Name |
|---|---|---|
| **Step 1** | `start_journey_screen.dart` | `/start-journey` |
| **Step 2** | `shopkeeper_registration_screen.dart` | `/shopkeeper-registration` |
| **Step 3** | `shopkeeper_profile_location_screen.dart` | `/shopkeeper-profile-location` |
| **Step 4** | `shopkeeper_documents_screen.dart` | `/shopkeeper-documents` |
| **Step 5** | `shopkeeper_success_screen.dart` | `/shopkeeper-success` |

### 🍽️ Restaurant Flow (4 Steps)

| Step | Screen File | Route Name |
|---|---|---|
| **Step 1** | `start_journey_screen.dart` | `/start-journey` |
| **Step 2** | `restaurant_registration_screen.dart` | `/restaurant-registration` |
| **Step 3** | `restaurant_information_screen.dart` | `/restaurant-information` |
| **Step 4** | `restaurant_success_screen.dart` | `/restaurant-success` |

### ♻️ Scrap Vendor Flow (5 Steps + Agreement + Franchise Activation)

The Scrap Vendor workflow includes the initial registration & digital agreement, followed by the **Franchise Activation & Security Deposit Pipeline** (exclusive to Scrap Vendor):

#### Initial Registration & Agreement (Steps 1 to 5 + Signed Success):
| Step | Screen File | Route Name | Screen Description |
|---|---|---|---|
| **Step 1** | `start_journey_screen.dart` | `/start-journey` | Select "Scrap Vendor" card and proceed. Displays Step 1 of 5. |
| **Step 2** | `scrap_vendor_registration_screen.dart` | `/scrap-vendor-registration` | Required documents checklist + select scrap facility type ("Industrial Scrap Dealer Only" or "Commercial & Household Scrap Hub") with "Register Now". Uses `RegistrationHeaderBar` (Step 2 of 5). |
| **Step 3** | `scrap_vendor_inquiry_screen.dart` | `/scrap-vendor-inquiry` | Territory Check / Initial Inquiry form (Applicant Name, Mobile +91, Email, Pincode/Area, City & State, Business Type dropdown, Godown Space YES/NO, Security Deposit readiness dropdown) with `Proceed to Agreement`. Uses `RegistrationHeaderBar` (Step 3 of 5). |
| **Step 4** | `scrap_vendor_agreement_screen.dart` | `/scrap-vendor-agreement` | Platform Services & Franchise Terms of Use (professional commercial clauses), terms acceptance checkbox, interactive digital signature pad, and "Accept & Continue to Documents". Uses `RegistrationHeaderBar` (Step 4 of 5). |
| **Step 5** | `scrap_vendor_documents_screen.dart` | `/scrap-vendor-documents` | Owner PAN & Aadhaar KYC, Scrap Merchant Permit / PCB NOC, GST registration, Yard & Weighbridge photos, Bank account details with mismatch validation, and statutory compliance declaration. Uses `RegistrationHeaderBar` (Step 5 of 5). |
| **Signed Agreement** | `scrap_vendor_success_screen.dart` | `/scrap-vendor-success` | Short compact green header, circular checkmark, "Agreement Digitally Signed Successfully!" card with Document ID (#MK-AG-2024-8892), Signed Date, "Download Signed PDF" button, and "Proceed to Franchise Activation / Payment" button with overlapping circular MetKart badge. |

#### Franchise Activation & Security Deposit Pipeline (Exclusive to Scrap Vendor):
| Step | Screen File | Route Name | Screen Description |
|---|---|---|---|
| **Activation 1** | `scrap_vendor_inquiry_success_screen.dart` | `/scrap-vendor-inquiry-success` | "Inquiry Submitted Successfully!", Request ID: #MK-1024, 24-hr review notice, 3-step timeline (Inquiry Submitted -> Territory Check IN PROGRESS -> KYC Invitation PENDING), with "CONTINUE TO PERMANENT KYC". Uses compact `RegistrationHeaderBar`. |
| **Activation 2** | `scrap_vendor_kyc_screen.dart` | `/scrap-vendor-kyc` | "Phase 1 Approved" alert banner + accordion sections with pre-filled dummy data: Section A Business Profile (Firm name, locked pincode 110001, godown area, vehicle & weighing scale dropdowns), Section B Bank Details, Section C Uploads link, Section D Compliance, with "PAY DEPOSIT & SUBMIT KYC". Uses compact `RegistrationHeaderBar`. |
| **Activation 3** | `scrap_vendor_uploads_screen.dart` | `/scrap-vendor-uploads` | "KYC & Infrastructure Uploads" with Step 4 of 7 Documents (70%) progress bar, pre-filled dummy files (Aadhaar with thumbnails & Re-upload, PAN, Trade License, PCB NOC, Signed Undertaking) + Live Camera Capture simulation previews for Godown Yard and Digital Weighing Scale, with "SAVE & PROCEED TO PAYMENT". Uses compact `RegistrationHeaderBar`. |
| **Activation 4** | `scrap_vendor_deposit_screen.dart` | `/scrap-vendor-deposit` | "Security Deposit" card with ₹10,000 Amount Payable, selectable radio payment options (UPI with GPay/PhonePe, Net Banking, Credit/Debit Card), 100% refund notice, and "PAY ₹10,000 & ACTIVATE FRANCHISE". Uses compact `RegistrationHeaderBar`. |
| **Activation 5** | `scrap_vendor_partner_screen.dart` | `/scrap-vendor-partner` | "Welcome, MetKart Partner!" with "STATUS: UNDER VERIFICATION" badge, "Physical Inspection In Progress" card with Assigned Field Executive (Rahul Sharma, +91 98765 43210), locked Dashboard Access Preview (Live Scrap Rates, Customer Pickup Requests, Weight Logs), support callout, and navigation home. Uses compact `RegistrationHeaderBar`. |

---

## 5. Main Vendor Operations Dashboard (`MainDashboardScreen`)

- **Screen File**: `lib/features/dashboard/presentation/screens/main_dashboard_screen.dart`
- **Route Name**: `AppRoutes.dashboard` (`/dashboard`)
- **Key Modules**:
  1. **Top Green Header**:
     - Hamburger menu opening partner drawer with switch account & business actions.
     - Centered `MetKart` logo title in gold (`#E0BA6D`).
     - Notification bell with orange unread dot indicator.
  2. **Vendor Profile Card**:
     - `OPEN` [Switch] `CLOSE` interactive store availability toggle.
     - Verified vendor status badge (`4.9 Rating`, `Verified Vendor • Andheri Hub`).
     - `+ Add Product` quick action button opening bottom sheet modal (Catalog product, Daily scrap rates, Auto service packages).
  3. **Special Achievement Unlock**:
     - Dark green achievement banner with sprout badge, milestone description, and progress bar (`18 / 25 COMPLETED (72%)`).
  4. **4 Full-Width KPI Metric Cards (Stacked Vertically)**:
     - `TODAY'S ORDERS`: `18` (■ 5 new today)
     - `PENDING ORDERS`: `6` (■ Awaiting processing)
     - `TOTAL REVENUE`: `₹40,850` (▲ +12.5% this month)
     - `WALLET BALANCE`: `₹85,000` (🏆 2nd Place • Leaderboard)
  5. **Vendor Hub**:
     - Quick category access cards (`Food`, `Mechanic`, `Scrap Booking`) with pastel mint green backgrounds and dark green circular action icons.
  6. **Recent Activity & Notifications**:
     - Live orders log (`Order #MB192 Confirmed`), scrap pickup requests (`50 kg`), and verified 5-star reviews (`+50 PTS`).
  7. **Eco Impact**:
     - Forest green summary card displaying `124 kg CO₂e` carbon offset and `4,250` Eco Points earned.
  8. **Summer Organic Drive**:
     - Promotional incentive campaign banner with zero-waste packaging initiative.
  9. **Bottom Navigation Bar**:
     - 5 tabs: `Home`, `Orders`, `Products` (navigates to Inventory), `Earnings`, `Profile`.

---

## 6. Inventory & Product Catalog (`InventoryScreen`)

- **Screen File**: `lib/features/inventory/presentation/screens/inventory_screen.dart`
- **Route Name**: `AppRoutes.inventory` (`/inventory`)
- **Key Modules**:
  1. **Top Green Compact Header**:
     - Hamburger menu opening side drawer, centered `MetKart` title in gold (`#E0BA6D`), and notification bell.
  2. **Live Search Bar**:
     - Dynamic text input allowing vendors to search products by title, category, or description with an instant clear button.
  3. **Product Inventory List**:
     - Shows dynamic item count badge (`7 Items`).
     - Uses local catalog images from `assets/product_page/` (`Organic Quinoa.png`, `Himalayan Pink Salt.png`, `Avocados.png`, `Coconut Oil.png`, `Cold Pressed Mustard Oil.png`, `Whole Wheat Flour.png`).
     - Product cards styled with rounded corners (`20.0`), subtle shadow, and gold border (`#F1E4C3`).
     - Each card displays full-width product cover image, gold title, description, stock status tag, large bold price (`₹`), and an edit pencil button.
  4. **Product Edit Workflow (`EditProductScreen`)**:
     - Screen File: `lib/features/inventory/presentation/screens/edit_product_screen.dart`
     - Route Name: `AppRoutes.editProduct` (`/edit-product`)
     - Triggered by clicking any product card or the pencil icon in the Inventory list.
     - Features:
       - Cover image with floating `Replace Image` translucent pill button & size recommendation label.
       - **Item Details Card**: Product Name, Category dropdown (`Staples`, `Grains & Superfoods`, etc.), SKU (Optional), and multiline Description.
       - **Pricing & Inventory Card**: Base Price (`₹`) and Stock Quantity stepper (`-` / `+`).
       - **Active Offers Card**: Promotional deals listing (e.g. `Eco-Warrior Discount 15% off`) with edit, delete, and `+ Add Deal` actions.
       - **Bottom Buttons**: `Cancel` (dismisses without changes) and `Save Changes` (updates product and returns to list).
  5. **Add Product Workflow (`AddProductScreen`)**:
     - Screen File: `lib/features/inventory/presentation/screens/add_product_screen.dart`
     - Route Name: `AppRoutes.addProduct` (`/add-product`)
     - Triggered by the Floating Action Button (`+`) on Inventory screen or Quick Action on Dashboard.
     - Features:
       - **Basic Details Card**: Product Title, Category, Description, Weight / Volume, Shelf Life / Expiry, Tags.
       - **Product Images Card**: Multi-image horizontal upload gallery (Dashed upload slot + image previews with `Cover` badge).
       - **Pricing & Stock Card**: Price (`₹`) and Available Quantity stepper (`−` / `+`).
       - **Bottom Buttons**: `Save Draft` and `Publish Product`.
  6. **Bottom Navigation Bar**:
     - Integrated 5-tab bar with the `Products` tab active (index 2). Seamlessly routes back to `AppRoutes.dashboard` on `Home` and `AppRoutes.orders` on `Orders`.

---

## 7. Orders Management & Detail Screens

### 7.1 Orders Hub (`OrdersScreen`)
- **Screen File**: `lib/features/orders/presentation/screens/orders_screen.dart`
- **Route Name**: `AppRoutes.orders` (`/orders`)
- **Key Modules**:
  1. **Top Brand Green Header Bar**:
     - Hamburger drawer menu, centered `MetKart` gold logo title, and notification bell with unread badge.
  2. **Orders & Store Status Card**:
     - Overview heading with subtitle and interactive `Store Status` (`OPEN` / `CLOSED`) toggle.
  3. **Filter Tabs Bar**:
     - Filter tabs with dynamic badges: `Pending (3)`, `In Progress`, `Completed`.
  4. **Order Cards**:
     - Customer name in gold, rating badge (e.g. `★ 4.9 Customer Rating` or `★ New Customer`), order ID `#ORD-XXXX`, item count, and bold price in green.
     - Tapping card opens `NewOrderDetailScreen` (`AppRoutes.newOrderDetail`).
     - Interactive actions: `Reject` (with confirmation dialog) and `Accept Order` (routes to `NewOrderDetailScreen`).
  5. **In-Progress / Preparing Card**:
     - Highlights live preparing orders with `Preparing...` green badge, assigned delivery driver details, total amount.
     - Tapping card or `Mark as Prepared` button opens `OrderPreparedDetailScreen` (`AppRoutes.orderPreparedDetail`).
  6. **Bottom Navigation Bar**:
     - 5 tabs (`Home`, `Orders` - active, `Inventory`, `Earnings`, `Profile`).

### 7.2 Mark As Prepared Detail Screen (`OrderPreparedDetailScreen`)
- **Screen File**: `lib/features/orders/presentation/screens/order_prepared_detail_screen.dart`
- **Route Name**: `AppRoutes.orderPreparedDetail` (`/order-prepared-detail`)
- **Key Modules**:
  1. **Compact Brand Green Header Bar**:
     - Back navigation button, centered `MetKart` gold logo, and notification bell.
  2. **Order Header**:
     - `Order #8829`, placed timestamp, and green `Preparing` pill badge.
  3. **Customer Details Card**:
     - Customer avatar, name (`Sarah Jenkins`), address (`123 Eco Way, Greenfield`), and quick message button with chat bottom sheet.
  4. **Order Items Card**:
     - Thumbnail images from `assets/product_page/`, product name, quantity, and individual prices (`Organic Produce Box`, `Artisanal Honey`).
  5. **Quick Action Buttons**:
     - `Contact Driver` (shows assigned eco-driver profile bottom sheet with phone/call/chat actions).
     - `Print Receipt` (triggers print dialog/snackbar).
  6. **Payment Summary Card**:
     - Subtotal (`₹690`), Platform Fee (`₹30`), and Total Earnings highlight (`₹660`).
  7. **Vertical Timeline Card**:
     - Visual 4-step progress: `Order Placed (10:42 AM)` -> `Confirmed (10:45 AM)` -> `Preparing (In progress...)` -> `Ready for Pickup`.
  8. **Bottom Button**:
     - Prominent `Mark As Prepared` green button that completes the order preparation and dispatches it for driver pickup.

### 7.3 Detail New Order Description Screen (`NewOrderDetailScreen`)
- **Screen File**: `lib/features/orders/presentation/screens/new_order_detail_screen.dart`
- **Route Name**: `AppRoutes.newOrderDetail` (`/new-order-detail`)
- **Key Modules**:
  1. **Compact Brand Green Header Bar**:
     - Back navigation button, centered `MetKart` gold logo, and notification bell.
  2. **Order Title**:
     - `New Order #ORD-8821` in gold lettering.
  3. **Estimated Earnings Card**:
     - Subtitle label `ESTIMATED EARNINGS`, huge bold green amount `₹319`, and green pill chip `4 items`.
  4. **Customer Profile Card**:
     - Customer circular avatar, name (`Elena Rostova`), rating `★ 4.9`, and distance `2.4 km away`.
  5. **Order Items Breakdown**:
     - Quantity chips (`x2`, `x1`), title, category subtitle (`Fresh Produce`, `Dairy Alternative`, `Bakery`, `Pantry`), and prices (`Organic Avocados`, `Almond Milk 1L`, `Fresh Sourdough Bread`, `Local Honey 250g`).
  6. **Prep Time & Earnings Breakdown Card**:
     - Soft peach banner with stopwatch icon: `PREP TIME ESTIMATE 15 - 20 mins`.
     - `Earnings Breakdown`: Subtotal (`₹357`), Tax (`₹28`), Platform Fee (`-₹10`).
     - `NET EARNINGS`: `₹319` bold green highlight.
  7. **Dual Action Bottom Bar**:
     - `Reject` button: Opens bottom sheet with reason options (out of stock, full capacity, closing soon, etc.).
     - `Accept Order` button: Accepts order, moves to preparation phase, and seamlessly navigates to `OrderPreparedDetailScreen`.

---

## 8. Earnings & Payouts Workflow

### 8.1 Main Earnings Screen (`EarningsScreen`)
- **Screen File**: `lib/features/earnings/presentation/screens/earnings_screen.dart`
- **Route Name**: `AppRoutes.earnings` (`/earnings`)
- **Key Modules**:
  1. **Top Brand Green Header Bar**:
     - Drawer menu, centered gold `MetKart` title, notifications bell.
  2. **Total Balance Card**:
     - `Total Balance` in gold, `₹14,450.00` in bold green font, `+12.4% vs last month` pill badge, and `Withdraw Funds` button.
  3. **Monthly Breakdown Card**:
     - Bar chart breakdown of 4 weekly settlement cycles (`Week 1: ₹3,200`, `Week 2: ₹4,650`, `Week 3: ₹2,100`, `Week 4: ₹4,500`).
  4. **Pending Payouts Card**:
     - `Scheduled Deposit` (`₹4,250.00` for Nov 01 - 07) and `Hold Reserve` buffer (`₹1,445.00`).
  5. **Recent Transactions Card**:
     - Ledger records with color-coded credit/debit indicators (+₹742.00, +₹660.00, -₹5,000.00, +₹340.00, -₹45.00) and `Load More Transactions` link.
  6. **Bottom Navigation Bar**:
     - Integrated 5-tab bar with the `Earnings` tab active (index 3).

### 8.2 Withdrawal Details Screen (`WithdrawalDetailsScreen`)
- **Screen File**: `lib/features/earnings/presentation/screens/withdrawal_details_screen.dart`
- **Route Name**: `AppRoutes.withdrawalDetails` (`/withdrawal-details`)
- **Key Modules**:
  1. **Available Balance Card**: `Available Balance` (`₹4,250.00`) ready for withdrawal.
  2. **Withdrawal Amount Input & Quick Chips**: Custom amount field with quick selector chips (`₹500`, `₹1,000`, `₹2,500`, `Max All`).
  3. **Destination Account Card**: Displays selected bank (`Chase Checking •••• 8412`, Primary) with `Change` button opening account selector.
  4. **Withdraw Button**: Prompts bottom sheet confirmation and issues instant payout scheduling.

### 8.3 Select Bank Account Screen (`SelectBankAccountScreen`)
- **Screen File**: `lib/features/earnings/presentation/screens/select_bank_account_screen.dart`
- **Route Name**: `AppRoutes.selectBankAccount` (`/select-bank-account`)
- **Key Modules**:
  1. **Account Selector Cards**: Radio-selectable verified accounts (`Chase Checking •••• 8412`, `Wells Fargo Savings •••• 1234`).
  2. **+ Add New Account Button**: Direct entry point to add a new bank account.
  3. **Confirm Selection**: Returns selected bank details to the withdrawal screen.

### 8.4 Add Bank Account Screen (`AddBankAccountScreen`)
- **Screen File**: `lib/features/earnings/presentation/screens/add_bank_account_screen.dart`
- **Route Name**: `AppRoutes.addBankAccount` (`/add-bank-account`)
- **Key Modules**:
  1. **Bank Information Form**: Pre-filled realistic test data for Account Holder Name, Bank Name, Account Number, Confirm Account Number, and IFSC/Routing Code.
  2. **Live Input Validation**: Real-time error highlight if account numbers mismatch.
  3. **Link Bank Account Button**: Validates fields and navigates to the verification success screen.

### 8.5 Account Linked Success Screen (`AccountLinkedSuccessScreen`)
- **Screen File**: `lib/features/earnings/presentation/screens/account_linked_success_screen.dart`
- **Route Name**: `AppRoutes.accountLinkedSuccess` (`/account-linked-success`)
- **Key Modules**:
  1. **Pulsing Bank Verification Badge**: Bank icon in green gradient aura with verified checkmark badge.
  2. **Confirmation Summary**: Highlights bank name and masked account number (`•••• •••• •••• 9754`) with `Active` badge.
  3. **Done Button**: Directs the vendor back to the earnings and withdrawal hub.

---

## 9. UI Components & Design System

### Color Palette (`AppColors`)
- `AppColors.brandGreen`: `#247242` (Primary Eco Green)
- `AppColors.brandGreenDark`: `#1B5E39` (Buttons, headers, accents)
- `AppColors.brandGreenLight`: `#E8F5E9` (Icon background pills, tag badges)
- `AppColors.authTitleGold`: `#C79836` (Section title highlights)
- `AppColors.appBarTitleGold`: `#E0BA6D` (Header bar title text)
- `AppColors.authCreamBg`: `#F9F8F4` (Two-tone background base)

### Reusable Registration Widgets
- **`RegistrationHeaderBar`** (`lib/features/registration/presentation/widgets/registration_header_bar.dart`):
  Top green compact app bar with back button, screen title in gold, optional right widget or `Step X of Y` pill badge. Fixed at top while content scrolls underneath.
- **`RegistrationProgressBar`** (`lib/features/registration/presentation/widgets/registration_progress_bar.dart`):
  Smooth horizontal progress bar indicating step percentage completion.
- **`AnimatedSuccessCheckBadge`** (`lib/features/registration/presentation/widgets/animated_success_check_badge.dart`):
  Animated pulsing circular checkmark with golden decorative sparkle dots for registration success screens.
- **`AnimatedOnboardingTimeline`** (`lib/features/registration/presentation/widgets/animated_onboarding_timeline.dart`):
  Vertical timeline showing Application Submitted -> Verification -> Account Activation.
- **`StoreStatusToggle`** (`lib/core/widgets/store_status_toggle.dart`):
  Store availability switch matching the Shopkeeper Registration Step 4 style. Features a borderless soft mint container (`#F1F8F4`) with rounded corners (`12.0`), bold status text (`ONLINE` / `OFFLINE` in `#165330`), and a Material Switch (`activeThumbColor: AppColors.brandGreenDark`, `activeTrackColor: Color(0xFFA3D9B5)`). Used in `MainDashboardScreen` and `OrdersScreen`.

---

## 10. Developer & Agent Rules

1. **Zero Lint Errors**: Always run `flutter analyze` before completing tasks. Keep the repo warning-free.
2. **Compact App Bars Only**: All screens MUST use a short, compact app bar (via `RegistrationHeaderBar`, height `MediaQuery.of(context).padding.top + 58.0`). DO NOT use tall or oversized headers.
3. **Step Counts**: When updating a vendor flow, keep `totalSteps` in sync across:
   - `RegistrationController.totalSteps`
   - `RegistrationProgressBar(totalSteps: ...)`
   - `RegistrationHeaderBar(totalSteps: ...)`
4. **Agreement & Security Deposit Restrictions**:
   - The Digital Agreement step (`scrap_vendor_agreement_screen.dart`) and Franchise Security Deposit / Permanent KYC screens are **ONLY** applicable to **Scrap Vendor** (Franchise partner model).
   - **Mechanic, Shopkeeper, and Restaurant MUST NOT have an agreement page or security deposit screens**.
5. **Pre-filled Dummy Data for Testing**: Always pre-populate realistic mock data in text controllers, dropdowns, and file upload widgets so end-to-end flows can be instantly tested without requiring manual entry.
6. **Routing**:
   - Register route string constants in `AppRoutes` (`lib/routes/app_routes.dart`).
   - Register `GetPage` entries with appropriate transitions (`Transition.rightToLeftWithFade` or `Transition.fadeIn`).
7. **Lifecycle & Cleanliness**:
   - Always call `.dispose()` on all `TextEditingController` and `ScrollController` instances.
   - Use `AnnotatedRegion<SystemUiOverlayStyle>` for transparent, clean status bar integration.
8. **Consistency**:
   - Follow the established design patterns (card layout, radius of 16-24px, subtle shadows, `#E2E8F0` borders).
   - Form fields should have clear labels, hints, and input validation feedback (e.g. red borders and helper text for mismatches).
