# Draggable Shoes Selector App UI

A Flutter UI project that demonstrates a modern, interactive Nike shoe catalog experience. Users long-press a shoe card from the collection panel at the bottom, drag it onto the hero display area, and see the full shoe preview update in real time — complete with color-matched animations, floating effects, and dynamic theming.

---

> **Bilingual documentation — English first, Bahasa Indonesia below.**

---

## Table of Contents

- [English Documentation](#english-documentation)
  - [Overview](#overview)
  - [System Flow](#system-flow)
  - [Features](#features)
  - [Project Structure](#project-structure)
  - [Tech Stack](#tech-stack)
  - [Getting Started](#getting-started)
- [Dokumentasi Bahasa Indonesia](#dokumentasi-bahasa-indonesia)
  - [Gambaran Umum](#gambaran-umum)
  - [Alur Sistem](#alur-sistem)
  - [Fitur-Fitur](#fitur-fitur)
  - [Struktur Proyek](#struktur-proyek)
  - [Tech Stack (ID)](#tech-stack-id)
  - [Cara Menjalankan](#cara-menjalankan)

---

# English Documentation

## Overview

Draggable Shoes Selector is a **UI/UX showcase** built with Flutter. It presents a Nike shoe collection where the primary interaction is drag-and-drop: the user picks up a shoe from a bottom collection strip and drops it onto the large hero card to preview it. Every visual element — glow color, border tint, price tag color — dynamically adapts to the selected shoe's unique accent color, creating an immersive themed experience without any external state management library.

---

## System Flow

```
App Launch
    │
    ▼
MyApp (MaterialApp)
    │  Light theme, background Color(0xFFF5F5FA)
    ▼
MainScreen (StatefulWidget)
    │  Holds: Sepatu? selectedShoe
    │
    ├──► MyAppBar          ← Static header (Nike logo, menu, cart)
    │
    ├──► MainCard          ← Hero display area
    │        │
    │        ├─ AnimatedContainer  (border + shadow shift on shoe change)
    │        ├─ AnimatedBuilder    (floating shoe animation — up/down)
    │        ├─ AnimatedBuilder    (background radial glow pulse)
    │        ├─ DragTarget<Sepatu> (accepts dropped shoe object)
    │        ├─ AnimatedScale      (scale-up feedback when drag hovers)
    │        ├─ AnimatedSwitcher   (name/price fade-swap on selection)
    │        └─ Drop hint pill     (visible only when no shoe selected)
    │
    └──► CardSaya          ← Bottom collection strip
             │
             └─ ListView (horizontal, scrollable)
                    │
                    └─ _ShoeCard (per shoe)
                             │
                             ├─ AnimatedContainer (selected highlight)
                             └─ LongPressDraggable<Sepatu>
                                      │
                                      ├─ child         → normal card
                                      ├─ childWhenDragging → faded card (0.25 opacity)
                                      └─ feedback      → floating ghost card
                                               │
                                               ▼
                                        Dropped on MainCard
                                               │
                                        onAccept → setState()
                                               │
                                        selectedShoe updates
                                               │
                                        Entire UI re-themes
```

**State is managed purely with `setState` in `MainScreen`.** When a shoe is dropped successfully, `selectedShoe` is set, and both `MainCard` and `CardSaya` rebuild with the new shoe's data and accent color.

---

## Features

Features are listed **from most important to least important**.

---

### 1. Drag-and-Drop Shoe Selection *(Core Feature)*

The central mechanic of the app. Each shoe card in the bottom strip is wrapped in a `LongPressDraggable<Sepatu>`. The hero area is a `DragTarget<Sepatu>`. The full `Sepatu` model object is passed as drag data — no string IDs, no indexes.

**How it works:**
- User **long-presses** a shoe card in the collection → drag begins
- A semi-transparent **ghost card** (feedback widget) follows the user's finger/cursor
- The original card fades to **25% opacity** to indicate it is being moved
- User **drags up** to the hero display card and releases
- `DragTarget.onAcceptWithDetails` fires → `onAccept(details.data)` is called → `setState` updates `selectedShoe`
- The entire UI reflects the new selection immediately

**Relevant files:**
- `lib/components/card.dart` — `LongPressDraggable<Sepatu>` inside `_ShoeCard`
- `lib/components/main_card.dart` — `DragTarget<Sepatu>` inside `MainCard`
- `lib/screens/main_screen.dart` — `onAccept: (shoe) => setState(() => selectedShoe = shoe)`

---

### 2. Hero Card with Floating & Glow Animations

The main display card is a 280 px tall white rounded card (border-radius 28). It continuously runs two independent animations via `TickerProviderStateMixin`:

| Animation | Controller | Duration | Effect |
|---|---|---|---|
| Float | `_floatController` | 2500 ms | Shoe image translates ±6 px vertically (loop reverse) |
| Glow pulse | `_glowController` | 1800 ms | Background radial gradient scales between 0.85× and 1.0× |

Both animations start immediately on `initState` and loop forever. When a shoe hovers over the drop target, `AnimatedScale` briefly scales the shoe image up to **1.08×** to provide drop feedback.

**Relevant file:** `lib/components/main_card.dart`

---

### 3. Dynamic Accent Color Theming

Every `Sepatu` object carries an `accentColor`. When a shoe is selected, this color propagates across **all visual elements** of the hero card:

- **Card border** — `accentColor.withValues(alpha: 0.25)`
- **Card box shadow / glow** — `accentColor.withValues(alpha: 0.18)`
- **Radial glow behind shoe** — `accentColor.withValues(alpha: 0.18 → 0.0)`
- **Price tag background** — `accentColor.withValues(alpha: 0.15)`
- **Price tag border** — `accentColor.withValues(alpha: 0.45)`
- **Price tag text** — full `accentColor`

All transitions are handled by `AnimatedContainer` with a 400 ms `Curves.easeOut` curve, so color shifts are smooth, not instant.

**Shoe accent colors:**

| Shoe | Color |
|---|---|
| Air Max Verde | `Color(0xFF4CAF50)` — Green |
| Air Force 1 | `Color(0xFF2196F3)` — Blue |
| React Element | `Color(0xFFE91E63)` — Pink |
| Zoom Pegasus | `Color(0xFFFF9800)` — Orange |
| Air Jordan | `Color(0xFFFFEB3B)` — Yellow |

**Relevant files:** `lib/models/sandal.dart`, `lib/components/main_card.dart`

---

### 4. Animated Transitions on Selection Change

When `selectedShoe` changes, Flutter's built-in animation widgets handle smooth visual transitions:

- **`AnimatedContainer` (hero card)** — border color, shadow color interpolate over 400 ms
- **`AnimatedSwitcher` (info row)** — the shoe name and price tag cross-fade when the `ValueKey(_nama)` changes
- **`AnimatedContainer` (shoe card in collection)** — background color and border animate over 250 ms when a card's selected state changes

No explicit `AnimationController` is required for these — Flutter handles interpolation automatically.

---

### 5. Collection Panel (Bottom Sheet Style)

The bottom section (`CardSaya`) is a rounded-top container styled to look like a bottom sheet:

- Background: `Color(0xFFEEEEF5)`
- Top corners: `Radius.circular(32)`
- Top drag handle: a 36×4 px pill shape in `Colors.black12`
- Header row: "Our Collection" title on the left, item count (`N items`) on the right
- Content: horizontal `ListView.builder` (height 132 px) with padding

Cards are 108 px wide with 5 px horizontal margins. The list is freely scrollable horizontally.

**Relevant file:** `lib/components/card.dart`

---

### 6. Shoe Information Display (Name + Price Tag)

Below the hero card, an `AnimatedSwitcher` row displays:

- **Left column** — shoe name (20 px, `FontWeight.w700`, color `Color(0xFF1A1A2E)`) and subtitle "Nike Original · Limited Edition" (11 px, `Colors.black45`)
- **Right column** — a pill-shaped price tag whose background, border, and text color all come from the current `accentColor`

Default values when no shoe is selected: name = "Air Force 1", price = "Rp 1.499.000", accent = `Color(0xFFFF5722)`.

---

### 7. Drop Hint Indicator

When `selectedShoe == null` (app just launched, nothing dragged yet), a small pill label appears at the bottom of the hero card:

```
[ touch icon ]  Drop shoe here to preview
```

It has a semi-transparent dark background and a thin `Colors.black12` border. It disappears automatically the moment any shoe is dropped (because `selectedShoe` becomes non-null and the `if` condition is no longer satisfied). No animation needed — it just un-renders.

**Relevant file:** `lib/components/main_card.dart` — `if (widget.selectedShoe == null)` block

---

### 8. Selected State Highlight in Collection

Each `_ShoeCard` receives an `isSelected` boolean (compared by `foto` filename). When selected:

- Background shifts from `Colors.white` to `accentColor.withValues(alpha: 0.12)`
- Border appears: `accentColor.withValues(alpha: 0.55)`, 1.5 px
- Shadow changes to a colored glow: `accentColor.withValues(alpha: 0.2)`, blur 12, offset (0, 4)

All changes are wrapped in `AnimatedContainer` (250 ms), so the card visually "lights up" smoothly.

---

### 9. Drag Feedback (Ghost Card)

While a shoe is being dragged, the `LongPressDraggable.feedback` widget renders a floating ghost card:

- 100×100 px container
- Rounded corners (radius 20)
- Translucent accent-colored background and border
- Colored glow box shadow (blur 24)
- Shoe image centered inside (78×78 px)

The original card simultaneously fades to `Opacity(opacity: 0.25)` via `childWhenDragging`. This two-part visual makes it clear which item is in motion and where it came from.

---

### 10. NIKE Watermark on Hero Card

Inside the hero card, a large "NIKE" text (130 px, `FontWeight.w900`) is rendered behind the shoe image:

- Color: `Colors.black.withValues(alpha: 0.07)` — barely visible
- Rotated: `-0.3` radians (slightly counter-clockwise)
- Letter spacing: 18 px

This adds depth and brand identity to the hero area without cluttering the layout.

---

### 11. System UI Styling (Transparent Bars)

`MainScreen` wraps the entire `Scaffold` in an `AnnotatedRegion<SystemUiOverlayStyle>` with:

- Status bar: transparent background, dark icons
- Navigation bar: transparent background, dark icons
- No divider

This ensures the app visually extends edge-to-edge without any colored system chrome breaking the design.

**Relevant file:** `lib/screens/main_screen.dart`

---

### 12. App Bar (Header)

`MyAppBar` is a `StatelessWidget` with no interactivity — purely decorative/structural:

- **Menu button** (left) — grid icon, background `Color(0xFFEEEEF5)`, dark icon
- **Nike logo** (center) — `nike_icon_mark.png`, 64 px wide, colored black
- **Cart button** (right) — shopping bag icon, background `Color(0xFFFF5722)`, white icon
- Below the row: "Nike Collection" label (tracking 2, semi-bold) and "Select Your\nPerfect Pair" heading (28 px, `FontWeight.w800`)

Buttons are non-functional in this UI prototype.

---

## Project Structure

```
lib/
├── main.dart                          # App entry point, MaterialApp config
├── screens/
│   └── main_screen.dart               # Root screen, holds selectedShoe state
├── components/
│   ├── appbar.dart                    # MyAppBar — header widget
│   ├── main_card.dart                 # MainCard — hero DragTarget + animations
│   └── card.dart                     # CardSaya + _ShoeCard — collection + Draggable
├── models/
│   └── sandal.dart                    # Sepatu model + static data list
└── functions/
    └── toolbar_system.dart            # SystemBarUtils (unused, superseded by AnnotatedRegion)

assets/
├── nike_icon_mark.png
├── Green 1.png
├── nike main.png
├── Shoe 1.png
├── toppng.png
└── Yellow Shoe.png
```

---

## Tech Stack

| Technology | Version | Purpose |
|---|---|---|
| Flutter | SDK ^3.8.0 | UI framework |
| Dart | — | Language |
| `google_fonts` | ^6.2.1 | Poppins font family |
| `cupertino_icons` | ^1.0.8 | Icon set |
| `flutter_lints` | ^5.0.0 | Static analysis / linting |

No external state management package is used. All state is local `setState` on `MainScreen`.

---

## Getting Started

**Prerequisites:** Flutter SDK ^3.8.0 installed and configured.

```bash
# Clone the repository
git clone https://github.com/your-username/draggable-shoes-selector-app-ui.git
cd draggable-shoes-selector-app-ui

# Install dependencies
flutter pub get

# Run on a connected device or emulator
flutter run
```

Supported platforms: Android, iOS, Web, Windows, macOS, Linux.

---
---

# Dokumentasi Bahasa Indonesia

## Gambaran Umum

Draggable Shoes Selector adalah sebuah **proyek showcase UI/UX** yang dibangun dengan Flutter. Aplikasi ini menampilkan koleksi sepatu Nike di mana interaksi utamanya adalah drag-and-drop: pengguna mengambil sepatu dari panel koleksi di bagian bawah layar dan menjatuhkannya ke kartu hero besar di atas untuk melihat preview-nya. Setiap elemen visual — warna glow, tint border, warna label harga — secara dinamis menyesuaikan diri dengan accent color unik dari sepatu yang dipilih, menciptakan pengalaman tema yang imersif tanpa library state management eksternal apapun.

---

## Alur Sistem

```
Aplikasi Dibuka
    │
    ▼
MyApp (MaterialApp)
    │  Tema terang, background Color(0xFFF5F5FA)
    ▼
MainScreen (StatefulWidget)
    │  Menyimpan: Sepatu? selectedShoe
    │
    ├──► MyAppBar          ← Header statis (logo Nike, menu, keranjang)
    │
    ├──► MainCard          ← Area tampilan hero
    │        │
    │        ├─ AnimatedContainer  (border + shadow berubah saat sepatu berganti)
    │        ├─ AnimatedBuilder    (animasi sepatu mengambang — naik/turun)
    │        ├─ AnimatedBuilder    (pulsa radial glow di latar belakang)
    │        ├─ DragTarget<Sepatu> (menerima objek sepatu yang dijatuhkan)
    │        ├─ AnimatedScale      (scale naik saat drag melayang di atas target)
    │        ├─ AnimatedSwitcher   (nama/harga fade-swap saat pilihan berubah)
    │        └─ Pill petunjuk drop (hanya tampil jika belum ada sepatu terpilih)
    │
    └──► CardSaya          ← Strip koleksi bawah
             │
             └─ ListView (horizontal, bisa discroll)
                    │
                    └─ _ShoeCard (per sepatu)
                             │
                             ├─ AnimatedContainer (highlight saat terpilih)
                             └─ LongPressDraggable<Sepatu>
                                      │
                                      ├─ child         → kartu normal
                                      ├─ childWhenDragging → kartu memudar (opacity 0.25)
                                      └─ feedback      → kartu ghost melayang
                                               │
                                               ▼
                                        Dijatuhkan ke MainCard
                                               │
                                        onAccept → setState()
                                               │
                                        selectedShoe diperbarui
                                               │
                                        Seluruh UI berganti tema
```

**State dikelola murni dengan `setState` di `MainScreen`.** Ketika sepatu berhasil dijatuhkan, `selectedShoe` diset, dan baik `MainCard` maupun `CardSaya` dibangun ulang dengan data dan accent color sepatu baru.

---

## Fitur-Fitur

Fitur-fitur diurutkan **dari yang paling penting hingga yang paling tidak penting**.

---

### 1. Pemilihan Sepatu dengan Drag-and-Drop *(Fitur Utama)*

Mekanik inti dari aplikasi ini. Setiap kartu sepatu pada strip bawah dibungkus dengan `LongPressDraggable<Sepatu>`. Area hero adalah `DragTarget<Sepatu>`. Objek model `Sepatu` secara lengkap dijadikan data drag — bukan string ID atau index.

**Cara kerjanya:**
- Pengguna **menekan lama** kartu sepatu di koleksi → drag dimulai
- **Kartu ghost** semi-transparan (widget feedback) mengikuti jari/kursor pengguna
- Kartu asli memudar ke **opacity 25%** sebagai penanda bahwa item sedang dipindah
- Pengguna **menyeret ke atas** menuju kartu hero dan melepaskannya
- `DragTarget.onAcceptWithDetails` dipanggil → `onAccept(details.data)` dieksekusi → `setState` memperbarui `selectedShoe`
- Seluruh UI langsung mencerminkan pilihan baru

**File yang relevan:**
- `lib/components/card.dart` — `LongPressDraggable<Sepatu>` di dalam `_ShoeCard`
- `lib/components/main_card.dart` — `DragTarget<Sepatu>` di dalam `MainCard`
- `lib/screens/main_screen.dart` — `onAccept: (shoe) => setState(() => selectedShoe = shoe)`

---

### 2. Kartu Hero dengan Animasi Mengambang & Glow

Kartu tampilan utama adalah kartu putih setinggi 280 px dengan sudut membulat (border-radius 28). Kartu ini menjalankan dua animasi independen secara terus-menerus melalui `TickerProviderStateMixin`:

| Animasi | Controller | Durasi | Efek |
|---|---|---|---|
| Mengambang | `_floatController` | 2500 ms | Gambar sepatu ditranslasi ±6 px secara vertikal (loop balik) |
| Pulsa glow | `_glowController` | 1800 ms | Radial gradient di latar skala antara 0.85× dan 1.0× |

Kedua animasi langsung dimulai di `initState` dan berulang selamanya. Saat sepatu diarahkan ke drop target, `AnimatedScale` secara sementara memperbesar gambar sepatu hingga **1.08×** sebagai feedback drop.

**File yang relevan:** `lib/components/main_card.dart`

---

### 3. Dynamic Accent Color Theming (Tema Warna Dinamis)

Setiap objek `Sepatu` memiliki `accentColor`. Ketika sebuah sepatu dipilih, warna ini menyebar ke **semua elemen visual** kartu hero:

- **Border kartu** — `accentColor.withValues(alpha: 0.25)`
- **Box shadow / glow kartu** — `accentColor.withValues(alpha: 0.18)`
- **Radial glow di belakang sepatu** — `accentColor.withValues(alpha: 0.18 → 0.0)`
- **Background label harga** — `accentColor.withValues(alpha: 0.15)`
- **Border label harga** — `accentColor.withValues(alpha: 0.45)`
- **Teks label harga** — `accentColor` penuh

Semua transisi ditangani oleh `AnimatedContainer` dengan kurva `Curves.easeOut` selama 400 ms, sehingga pergeseran warna terasa halus, bukan seketika.

**Accent color per sepatu:**

| Sepatu | Warna |
|---|---|
| Air Max Verde | `Color(0xFF4CAF50)` — Hijau |
| Air Force 1 | `Color(0xFF2196F3)` — Biru |
| React Element | `Color(0xFFE91E63)` — Pink |
| Zoom Pegasus | `Color(0xFFFF9800)` — Oranye |
| Air Jordan | `Color(0xFFFFEB3B)` — Kuning |

**File yang relevan:** `lib/models/sandal.dart`, `lib/components/main_card.dart`

---

### 4. Transisi Animasi Saat Pilihan Berubah

Ketika `selectedShoe` berubah, widget animasi bawaan Flutter menangani transisi visual yang halus:

- **`AnimatedContainer` (kartu hero)** — warna border dan shadow berinterpolasi selama 400 ms
- **`AnimatedSwitcher` (baris info)** — nama sepatu dan label harga cross-fade saat `ValueKey(_nama)` berubah
- **`AnimatedContainer` (kartu sepatu di koleksi)** — warna background dan border beranimasi selama 250 ms saat status terpilih berubah

Tidak perlu `AnimationController` eksplisit untuk ini — Flutter menangani interpolasi secara otomatis.

---

### 5. Panel Koleksi (Gaya Bottom Sheet)

Bagian bawah (`CardSaya`) adalah container sudut-atas melengkung yang dirancang menyerupai bottom sheet:

- Background: `Color(0xFFEEEEF5)`
- Sudut atas: `Radius.circular(32)`
- Handle atas: bentuk pil 36×4 px berwarna `Colors.black12`
- Baris header: judul "Our Collection" di kiri, jumlah item (`N items`) di kanan
- Konten: `ListView.builder` horizontal (tinggi 132 px) dengan padding

Kartu berukuran 108 px lebar dengan margin horizontal 5 px. List bisa discroll bebas secara horizontal.

**File yang relevan:** `lib/components/card.dart`

---

### 6. Tampilan Informasi Sepatu (Nama + Label Harga)

Di bawah kartu hero, baris `AnimatedSwitcher` menampilkan:

- **Kolom kiri** — nama sepatu (20 px, `FontWeight.w700`, warna `Color(0xFF1A1A2E)`) dan subjudul "Nike Original · Limited Edition" (11 px, `Colors.black45`)
- **Kolom kanan** — label harga berbentuk pil yang background, border, dan warna teksnya semuanya berasal dari `accentColor` saat ini

Nilai default saat tidak ada sepatu terpilih: nama = "Air Force 1", harga = "Rp 1.499.000", accent = `Color(0xFFFF5722)`.

---

### 7. Indikator Petunjuk Drop

Saat `selectedShoe == null` (aplikasi baru dibuka, belum ada yang di-drag), sebuah label pil kecil muncul di bagian bawah kartu hero:

```
[ ikon sentuh ]  Drop shoe here to preview
```

Label ini memiliki background gelap semi-transparan dan border tipis `Colors.black12`. Label ini menghilang otomatis begitu sepatu mana pun dijatuhkan (karena `selectedShoe` menjadi tidak-null dan kondisi `if` tidak lagi terpenuhi). Tidak perlu animasi — langsung tidak dirender.

**File yang relevan:** `lib/components/main_card.dart` — blok `if (widget.selectedShoe == null)`

---

### 8. Highlight Status Terpilih di Koleksi

Setiap `_ShoeCard` menerima boolean `isSelected` (dibandingkan berdasarkan nama file `foto`). Saat terpilih:

- Background bergeser dari `Colors.white` ke `accentColor.withValues(alpha: 0.12)`
- Border muncul: `accentColor.withValues(alpha: 0.55)`, lebar 1.5 px
- Shadow berubah menjadi colored glow: `accentColor.withValues(alpha: 0.2)`, blur 12, offset (0, 4)

Semua perubahan dibungkus dalam `AnimatedContainer` (250 ms), sehingga kartu secara visual "menyala" dengan halus.

---

### 9. Feedback Drag (Kartu Ghost)

Saat sepatu sedang di-drag, widget `LongPressDraggable.feedback` merender kartu ghost melayang:

- Container berukuran 100×100 px
- Sudut membulat (radius 20)
- Background dan border transparan berwarna accent
- Box shadow glow berwarna (blur 24)
- Gambar sepatu di tengah (78×78 px)

Kartu asli secara bersamaan memudar ke `Opacity(opacity: 0.25)` melalui `childWhenDragging`. Visual dua bagian ini memperjelas item mana yang sedang bergerak dan dari mana asalnya.

---

### 10. Watermark NIKE pada Kartu Hero

Di dalam kartu hero, teks besar "NIKE" (130 px, `FontWeight.w900`) dirender di belakang gambar sepatu:

- Warna: `Colors.black.withValues(alpha: 0.07)` — nyaris tidak terlihat
- Diputar: `-0.3` radian (sedikit berlawanan arah jarum jam)
- Letter spacing: 18 px

Ini menambah kedalaman dan identitas brand pada area hero tanpa mengacaukan tata letak.

---

### 11. Styling System UI (Status Bar Transparan)

`MainScreen` membungkus seluruh `Scaffold` dalam `AnnotatedRegion<SystemUiOverlayStyle>` dengan pengaturan:

- Status bar: background transparan, ikon gelap
- Navigation bar: background transparan, ikon gelap
- Tanpa divider

Ini memastikan aplikasi secara visual meluas dari tepi ke tepi tanpa chrome sistem berwarna yang merusak desain.

**File yang relevan:** `lib/screens/main_screen.dart`

---

### 12. App Bar (Header)

`MyAppBar` adalah `StatelessWidget` tanpa interaktivitas — murni dekoratif/struktural:

- **Tombol menu** (kiri) — ikon grid, background `Color(0xFFEEEEF5)`, ikon gelap
- **Logo Nike** (tengah) — `nike_icon_mark.png`, lebar 64 px, berwarna hitam
- **Tombol keranjang** (kanan) — ikon shopping bag, background `Color(0xFFFF5722)`, ikon putih
- Di bawah baris: label "Nike Collection" (tracking 2, semi-bold) dan heading "Select Your\nPerfect Pair" (28 px, `FontWeight.w800`)

Tombol-tombol tidak berfungsi pada prototipe UI ini.

---

## Struktur Proyek

```
lib/
├── main.dart                          # Entry point aplikasi, konfigurasi MaterialApp
├── screens/
│   └── main_screen.dart               # Screen utama, menyimpan state selectedShoe
├── components/
│   ├── appbar.dart                    # MyAppBar — widget header
│   ├── main_card.dart                 # MainCard — DragTarget hero + animasi
│   └── card.dart                     # CardSaya + _ShoeCard — koleksi + Draggable
├── models/
│   └── sandal.dart                    # Model Sepatu + daftar data statis
└── functions/
    └── toolbar_system.dart            # SystemBarUtils (tidak digunakan, digantikan AnnotatedRegion)

assets/
├── nike_icon_mark.png
├── Green 1.png
├── nike main.png
├── Shoe 1.png
├── toppng.png
└── Yellow Shoe.png
```

---

## Tech Stack (ID)

| Teknologi | Versi | Kegunaan |
|---|---|---|
| Flutter | SDK ^3.8.0 | Framework UI |
| Dart | — | Bahasa pemrograman |
| `google_fonts` | ^6.2.1 | Keluarga font Poppins |
| `cupertino_icons` | ^1.0.8 | Set ikon |
| `flutter_lints` | ^5.0.0 | Analisis statis / linting |

Tidak ada library state management eksternal yang digunakan. Semua state bersifat lokal `setState` di `MainScreen`.

---

## Cara Menjalankan

**Prasyarat:** Flutter SDK ^3.8.0 sudah terpasang dan dikonfigurasi.

```bash
# Clone repositori
git clone https://github.com/your-username/draggable-shoes-selector-app-ui.git
cd draggable-shoes-selector-app-ui

# Pasang dependensi
flutter pub get

# Jalankan di perangkat atau emulator yang terhubung
flutter run
```

Platform yang didukung: Android, iOS, Web, Windows, macOS, Linux.
