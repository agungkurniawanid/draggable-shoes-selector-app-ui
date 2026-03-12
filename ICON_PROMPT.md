# App Icon Generation Prompt

## Nama Aplikasi
**Shoe Selector**

---

## Prompt untuk AI Image Generator
*(Gunakan di Midjourney, Adobe Firefly, DALL·E 3, Stable Diffusion, dsb.)*

### Prompt Utama (English)
```
Minimal modern mobile app icon for a shoe shopping and selection app.
A sleek side-view sneaker silhouette centered on a clean rounded-square background.
Gradient background from deep navy blue (#1A1A2E) to vibrant orange (#FF5722).
Shoe rendered in clean white with subtle shadow, slightly tilted at 15 degrees.
Flat design with slight 3D depth. No text. No complex details.
Style: iOS/Android app icon, professional, bold, clean edges.
Format: 1024x1024 pixel, square, rounded corners.
```

### Prompt Alternatif — Versi Minimalis
```
Simple flat app icon, white running shoe on a bold orange-to-dark-blue gradient background,
rounded square shape, centered composition, strong shadow, modern minimal style,
no text, no background noise, vector-like clean art, 1024x1024
```

### Prompt Alternatif — Versi Premium/Luxury
```
Premium mobile app icon — isolated white sneaker shoe with glowing orange accent light,
floating on dark navy (#1A1A2E) rounded square background, soft neon glow effect,
ultra-clean minimal flat design, icon-safe margins, no text, 1024x1024, sharp edges
```

---

## Panduan Desain Ikon

### Palet Warna (konsisten dengan UI app)
| Elemen           | Nilai Warna       |
|------------------|-------------------|
| Background gelap | `#1A1A2E`         |
| Aksen utama      | `#FF5722` (orange)|
| Sepatu / objek   | `#FFFFFF` (white) |
| Bayangan         | `rgba(0,0,0,0.25)`|

### Spesifikasi Teknis
| Platform  | Ukuran Wajib                          |
|-----------|---------------------------------------|
| Android   | 48×48, 72×72, 96×96, 144×144, 192×192 dp + 512×512 Play Store |
| iOS       | 60×60, 76×76, 120×120, 152×152, 167×167, 180×180, 1024×1024 |
| Windows   | 16×16, 32×32, 48×48, 256×256          |
| macOS     | 16–1024 px (set ICNS)                 |

### Prinsip Desain
- **Keterbacaan**: Ikon harus jelas terbaca pada ukuran 48×48 px
- **Kontras tinggi**: Sepatu putih di atas background gelap
- **Margin aman**: Objek utama tidak menyentuh tepi (padding ~10–12%)
- **Tidak ada teks**: Teks tidak terbaca pada ukuran kecil
- **Rounded corners**: Sudut membulat sesuai standar Android (adaptif icon) dan iOS

---

## Tools yang Direkomendasikan
- **[Adobe Firefly](https://firefly.adobe.com)** — kualitas tinggi, cocok untuk ikon profesional
- **[Midjourney](https://midjourney.com)** — gaya artistik kuat, gunakan `--ar 1:1 --v 6`
- **[DALL·E 3](https://openai.com)** — konsisten dan mudah dikontrol via teks
- **[remove.bg](https://remove.bg)** — hapus background setelah generate jika diperlukan
- **[Figma](https://figma.com)** — edit & ekspor semua ukuran dari satu master 1024×1024

---

## Cara Menggunakan Icon di Flutter

Setelah icon siap (file `icon.png`, min 1024×1024):

### Opsi Cepat — `flutter_launcher_icons`
1. Tambahkan ke `pubspec.yaml`:
   ```yaml
   dev_dependencies:
     flutter_launcher_icons: ^0.14.1

   flutter_launcher_icons:
     android: true
     ios: true
     image_path: "assets/icon/icon.png"
     windows:
       generate: true
       image_path: "assets/icon/icon.png"
     macos:
       generate: true
       image_path: "assets/icon/icon.png"
   ```
2. Simpan icon ke `assets/icon/icon.png`
3. Jalankan:
   ```bash
   dart run flutter_launcher_icons
   ```

Perintah ini otomatis menghasilkan semua ukuran icon untuk semua platform.
