<div align="center">

![David's Sling & Iron Dome — DCS World 2.9+ Hybrid Air Defense Pack](docs/images/hero_banner.png)

# David's Sling & Iron Dome — Hybrid All-in-One IADS & ABM Pack

[![DCS World](https://img.shields.io/badge/DCS%20World-2.9%2B%20Compatible-0A84FF?style=for-the-badge)](https://www.digitalcombatsimulator.com/)
[![Version](https://img.shields.io/badge/Version-1.0.0%20Hybrid-F5A623?style=for-the-badge)](https://github.com/AsilTurq/David-Sling-Iron-Dome/releases/tag/v1.0.0)
[![Single Folder](https://img.shields.io/badge/Install-Single%20Folder%20All--in--One-2ECC71?style=for-the-badge)](#-installation)
[![ABM Ready](https://img.shields.io/badge/ABM%20%2F%20C--RAM-ATACMS%20%26%20MLRS%20Ready-9B59B6?style=for-the-badge)](#-ballistic-missile-atacms--c-ram-setup)
[![Credits](https://img.shields.io/badge/Attribution-Full%20Credits-E74C3C?style=for-the-badge)](CREDITS.md)

### ⬇️ [Download Full All-in-One Release (v1.0.0)](https://github.com/AsilTurq/David-Sling-Iron-Dome/releases/tag/v1.0.0)

### 🌐 Language / Dil Seçimi
**[🇬🇧 English Documentation](#-english-documentation)** &nbsp;•&nbsp; **[🇹🇷 Türkçe Dokümantasyon](#-türkçe-dokümantasyon)** &nbsp;•&nbsp; **[📜 Credits & Attribution](CREDITS.md)** &nbsp;•&nbsp; **[📝 Changelog](CHANGELOG.md)**

</div>

---

<div align="center">

![Iron Dome & EL/M-2084 Showcase — DCS World 2.9+](docs/images/iron_dome_showcase.jpg)

</div>

---

# 🇬🇧 English Documentation

## Overview

**David's Sling & Iron Dome — Hybrid All-in-One Pack (`v1.0.0`)** is a **single-folder**, zero-conflict **DCS World 2.9+** Integrated Air Defense System (IADS) and Anti-Ballistic Missile (ABM / C-RAM) compilation curated, fixed, and unified by **[AsilTurq](https://github.com/AsilTurq)**.

Instead of juggling conflicting `Iron Dome`, `HighDigitSAMs`, `SAMSitesAssetPack`, and `SAMPack_S-300_Series` folders, everything runs cleanly out of **ONE folder** (`Mods\tech\David_Sling_Iron_Dome`):

- **Upgraded DCS 2.9+ ABM & C-RAM Core:** **David's Sling (`Stunner` 60 km ABM)**, **Iron Dome (`Tamir` spiral-free physics, recalibrated `.EDM` camera box, authentic `Tamir.wav` audio)**, **4-Mode `EL/M-2084 MMR` Radar Suite (`90 km` alt / `89°` elev)**, Unified & Legacy C2, and **Interceptable MLRS Rocket Targets** (`Grad`, `Uragan`, `Smerch`) — all countries/coalitions unlocked, optional CP.
- **Complete HighDigitSAMs Ultimate Compilation Integrated:** **S-400 Triumf**, **S-300PT / PS / PMU1 / PMU2 / V / VM / V4**, **SAMP/T (Aster-30 Blk 1 / 1NT)**, **Pantsir-SM**, **SA-17 Buk M1-2**, **SA-2 / HQ-2 / SA-3**, **Strela-2 / 2M / 3**, **Polyana-D4M1**, **34Ya6E Gazetchik-E**, **4 EWRs** (`1L119`, `55G6U`, `P-37`, `Generic`), and **ERO Static Bunkers, Revetments & SAM Site Objects** — verified with `632/632` DCS `lua.dll` compiler checks (`0` errors, `0` duplicate sensors).

> **Full Transparency & Credits:** All original 3D `.EDM` models, PBR textures, liveries, and custom audio belong to **IDF Mods Project**, the **HighDigitSAMs Team**, **SAM Sites Asset Pack**, **ERO**, and community contributors. Read **[CREDITS.md](CREDITS.md)** for the full asset-by-asset attribution table.

---

## Layered Defense & ABM Architecture

![Layered Air Defense & ABM Engagement Envelope](docs/images/defense_diagram.png)

---

## Key Upgrades for DCS World 2.9+ (`v1.0.0`)

| System | DCS 2.9+ Fixes & Upgrades |
| :--- | :--- |
| **David's Sling (`Stunner`)** | • Fixed `Name = Stunner` nil variable bug & corrected `wsType_AA_Missile` → `wsType_SA_Missile`<br>• Upgraded ABM ceiling to **`60 km`** (`H_max = 60,000 m`) and minimum range to **`1 km`** → reliably intercepts **ATACMS (50 km apogee)** & **Scud-B** without terminal dive dead-zones<br>• Active RF fire-and-forget ABM seeker (`Escort = 0, Head_Type = 2`), critically damped autopilot (`K0 = 32.0, K1 = 7.2`), `7 m` anti-tunneling proximity margin at Mach 7.5<br>• Fixed `dirt_pos` 4-element typo, unlocked all countries, 4 guidance channels, optional CP |
| **Iron Dome (`Tamir`)** | • Stabilized spiral-free DCS 2.9+ flight physics (`Alfa_max = 0.65`, `K0 = 36.0, K1 = 7.8`, 2-stage motor, 60G)<br>• Active RF seeker (`Escort = 0, Head_Type = 2`), **`20 km`** terminal ABM/C-RAM ceiling, 4 guidance channels<br>• Includes **recalibrated `IRON_DOME_LN.EDM`** (fixes far/off-center F2 & Mission Editor camera)<br>• Includes authentic **`Tamir.wav`** launch audio with clean, duplicate-free sounders |
| **EL/M-2084 MMR (4 Modes)** | • Raised altitude ceiling from `30.5 km` → **`90 km`** and elevation to **`89°`** across all 4 radar modes (eliminates overhead cone-of-silence against diving ballistic missiles)<br>• Fixed invalid `{1, 2}` / `{2, 1}` channel tables → **`4`** channels, lowered `reflection_limit` to **`0.001`**, `0.5 s` reaction time, all countries unlocked |
| **MLRS Target Pack** | • DCS 2.9+ fixed **BM-21 Grad (122 mm)**, **BM-27 Uragan (220 mm)**, and **9A52 Smerch (300 mm)** artillery units (`simple_warhead` caliber fix, `9m55` model fix, `GT_t.IR_COEFFS_BODY` fix) coded as interceptable rockets for live C-RAM testing |
| **All-in-One IADS Integration** | • Unified **HighDigitSAMs Ultimate Compilation** (`S-400`, `S-300` series, `SAMP/T`, `Pantsir-SM`, `SA-17`, `SA-2/3/HQ-2`, `EWRs`, `ERO` bunkers/revetments) + upgraded IDF ABM pack into **one single `entry.lua` and `sensors.lua`** with zero duplicate IDs (`632/632` Lua files verified by DCS `lua.dll`) |

---

## 📋 Unit Roster

### 1. David's Sling & Iron Dome ABM / C-RAM Suite (`Ground -> Air Defence`)

| DCS Unit Type | Display Name | Role | Range / Ceiling | Channels / Ammo |
| :--- | :--- | :--- | :--- | :--- |
| `IRON_DOME_LN` | Iron Dome LN | Tier-1 C-RAM / Terminal ABM / SAM | `0.5 – 25 km` / `20 km` | 4 ch / 20× Tamir |
| `DAVID_SLING_LN` | SAM IDF David's Sling LN | Tier-2 ABM / Long-Range SAM | `1 – 300 km` / `60 km` | 4 ch / 12× Stunner |
| `ELM2084_MMR_AD_RT` | SAM IDF EL/M-2084 STR (Rotating Mode) | 360° Air Defence & ABM Radar | `475 km` / `90 km` (`89°`) | 4 ch |
| `ELM2084_MMR_AD_SC` | SAM IDF EL/M-2084 STR (Sector Mode) | 130° Long-Range Sector Radar | `650 km` / `90 km` (`89°`) | 4 ch |
| `ELM2084_MMR_WLR` | SAM IDF EL/M-2084 WLR (C-RAM & ABM Mode) | 130° Weapon Locating / C-RAM Radar | `160 km` / `90 km` (`89°`) | 4 ch |
| `ELM2048_MMR` | Iron Dome ELM-2048 MMR | Legacy 360° MMR *(Backward Compat.)* | `412 km` / `90 km` (`89°`) | 4 ch |
| `Iron_Dome_David_Sling_CP` | SAM IDF Iron Dome / David's Sling C2 | Unified Battle Management C2 *(Optional)* | `750 km` link | Datalink / EPLRS |
| `IRON_DOME_CP` | Iron Dome CP | Legacy Iron Dome BMC *(Backward Compat.)* | `412 km` link | Datalink / EPLRS |

### 2. Interceptable MLRS C-RAM Targets (`Ground -> Artillery`)

| DCS Unit Type | Display Name | Rocket | Range |
| :--- | :--- | :--- | :--- |
| `I9K51_GRAD` | (IDF Mods Project) BM-21 Grad 122mm | `I9M22U` (122 mm HE) | `4 – 21 km` |
| `I9K57_URAGAN` | (IDF Mods Project) Uragan BM-27 220mm | `I9M27F` (220 mm HE) | `11.5 – 35.8 km` |
| `I9K58_SMERCH` | (IDF Mods Project) 9A52 Smerch CM 300mm | `I9M55F` (300 mm CM-AP) | `20 – 70 km` |

### 3. Integrated Strategic SAMs, SHORAD, EWRs & ERO Fortifications

| Family | Included Systems & Key Units |
| :--- | :--- |
| **S-400 Triumf (SA-21)** | `51P6A` (`48N6DM` / `9M96E2` / `40N6E` launchers), `55K6` CP, `91N6E` SR, `96L6E` / Mast SR, `92H6E` / Mast TR |
| **S-300 Series (SA-10 / 12 / 20 / 23)** | **S-300PT**, **S-300PS**, **S-300PMU1**, **S-300PMU2**, **S-300V**, **S-300VM**, and **S-300V4** (`9A82M-2E`, `9A83M-2E`, `9A84M-2E`, `9S32M-1E`, `9S19M-1E`, `9S15MDE`, `9S457-2E`) |
| **SAMP/T (Eurosam)** | `SAMPT_MLT_Blk1`, `SAMPT_MLT_Blk1NT` (`ASTER-30 Blk 1 / 1NT`), `ARABEL` & `GF300` radars, `MC`, `ME`, `MGE` |
| **SHORAD & Medium SAMs** | **Pantsir-SM**, **SA-17 Buk M1-2** (`9A310M1-2` / `9M317`), **SA-2 (`V759`)**, **HQ-2**, **SA-3 (`5P73 V-601P`)**, **Strela-2 / 2M / 3**, ERO ZU-23 technicals |
| **EWRs & Support** | **1L119 Nebo-SVU**, **55G6U Nebo-U**, **P-37 Bar Lock**, **Generic EWR**, **Polyana-D4M1** C2, **34Ya6E Gazetchik-E** ARM decoy |
| **ERO Static Objects** | Full **ERO SAM Site Bunkers, Revetments, Radar Mounds & Site Props** (`Static Objects`) |

---

## 📦 Installation

> **Important:** Because this is a **complete All-in-One single-folder pack**, remove any older standalone `Iron Dome`, `HighDigitSAMs`, `HighDigitSAMs_LEGACY_SUPPORT`, `SAMSitesAssetPack`, or `SAMPack_S-300_Series` folders from `Saved Games\DCS\Mods\tech\` first to prevent duplicate unit conflicts!

1. Go to the **[Releases — v1.0.0](https://github.com/AsilTurq/David-Sling-Iron-Dome/releases/tag/v1.0.0)** page and download the single All-in-One archive:
   - **`David_Sling_Iron_Dome_v1.0.0.zip`**
2. Extract **`David_Sling_Iron_Dome_v1.0.0.zip`** directly into your DCS Saved Games root folder (`C:\Users\<YourUsername>\Saved Games\DCS\`) — everything installs into **one single folder**:
   ```text
   C:\Users\<YourUsername>\Saved Games\DCS\Mods\tech\David_Sling_Iron_Dome\
   ```
   *(Fully compatible with **OvGME** / **OpenModManager**.)*
3. Launch DCS World — all **David's Sling, Iron Dome, MLRS targets, S-400, S-300V4/PMU2, SAMP/T, Pantsir-SM, SA-17, EWRs, and ERO objects** are immediately active from one clean folder!

*(Note: This Git repository hosts all Lua scripts, documentation, and visuals cleanly for inspection; the complete 3D `.EDM` models, PBR textures, and liveries are packaged in the **[v1.0.0 Release](https://github.com/AsilTurq/David-Sling-Iron-Dome/releases/tag/v1.0.0)** downloads.)*

---

## 🎯 Ballistic Missile (ATACMS) & C-RAM Setup

1. Place **1× EL/M-2084 Radar** (`ELM2084_MMR_AD_RT` for 360° or `ELM2084_MMR_AD_SC` / `WLR` facing the threat axis) + **1–4× `DAVID_SLING_LN`** + **1–4× `IRON_DOME_LN`** *(+ optional `Iron_Dome_David_Sling_CP`)* in a **SINGLE DCS Group**.
2. Verify the group's **Advanced Waypoint Actions** in Mission Editor:
   - `Set Option -> ROE = WEAPON FREE`
   - `Set Option -> Alarm State = RED`
   - `Set Option -> Engage Air Weapons = ON` *(Required in DCS 2.9+ to engage ATACMS, Scud-B, cruise missiles, JDAM/JSOW, and MLRS rockets!)*
3. **Quick Test:**
   - **ATACMS / Ballistic Test:** Fire **M270 / M142 ATACMS** or **Scud-B** from `50 – 150 km` away → `DAVID_SLING_LN` intercepts midcourse (`30 – 60 km` alt), `IRON_DOME_LN` covers terminal defense (`< 20 km`).
   - **MLRS C-RAM Test:** Place opposing `I9K51_GRAD`, `I9K57_URAGAN`, or `I9K58_SMERCH` (`Category: Artillery`) and assign `Fire at Point` near the defended area.

---
---

# 🇹🇷 Türkçe Dokümantasyon

## Genel Bakış

**David's Sling & Iron Dome — Hibrit Hepsi-Bir-Arada IADS & ABM Paketi (`v1.0.0`)**, **[AsilTurq](https://github.com/AsilTurq)** tarafından **DCS World 2.9+** için baştan sona güncellenmiş, doğrulanmış ve **TEK KLASÖRDE** birleştirilmiş komple hava savunma ve balistik füze önleme paketidir.

Artık `Iron Dome`, `HighDigitSAMs`, `HighDigitSAMs_LEGACY_SUPPORT`, `SAMSitesAssetPack` veya `SAMPack_S-300_Series` gibi birden fazla çakışan klasör tutmanıza gerek yoktur — **hepsi tek bir `Mods\tech\David_Sling_Iron_Dome` klasöründen** sıfır çakışma ile çalışır:

- **DCS 2.9+ Yükseltilmiş David's Sling & Iron Dome Çekirdeği:** **David's Sling (`Stunner` 60 km ABM/ATACMS)**, **Iron Dome (`Tamir` spiral yapmayan fizik, düzeltilmiş `.EDM` kamera kutusu, orijinal `Tamir.wav` sesi)**, **4 modlu `EL/M-2084 MMR` radar ailesi (`90 km` irtifa / `89°` açı)**, Birleşik/Eski C2 ve **Önlenebilir ÇNRA Hedefleri** (`Grad`, `Uragan`, `Smerch`) — tüm ülkeler/koalisyonlar açık, komuta aracı (CP) isteğe bağlı.
- **Tam Entegre Stratejik SAM & ERO Paketi:** **S-400 Triumf**, **S-300PT / PS / PMU1 / PMU2 / V / VM / V4**, **SAMP/T (`Aster-30`)**, **Pantsir-SM**, **SA-17 Buk M1-2**, **SA-2 / HQ-2 / SA-3**, **Strela-2 / 2M / 3**, **Polyana-D4M1**, **34Ya6E Gazetchik-E**, **4 Erken İhbar Radarı (`1L119`, `55G6U`, `P-37`, `Generic`)** ve **tüm ERO Sığınak / Mevzi / Statik Objeleri** — DCS `lua.dll` derleyicisiyle **`632/632` sıfır hata** ile doğrulanmıştır.

> **Emek ve Atıf Notu:** Tüm orijinal 3D `.EDM` modeller, PBR dokular, kaplamalar ve sesler **IDF Mods Project**, **HighDigitSAMs Ekibi**, **SAM Sites Asset Pack**, **ERO** ve topluluk geliştiricilerine aittir. Kimden hangi dosyanın kullanıldığına dair tam liste için **[CREDITS.md](CREDITS.md)** belgesini inceleyebilirsiniz.

---

## DCS World 2.9+ Düzeltmeleri ve Yenilikler (`v1.0.0`)

- **Gerçek ATACMS ve Balistik Füze (ABM) Önleme:**
  - **David's Sling (`Stunner`):** Nil `Name` hatası giderildi, füze sınıfı `wsType_AA_Missile` → `wsType_SA_Missile` olarak düzeltildi. Tavan irtifası **`60 km`** (`50 km` apogeye çıkan ATACMS & Scud-B'yi rahatça yakalar), minimum menzil **`1 km`** *(dik dalış ölü bölgesi kaldırıldı)*, Mach 7.5 için **`7 m`** yaklaşma tapası, Active RF arayıcı (`Escort = 0, Head_Type = 2`) ve kritik sönümlü otopilot (`K0 = 32.0, K1 = 7.2`) eklendi.
  - **4 Modlu EL/M-2084 MMR Radar Ailesi (`RT` / `SC` / `WLR` / `ELM2048`):** Tüm radarların irtifa tavanı `30.5 km` → **`90 km`**, dikey tarama açısı **`89°`** *(tepeden dik dalan balistik füzeler için kör koni kaldırıldı)*, tepki süresi **`0.5 sn`**, RCS hassasiyeti **`0.001`** ve kanal sayısı **`4`** yapıldı. Geçersiz `{1, 2}` / `{2, 1}` tablo hataları ve `97°`/`130°` açı hataları giderildi.
- **Stabilize Iron Dome (`Tamir`):**
  - Fırlatma sonrası spiral/yalpalama hatası giderilmiş DCS 2.9+ fiziği (`Alfa_max = 0.65`, `K0 = 36.0, K1 = 7.8`, 2 kademeli motor, 60G, `20 km` terminal ABM tavanı, Active RF arayıcı).
  - F2 ve Mission Editor 3D kamera kutusu düzeltilmiş **`IRON_DOME_LN.EDM`** modeli.
  - Orijinal **`Tamir.wav`** fırlatma sesi ve çift `addLauncher` hatası temizlenmiş sounder dosyaları.
- **Tek Klasörde Tam IADS Paketi:**
  - `S-400`, `S-300V4/PMU2/VM/V/PS/PT`, `SAMP/T`, `Pantsir-SM`, `SA-17 Buk`, `SA-2/HQ-2/SA-3`, `Strela`, `EWR` radarları ve tüm `ERO` statik mevzileri tek `entry.lua` ve tek `sensors.lua` altında birleştirildi.
- **Tüm Ülkeler & Koalisyonlar Açık:**
  - David's Sling, Iron Dome ve EL/M-2084 üzerindeki ülke kilitleri kaldırıldı; hem **Mavi** hem **Kırmızı** tüm ülkelerde kullanılabilir ve komuta aracı (CP) isteğe bağlıdır.

---

## 📦 Kurulum ve Mission Editor Ayarları

> **Önemli:** Bu paket **Hepsi-Bir-Arada Tek Klasör** sürümüdür! Çakışma olmaması için `Saved Games\DCS\Mods\tech\` içindeki eski `Iron Dome`, `HighDigitSAMs`, `HighDigitSAMs_LEGACY_SUPPORT`, `SAMSitesAssetPack` veya `SAMPack_S-300_Series` klasörlerini kaldırın.

1. **[Releases — v1.0.0](https://github.com/AsilTurq/David-Sling-Iron-Dome/releases/tag/v1.0.0)** sayfasından tekil Hepsi-Bir-Arada arşivi indirin:
   - **`David_Sling_Iron_Dome_v1.0.0.zip`**
2. **`David_Sling_Iron_Dome_v1.0.0.zip`** dosyasını doğrudan `C:\Users\<KullanıcıAdınız>\Saved Games\DCS\` dizinine çıkarın — her şey **tek bir klasöre** kurulur:
   ```text
   C:\Users\<KullanıcıAdınız>\Saved Games\DCS\Mods\tech\David_Sling_Iron_Dome\
   ```
   *(OvGME / OpenModManager ile doğrudan kurulabilir.)*
3. **Mission Editor'de Batarya Kurulumu (ATACMS / Balistik / Roket Önleme):**
   - **Tek bir grup** içine **1× EL/M-2084 Radar** (`ELM2084_MMR_AD_RT` 360° için veya tehdit yönüne bakan `ELM2084_MMR_AD_SC` / `WLR`) + **1–4× `DAVID_SLING_LN`** + **1–4× `IRON_DOME_LN`** *(isteğe bağlı `Iron_Dome_David_Sling_CP`)* yerleştirin.
   - Grubun **Advanced (Waypoint Actions)** menüsünden şunların açık olduğundan emin olun:
     - `Set Option -> ROE = WEAPON FREE`
     - `Set Option -> Alarm State = RED`
     - `Set Option -> Engage Air Weapons = ON`

---

## 📜 Credits & Attribution / Emek Sahipleri

Tüm 3D modeller, dokular, kaplamalar, sesler ve temel kodların detaylı dosya bazlı atıf tablosu için **[CREDITS.md](CREDITS.md)** belgesini inceleyin:
- **IDF Mods Project** — Orijinal Iron Dome, David's Sling, EL/M-2084, Tamir, Stunner ve MLRS 3D `.EDM` modelleri, PBR dokuları ve `Tamir.wav` sesi.
- **HighDigitSAMs Ekibi & Ultimate Compilation Katkıcıları (`E. 'Wiki' Crouch`, `LetMePickThat`, `ERO`, `HFX`, `Fox`, `BlackFalco`, `dcs-sams`)** — S-400, S-300 serisi, SAMP/T, Pantsir-SM, SA-17 Buk, SA-2/HQ-2/SA-3, Strela, Polyana, Gazetchik-E, EWR radarları, ERO statik mevzileri, liveries ve temel David's Sling / 3 modlu EL/M-2084 entegrasyonu.
- **[AsilTurq](https://github.com/AsilTurq)** — Tek klasörlü Hibrit Hepsi-Bir-Arada v1.0.0 birleştirmesi, DCS World 2.9+ ATACMS/ABM önleme yükseltmeleri, Tamir & Stunner fizik stabilizasyonu, `.EDM` kamera kutusu düzeltmesi, koalisyon/ülke kilidi kaldırma, sounder & harp başlığı hata gidermeleri, `632/632` `lua.dll` doğrulaması, Türkçe/İngilizce dokümantasyon ve görseller.
