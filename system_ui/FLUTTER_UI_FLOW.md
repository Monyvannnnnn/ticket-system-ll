# Flutter Android UI Flow Guide

Guide for building the Android UI in `system_ui/` to match the `user/` Rails ticket system.

## 1. Project Overview

- `admin/` (Rails 8): Manages events and tickets, owns `admin/storage/development.sqlite3`.
- `user/` (Rails 8): Shares `admin/storage/development.sqlite3` and handles event browsing and ticket purchases.
- `system_ui/` (Flutter, Android-only): Mobile frontend starting from `lib/main.dart` (`TicketSystemApp` and `HomeScreen`).

Note: `user/` currently renders HTML views only. You can build the Flutter UI with mock data first, then add JSON endpoints to `user/` when ready to connect live data.

## 2. Setup and Packages

Run on an Android emulator or connected Android device:

```bash
cd system_ui
flutter pub get
flutter run
```

Packages to add to `system_ui/pubspec.yaml` when needed:

- `http` — for calling Rails API endpoints
- `intl` — for formatting `event_date` and ticket `price`

When connecting to your local Rails server from an Android emulator:

1. Use `http://10.0.2.2:3000` instead of `http://localhost:3000`.
2. Add internet permission in `android/app/src/main/AndroidManifest.xml`:
   - `<uses-permission android:name="android.permission.INTERNET" />`
   - `android:usesCleartextTraffic="true"` inside `<application>` for local HTTP testing.

## 3. Target Folder Structure

Organize `system_ui/lib/` by responsibility:

```text
system_ui/lib/
├── main.dart
├── models/
│   ├── event.dart
│   ├── ticket.dart
│   └── purchase.dart
├── services/
│   └── api_service.dart
├── screens/
│   ├── events_screen.dart
│   └── event_detail_screen.dart
└── widgets/
    ├── event_card.dart
    └── ticket_card.dart
```

## 4. Data Models (from `user/db/schema.rb`)

Map your Dart models to the database tables:

| Model | Fields |
| --- | --- |
| `Event` | `id`, `title`, `description`, `eventDate`, `location`, `tickets` |
| `Ticket` | `id`, `eventId`, `name`, `description`, `price`, `stock` |
| `Purchase` | `id`, `ticketId`, `quantity`, `totalPrice` |

## 5. Step-by-Step UI Build Flow

### Step 1: Theme and App Shell (`lib/main.dart`)

- Keep `TicketSystemApp` as the root `MaterialApp`.
- Use `ColorScheme.fromSeed(seedColor: Colors.indigo)` with `useMaterial3: true`.
- Point `home:` to `EventsScreen()`.

### Step 2: Models and Mock Service (`models/` + `services/`)

- Create `Event`, `Ticket`, and `Purchase` classes with `fromJson` constructors.
- Start `ApiService` with hardcoded mock events and tickets so you can build and hot-reload every screen before modifying Rails.

### Step 3: Upcoming Events Screen (`screens/events_screen.dart`)

Maps to `user/events#index` (`user/app/views/events/index.html.erb`).

- `Scaffold` with `AppBar` titled `Upcoming Events`.
- Wrap content in `RefreshIndicator` for pull-to-refresh.
- Handle 4 UI states:
  1. Loading: centered `CircularProgressIndicator`
  2. Error: error message with a `Retry` button
  3. Empty: `No events available right now.`
  4. Data: `ListView.builder` rendering `EventCard` items
- Each `EventCard` displays `title`, `location`, and formatted `eventDate`.
- Tapping a card navigates with `Navigator.push` to `EventDetailScreen(eventId: event.id)`.

### Step 4: Event Detail and Tickets Screen (`screens/event_detail_screen.dart`)

Maps to `user/events#show` (`user/app/views/events/show.html.erb`).

- Top header displays `title`, `location`, formatted `eventDate`, and `description`.
- Section heading: `Available Tickets`.
- Render a list of `TicketCard` widgets:
  - Ticket `name`, `description`, and formatted `price`.
  - Stock status badge: `{stock} left` in green when `stock > 0`, or `Sold Out` in red when `0`.
  - When `stock > 0`, show a quantity stepper (`-` / `+` clamped between `1` and `ticket.stock`) and a `Buy` button.

### Step 5: Ticket Purchase Flow

Maps to `user/purchases#create` (`TicketPurchaseService`).

1. User taps `Buy` on a `TicketCard`.
2. Disable the `Buy` button and show a loading indicator to prevent duplicate taps.
3. Call `ApiService.purchaseTicket(ticketId, quantity)`.
4. On success: show a confirmation `SnackBar` (e.g. `Ticket purchased successfully!`) and refresh the event so `stock` updates immediately.
5. On error (e.g. `Not enough stock available`): show an error `SnackBar` and refresh the event stock.

### Step 6: Connect to Rails JSON API

Once the UI works with mock data:

1. Add JSON endpoints in `user/` (e.g. `GET /api/v1/events`, `GET /api/v1/events/:id` including tickets, and `POST /api/v1/purchases`).
2. Replace the mock methods in `ApiService` with `http` calls to `http://10.0.2.2:3000`.
3. Test the end-to-end flow on your Android emulator while running `bin/rails server` in `user/`.
