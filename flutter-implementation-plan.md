# Complete Flutter Implementation Plan — Customer & Vendor Applications

**Backend Source of Truth:** `service-platform-backend` (`/api/v1/*`, `/socket.io`, `http://localhost:5000`)  
**Flutter Toolchain:** Flutter `3.41.6` / Dart `3.11.4`  
**Architecture:** Clean Architecture + Feature-First + Shared Core Package  
**Stack:** `flutter_bloc`, `equatable`, `go_router`, `dio`, `socket_io_client`, `freezed_annotation`, `json_annotation`, `flutter_secure_storage`, `shared_preferences`, `image_picker`, `file_picker`, `cached_network_image`, `google_fonts`, `intl`, `shimmer`  
**Workspace Location:** Standalone `mobile/` repository alongside `Backend/`:
- `core_kit` — Shared BLoC state (`AuthBloc`, `ThemeCubit`, `SocketCubit`), networking, auth/session refresh, Socket.IO gateway, error taxonomy, validators, semantic Light/Dark theme, reusable animated UI widgets
- `customer_app` — End-consumer Android/iOS/Web Flutter app
- `vendor_app` — Multi-role Provider app (`PARTNER`, `DRIVER`, `WORKER`, plus `ADMIN`/`SUPER_ADMIN` governance views when role is assigned)

---

## 1. Backend Capability Boundary & Contract Alignment

Every feature consumes real, verified backend routes without invented mocks or placeholders:

| Domain | Implemented Backend Support | Notes / Boundaries |
| :--- | :--- | :--- |
| **Auth & Roles** | `POST /auth/otp/request`, `POST /auth/otp/verify`, `POST /auth/refresh`, `POST /auth/switch-role`, `POST /auth/logout`, `POST /auth/logout-all`, `GET /auth/me` | Dev OTP returned in `devMockOtp` when `MOCK_OTP_ENABLED=true`. Single-flight refresh rotation. |
| **Users & Addresses** | `GET/PATCH/DELETE /users/me`, `GET /users/me/roles`, `POST/GET/PATCH/DELETE /users/me/addresses`, `PATCH /users/me/addresses/:id/default` | Strict 6-digit `postalCode`, coordinates `(-90..90, -180..180)`, account deactivation. |
| **Customer Profile** | `GET/POST/PATCH /customers/profile` | Auto-provisioned on booking creation if missing. |
| **Locations** | `GET /locations/cities`, `GET /locations/cities/:cityId/areas` | Public active catalog for city/area selectors. |
| **Catalog & Pricing** | `GET /services/categories`, `GET /services`, `GET /services/pricing-rules`, `POST /services/estimate` (`/pricing/estimate`), `POST /services/coupons/validate` (`/coupons/apply`), `GET /shifting/inventory`, `GET /shifting/vehicle-types` | Exact fare breakdown (`INR`): base, distance, items, volume, packing, labor, floors, surge, discount, 18% GST, total. |
| **Bookings & Dispatch** | `POST /bookings/home-services`, `POST /bookings/shifting`, `POST /bookings/vehicle-rental`, `GET /bookings`, `GET /bookings/:id`, `PATCH/POST /bookings/:id/cancel`, `PATCH /bookings/:id/status`, `POST /bookings/:id/dispatch`, Partner & Worker `/bookings/dispatch/offers/*` & `/bookings/dispatch/worker-offers/*` | Exact status enum: `ASSIGNED`, `ACCEPTED`, `PARTNER_ON_THE_WAY`, `ARRIVED`, `IN_PROGRESS`, `COMPLETED`. |
| **Tracking & Socket.IO** | `POST /tracking/availability` (`{isOnline}` strictly), `POST /tracking/location` (`latitude`, `longitude`, ...), `GET /tracking/bookings/:bookingId/live`, `GET /tracking/nearby`, `/socket.io` (`booking:join`, `location:update`, `booking:location`, `booking:status`, `dispatch:offer`) | Socket authenticates via JWT + active DB session in `handshake.auth.token` and auto-joins `user:<id>`. |
| **Payments & Wallet** | `POST /payments/initiate` (with idempotencyKey), `POST /payments/:id/capture`, `GET /payments/bookings/:bookingId`, `POST /payments/:id/refund` (Admin), `GET /payments/wallet` (Partner), `POST /payments/wallet/withdraw` (Partner) | Wallet APIs exist for `PARTNER` role (`CREDIT_BOOKING_EARNING` 85% / `DEBIT_WITHDRAWAL`). Customer app covers booking payments + refunds visibility. |
| **Notifications & Reviews** | `GET /notifications`, `PATCH /notifications/read-all`, `PATCH /notifications/:id/read`, `POST /notifications/reviews` (`/reviews`), `GET /reviews/users/:userId`, `GET /reviews/bookings/:bookingId` | Bidirectional rating (1–5 stars, tags, title, comment) on `COMPLETED` bookings. |
| **Partner App** | `POST /partners/onboarding`, `GET/PATCH /partners/profile`, `POST/GET /partners/documents`, `POST/GET /partners/skills`, `POST/GET /partners/service-areas` | KYC docs accept PDF/JPG/PNG/WEBP (`<=5MB`). |
| **Vehicles (Fleet)** | `GET /vehicles/types`, `POST/GET/PATCH /partners/vehicles/*`, `/primary`, `/status`, `/documents`, `/documents/:docId/file` | Ownership types `OWNER | LEASED | AUTHORIZED_REPRESENTATIVE`; expiry badges in `Asia/Kolkata`. |
| **Drivers** | `GET /drivers/invitations/public/:token`, `GET/PUT /drivers/me`, `/me/submit`, `/me/resubmit`, `/me/status`, `/me/documents*` (`DRIVING_LICENCE | PROFILE_PHOTO | IDENTITY_PROOF | POLICE_VERIFICATION | MEDICAL_FITNESS`), `/invitations*`, `/affiliations*`, `/assignments*` (`start-shift`, `complete-shift`, `cancel-shift`), `/duty-status`, `/heartbeat`, plus Partner `/partners/drivers/*` | Partner can invite drivers, view affiliations, schedule shifts, cancel/approve cancellation. |
| **Workers** | `POST /workers/invitations/lookup`, `GET /workers/invitations/public/:token`, `GET/PUT /workers/me*`, `/me/documents*` (`PUT` replaces), `/me/skills*`, `/me/invitations*`, `/me/affiliations*` (`/history`, `/terminate`), `/me/availability`, `/me/duty-status`, `/me/heartbeat`, plus Partner `/partners/workers/*` (`resend` rotates token) | Multi-partner non-exclusive affiliations; direct dispatch offers (`/bookings/dispatch/worker-offers/*`). |
| **Admin Governance** | `/admin/verification-queues/summary`, `/admin/partners/*`, `/admin/vehicles/*`, `/admin/drivers/*`, `/admin/workers/*`, `/admin/kyc-document-types`, `/admin/kyc-rules*`, `/admin/permissions`, `/admin/roles/:roleId/permissions`, `/admin/users/:id/roles*`, Admin catalog/inventory CRUD | Rendered in `vendor_app` Admin tab strictly when caller holds `ADMIN` or `SUPER_ADMIN` role, honoring `requirePermission('kyc:rules:manage')`. |
| **Out of Backend Scope** | Live chat threads & separate `/disputes` ticket APIs | **Not invented.** Booking special instructions, notifications inbox, status timeline, and reviews fulfill user communication cleanly without fake APIs. |

---

## 2. Clean Architecture & Folder Structure

### Package 1: `mobile/core_kit`
```
lib/
  core_kit.dart
  src/
    config/app_env.dart                 # Configurable baseUrl / socketUrl (Android 10.0.2.2 vs localhost vs --dart-define)
    errors/app_exception.dart           # Sealed AppException hierarchy (Network, Timeout, Validation 422, Unauthorized 401, Forbidden 403, NotFound 404, Conflict 409, Server 500)
    models/
      api_envelope.dart                 # ApiEnvelope<T>, PaginationMeta, ValidationIssue
      auth_models.dart                  # AuthTokens, AuthUser, RoleStatus, UserRoleStatusItem
      location_models.dart              # CityModel, AreaModel, AddressModel
      service_models.dart               # ServiceCategory, ServiceItem, ServiceRateCard, PricingRule, FareEstimate, CouponValidation, InventoryCategory, InventoryItem, VehicleType
      booking_models.dart               # BookingModel, FareBreakdownModel, BookingItemModel, BookingInventoryItemModel, BookingLaborModel, BookingAssignmentModel, BookingStatusHistoryModel, DispatchOfferModel
      tracking_models.dart              # LiveTrackingModel, NearbyPartnerModel, TrackingLocationEvent
      payment_models.dart               # PaymentModel, RefundModel, PartnerWalletModel, WalletTransactionModel
      notification_models.dart          # AppNotificationModel, ReviewModel, UserRatingsSummary
      vendor_models.dart                # PartnerProfile, PartnerDocument, PartnerSkill, PartnerServiceArea, VehicleModel, DriverProfile, DriverInvitation, DriverAffiliation, DriverAssignment, WorkerProfile, WorkerInvitation, WorkerAffiliation, AdminVerificationSummary, KycDocumentType, KycRequirementRule
    network/
      dio_client.dart                   # BaseOptions, auth token injection, single-flight refresh-token lock, retry on transient failure, error mapping
      token_storage.dart                # Secure persistence (accessToken, refreshToken, activeRole, userJson)
      api_paths.dart                    # Exact path constants matching backend v1 routes
    realtime/
      socket_service.dart               # Socket.IO client (/socket.io), auth handshake, auto-reconnect, queued offline emits, booking:join/leave, location:update, event streams
    theme/
      app_colors.dart                   # Semantic Light & Dark ColorScheme tokens
      app_typography.dart               # Inter / Plus Jakarta Sans typography hierarchy
      app_spacing.dart                  # Spacing, radius, shadows, breakpoints (mobile/tablet/desktop)
      app_theme.dart                    # Complete Material 3 lightTheme & darkTheme
    utils/
      validators.dart                   # +91 mobile regex, 6-digit OTP, 6-digit PIN, lat/lng bounds, YYYY-MM-DD, non-empty reasons
      formatters.dart                   # INR currency formatting, IST date/time formatting, status labels
    widgets/
      app_button.dart                   # Primary/Secondary/Outline/Danger buttons with loading spinner & double-tap guard
      app_text_field.dart               # Consistent rounded inputs, prefix/suffix, error text
      app_card.dart                     # Surface card with semantic border & soft elevation
      status_badge.dart                 # Semantic status pills across booking/KYC/payment states
      state_views.dart                  # LoadingShimmer, EmptyStateView, ErrorRetryView, OfflineBanner
      app_dialogs.dart                  # Confirmation dialog, reason prompt bottom sheet, snackbar helpers
      rating_bar.dart                   # Interactive 1-5 star picker & read-only display
      binary_doc_viewer.dart            # Authenticated image/PDF metadata & preview sheet
```

### Package 2: `mobile/customer_app`
**Milestones (Customer App):**
- **Milestone C1 — Auth, Onboarding & Session:** Splash (session restore), 3-slide Onboarding, Phone OTP Login (shows `devMockOtp` helper pill when backend returns it), OTP Verify with 60s resend timer, Profile Setup & City picker.
- **Milestone C2 — Home Dashboard, Locations & Addresses:** Responsive Home shell (Mobile BottomNav / Tablet NavigationRail), active booking banner, city/area picker, search, service categories, daily services grid, nearby available providers carousel, saved addresses CRUD + default address selector.
- **Milestone C3 — Catalog, Shifting & Vehicle Rental Booking Flow:**
  - *Home Service Booking:* Multi-item cart, live `/pricing/estimate`, promo `/coupons/apply`, schedule date/time, pickup address, special instructions -> `POST /bookings/home-services`.
  - *Home / Office Shifting Booking:* Type toggle, vehicle type selector (`/shifting/vehicle-types`), interactive inventory checklist with quantity/packing/dismantling (`/shifting/inventory`), pickup & drop addresses + distance, floor/elevator/helpers labor configurator -> `/pricing/estimate` -> `POST /bookings/shifting`.
  - *Vehicle Rental Booking:* Vehicle type, pickup/optional drop, duration & distance -> `/pricing/estimate` -> `POST /bookings/vehicle-rental`.
- **Milestone C4 — Orders, Live Tracking & Real-Time Socket.IO:** Orders list with status filter & pagination, Booking Detail screen (fare breakdown, items/inventory, status timeline, assigned partner/worker info), Cancellation flow with mandatory reason (`min 3`), Live Tracking screen joining `booking:<id>` Socket.IO room with live coordinates/breadcrumbs radar + fallback polling.
- **Milestone C5 — Payments, Notifications, Reviews & Settings:** Payment checkout (`ONLINE_RAZORPAY`, `UPI`, `WALLET`, `CASH_ON_DELIVERY`) with idempotency key & capture, payment history + refund status, Notifications inbox (`unreadCount`, mark read, mark all read), Submit Review dialog (`POST /reviews`) & view provider ratings, Profile edit, Theme toggle (Light/Dark/System), Logout / Logout All / Account Deactivation.

### Package 3: `mobile/vendor_app`
**Milestones (Vendor / Operations App):**
- **Milestone V1 — Provider Auth, Multi-Role Switcher & Onboarding Hub:** OTP Login, Role Switcher drawer/sheet (`GET /users/me/roles`, `POST /auth/switch-role`) across `PARTNER`, `DRIVER`, `WORKER`, plus self-onboarding wizards for Partner (`POST /partners/onboarding`), Driver (`GET/PUT /drivers/me`), or Public Invitation Lookup (`POST /workers/invitations/lookup`, `GET /drivers/invitations/public/:token`).
- **Milestone V2 — Partner Mode:** Operational Dashboard (approval banner, pending offers badge, live duty toggle `POST /tracking/availability`, GPS telemetry broadcaster `POST /tracking/location` + Socket `location:update`), Skills & Service Areas management, KYC Document Upload & Preview, **Fleet Vehicle Registry** (add/edit, primary toggle, active toggle, vehicle KYC document upload + expiry alerts + authenticated binary download), **Team Management** (invite Drivers & Workers with single-display token copy modal, resend/rotate worker token, revoke, view affiliations, schedule driver vehicle shifts, approve shift cancellations), **Bookings & Dispatch Offers** (`GET /bookings/dispatch/offers`, real-time `dispatch:offer` banner, accept/reject, lifecycle transitions `PARTNER_ON_THE_WAY -> ARRIVED -> IN_PROGRESS -> COMPLETED`), **Partner Wallet & Earnings** (`GET /payments/wallet`, transaction ledger, withdrawal request).
- **Milestone V3 — Driver Mode:** Onboarding dossier & KYC submission/resubmit (`DRIVING_LICENCE`, `PROFILE_PHOTO`, `IDENTITY_PROOF`, `POLICE_VERIFICATION`, `MEDICAL_FITNESS` + licence classes), Invitations & Affiliations management, Duty Toggle & Heartbeat, Scheduled Shifts list with `start-shift` (vehicle possession confirmation & odometer), `complete-shift`, `cancel-shift`.
- **Milestone V4 — Worker Mode:** Onboarding profile (`HELPER | TECHNICIAN | SPECIALIST`), City/Skills/Documents (`POST`/`PUT` replace/`DELETE`), Worker Invitations accept/reject, Multi-partner Non-Exclusive Affiliations + History + Terminate, Operational Availability (`duty-status` + `heartbeat`), Direct Worker Dispatch Offers (`/bookings/dispatch/worker-offers/*`) + Booking execution transitions (`PARTNER_ON_THE_WAY -> ARRIVED -> IN_PROGRESS -> COMPLETED`).
- **Milestone V5 — Admin Governance Mode (when user holds `ADMIN` or `SUPER_ADMIN`):** Unified Verification Queue counts, Partner / Vehicle / Driver / Worker review queues with dossier inspection & binary document viewer + verify/reject/approve/reject/suspend/reactivate, KYC Document Types & Dynamic KYC Rules manager (permission-gated via `kyc:rules:manage`), Manual Booking Dispatch trigger, Payment Refunds, Services & Shifting Catalog creator, Super Admin Role & Permission manager.

---

## 3. Quality & Verification Plan
After completing each package/milestone:
1. Run `flutter pub get` and `dart run build_runner build --delete-conflicting-outputs` (where code-gen is used).
2. Run `flutter analyze` — enforce **0 errors / 0 warnings / 0 lints**.
3. Run unit & widget tests (`flutter test`) validating API envelopes, error handling (401 refresh, 403, 422, 409, offline), Socket.IO event decoding, form validation, and key Customer & Vendor flows.
4. Build-check target artifacts (`flutter build apk --debug` or `flutter build web` if toolchain allows) as final verification.
