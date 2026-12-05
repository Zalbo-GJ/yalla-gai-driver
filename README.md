<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/hero-dark.svg">
  <img src="docs/hero-light.svg" alt="Yalla Gai Driver: The driver app for Yalla Gai: go online, accept ride requests, navigate to the pickup and get paid to your wallet." width="100%">
</picture>

<p align="center">
  <a href="#-quick-start"><img src="https://img.shields.io/badge/Quick_start-30363d?style=for-the-badge" alt="Quick start"></a>
  <br>
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter"> <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart"> <img src="https://img.shields.io/badge/BLoC-00B4AB?style=flat-square" alt="BLoC"> <img src="https://img.shields.io/badge/Google_Maps-4285F4?style=flat-square&logo=googlemaps&logoColor=white" alt="Google Maps">
</p>

<table>
  <tr>
    <td width="50%" valign="top">🔐&nbsp; <b>Sign-up and onboarding:</b> phone number with OTP, profile photo, car type and account type</td>
    <td width="50%" valign="top">🚗&nbsp; <b>Ride requests:</b> incoming requests with fare countdown, accept with a swipe, then pickup and trip screens</td>
  </tr>
  <tr>
    <td width="50%" valign="top">🗺️&nbsp; <b>Maps and directions:</b> live location, route lines to the pickup and drop-off, and custom car and pin markers</td>
    <td width="50%" valign="top">💳&nbsp; <b>Wallet:</b> balance, top-up, sending money and payment methods</td>
  </tr>
  <tr>
    <td width="50%" valign="top">🚨&nbsp; <b>Safety:</b> emergency alert, emergency contacts and nearby police station info</td>
    <td width="50%" valign="top">🧰&nbsp; <b>Driver tools:</b> ride history, scheduled orders, offers, notifications, rating customers and in-app chat</td>
  </tr>
</table>

<details>
<summary><b>🧭 How it works</b></summary>

```mermaid
flowchart LR
  UI[Presentation<br/>widgets + BLoC] --> DO[Domain<br/>use cases]
  DO --> DA[Data<br/>repositories]
  DA -->|dio| API[(Backend API)]
  UI --> MAP[Google Maps<br/>directions + geocoding]
```

</details>

<a id="-quick-start"></a>

<details>
<summary><b>🚀 Quick start</b></summary>

```bash
git clone https://github.com/Zalbo-GJ/yalla-gai-driver.git
cd yalla-gai-driver
```

Create a `.env` file in the project root:

```bash
GOOGLE_MAPS_API_KEY=your_key
```

```bash
flutter pub get
flutter run
```

</details>

<details>
<summary><b>🧰 Tech stack</b></summary>

| Layer | Tools |
| --- | --- |
| UI | Flutter, responsive_sizer, shimmer, sliding_up_panel, flutter_swipe_button |
| State | flutter_bloc |
| Architecture | Clean architecture (data, domain, presentation), get_it, dartz |
| Navigation | go_router |
| Network | dio, internet_connection_checker |
| Maps | google_maps_flutter, google_maps_webservice, flutter_polyline_points, geolocator, geocoding |

</details>

<details>
<summary><b>📁 Project structure</b></summary>

```text
lib/
  core/            routes, DI, error handling, shared widgets
  features/
    authentication/  sign-up, OTP, onboarding
    booking/         home map, requests, trip flow
    wallet/          balance, top-up, send
    profile/  setting/  notification/  offer/
    requests/  supervisor/  suggestions/  connect/
```

</details>

Yalla Gai is a ride-hailing product with three Flutter apps: this driver app, a [rider app](https://github.com/Zalbo-GJ/yalla-gai-rider) and a [supervisor app](https://github.com/Zalbo-GJ/yalla-gai-supervisor) for the operations team.

<p align="right"><sub>Made by <a href="https://github.com/Zalbo-GJ">Zalbo</a> · more projects on my profile</sub></p>
