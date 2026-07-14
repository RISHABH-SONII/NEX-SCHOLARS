# NexScholars Admin Console

Enterprise-grade Flutter Web admin console for assessment operations, curriculum management, and institutional oversight.

NexScholars is a high-fidelity, frontend-first Flutter Web application built with a modern desktop-first UI. It simulates full backend operations using JSON-based mock assets and asynchronous Dart services, ensuring the codebase is fully prepared for future production API integration.

> [!NOTE]
> This application is specifically designed as a desktop-first Flutter Web console. It targets layouts of **1024px**, **1280px**, **1440px**, and **1920px** viewports, optimizing page layouts, tables, and sidebars dynamically.

---

## 🚀 Key Modules & Features

The NexScholars console provides a comprehensive suite of administrative modules:

### 🔐 1. Login & Mock Session Protection
- **Split Hero Layout:** Desktop view split into a 65% background hero content area showing stats (Learners count, expert mentors, satisfaction rate) and a 35% compact authentication form card.
- **Micro-Animations:** Login button features standard diagonal gradient shine transitions and up-shifting hover shadows.
- **Social Auth Dialogs:** Built-in simulation widgets for Google, Microsoft, and Apple OAuth accounts.
- **Session Caching:** Configurable "Keep me logged in" session durations (14-day vs. 1-day expiry) powered by Riverpod state synchronization.
- **Mobile Adaptability:** Layout shifts to a full-screen background hero page on mobile and tablet, with the login form sliding in from a full-height drawer.

### 📊 2. Dashboard Analytics
- **KPI Metrics Grid:** Real-time visibility into vital stats including Active Institutions, Total Students, Active Exams, and Pending Alerts with comparative trend indicators.
- **Interactive Trend Charts:** Powered by `fl_chart`, visualizes monthly student attempts and volume trends.
- **Capacity Insights Panel:** Monitors server load, active proctor sessions, and bandwidth allocation.
- **System Health Panel:** Status monitoring for DB servers, core API endpoints, and storage buckets.
- **Quick Actions:** Instant action triggers for onboarding new institutions and accessing the alerts triage hub.

### 🏢 3. Institutions Management
- **Directory Table:** High-density, paginated table utilizing `data_table_2` supporting search queries and status-based filters (Active, Draft, Inactive).
- **Institution Onboarding Wizard:** A 5-step wizard to guide operators through:
  1. *Basic Details:* Key identification codes, domains, and regions.
  2. *Colleges:* Adding campus units and mapping headcounts.
  3. *Exam Groups:* Creating scheduling profiles and proctor configurations.
  4. *Review:* Aggregate checklist to prevent incomplete data.
  5. *Activation:* Access provisioning.
- **Detailed Inspection Hub:** An 8-tab detail workspace showing:
  - *Overview:* Operational KPI widgets.
  - *Analytics:* Usage charts.
  - *Activity/Alerts:* Action logs and active alerts.
  - *Campus Mapping:* Managed list of colleges, exam groups, and scopes.
  - *Access & Configurations:* Subscription tier metrics and active proctoring modes.

### 💳 4. Subscriptions Center
- **Status & Validity Tracker:** Clear visual labeling for ACTIVE, SUSPENDED, EXPIRED, and INACTIVE states.
- **Limit Enforcement Controls:** Visual gauges and counters for student caps, weekly, monthly, and yearly test volumes.
- **Usage Diagnostics:** Compares actual usage against contract limits and displays a pro-active "Test creation allowed/blocked" indicator.
- **Unified Editor Form:** Enables operations leads to update validity windows, toggle status, and adjust limits. The client scope is locked during edits to prevent database mismatch.

### ⚠️ 5. Alerts Triage Hub
- **Severity Grouping:** Color-coded priority badges for Critical, High, and Medium issues.
- **Multi-Level Filters:** Filters alerts by source entity, type, and date.
- **Dual-Pane View:** Select any alert from the left panel list to populate full stack details, error origins, and resolving actions on the right details pane.

### 🔔 6. Notification Center
- **Operational Updates:** Review system events, version rollouts, and proctoring reports.
- **Status Tracking:** Read/unread state controls.
- **Timeline Organization:** Events automatically grouped into Today, Yesterday, and Earlier.

### ⚙️ 7. Exam Configuration
- **Version Release Control:** Manage configuration draft versions (e.g. `1.0.0`, `1.1.0`) before publication.
- **Modular Config Panels:**
  - *Question Rules:* Setup rules with custom negative marking, duration, and dependencies.
  - *Section Configuration:* Define Aptitude/Technical section rules, weighting, adaptive timer rules, and section requirements.
  - *UI Configuration:* Toggles for calculators, section timers, and custom layouts.
  - *Behavior Policy:* Toggles for question shuffling, review permissions, and auto-submit timers.
- **Dependency Checks:** Live preview sidebar that validates configuration dependencies and shows blocking warnings.

### 📚 8. Academic Master
- **Curriculum Hierarchy Tree:** Interactive tree view mapping Subject node $\rightarrow$ Topic node $\rightarrow$ Concept node.
- **Mapping Workspace:** Assign topics to specific exam groups or create and link child concepts.
- **Bulk Action Engines:** Mock actions for bulk-importing curriculum CSVs and mapping clusters in bulk.

### ⚙️ 9. Console Settings
- **Theme Modes:** Selection of Light, Dark, or System mode options.
- **Display Configurations:** Toggles to enable compact tables, dense navigation layouts, and animations.
- **Profile Defaults:** Manage profile defaults (e.g., timezone, name, operational email, notification rules).

---

## 🛠️ Technology Stack

- **Framework:** Flutter Web (Material 3)
- **Language:** Dart
- **State Management:** Riverpod (`flutter_riverpod`)
- **Routing:** GoRouter (`go_router`)
- **Layout Sizing:** Responsive Framework (`responsive_framework`), Flutter ScreenUtil (`flutter_screenutil`)
- **JSON Serialization:** Freezed (`freezed`), `json_serializable`
- **Charts:** FL Chart (`fl_chart`)
- **Tables:** Data Table 2 (`data_table_2`)
- **Fonts:** Google Fonts (Outfit, Inter, DM Sans)

---

## 📂 Project Architecture

The workspace follows a clean, feature-first structure to promote modular scalability:

```text
lib/
  core/
    constants/       # Global strings, dimensions, and static assets
    layouts/         # Layout shells (AdminShell sidebar/header wrapper)
    routing/         # GoRouter configurations and app route maps
    theme/           # Application color tokens, typography, and styling
    widgets/         # Core UI widgets (Sidebar, responsive wrappers)
  shared/
    widgets/         # Reusable widgets (EmptyState, ErrorState, Breadcrumbs, etc.)
  features/          # Feature folders containing logic modules
    auth/            # User authentication, social login models, and views
    dashboard/       # System KPI grids, metrics charts, and quick actions
    institutions/    # Onboarding wizard, search tables, and 8-tab details view
    subscriptions/   # Limit counters, validity trackers, and editor form
    alerts/          # Critical alert lists and triage master-details panel
    notifications/   # Operational logs, timeline groupings, and details sheets
    exam_config/     # UI/Behavior rules, dependencies, and publication control
    academic_master/ # Subject-Topic-Concept node tree and bulk mapping
    settings/        # Theme toggles, display preferences, and profile defaults
```

Each module under `features/` adheres to a strict clean-architecture separation:
- `view/`: The UI layout layer watch-wiring the controller.
- `controller/`: Riverpod Notifiers that own state modification, search queries, pagination, and sorting.
- `state/`: Freezed immutable state models.
- `widgets/`: Feature-specific sub-widgets (tables, filter bars, detail cards).
- `models/`: Data structures mapping directly to JSON models.
- `repositories/`: Aggregates services to handle error catch-blocks and data caching.
- `services/`: Interfaces defining mock delayed payloads (`Future.delayed`) mapping to assets.

---

## 📁 Mock Data Strategy

Mock API payloads are fetched asynchronously from local assets located under:

```text
assets/mock/
  dashboard/          # KPI details, trend counts, and system metrics
  institutions/       # Institution profile metrics, active courses, and mapped colleges
  subscriptions/      # Student caps, test count limits, and history
  alerts/             # Warning feeds, priorities, and origin traces
  notifications/      # Activity listings, read status, and updates
  exam_config/        # Exam rules, themes, behavior settings, and dependencies
  academic_master/    # Subject-Topic-Concept curriculum hierarchies
```

### Freezed Model Regeneration
If you make changes to any model under `models/` or state templates under `state/`, regenerate the files using `build_runner`:

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## 🗺️ Router Configurations

The routing table is managed in `lib/core/routing/app_router.dart`:

| Route Path | View Component | Description |
| :--- | :--- | :--- |
| `/login` | `LoginView` | Split responsive auth page |
| `/dashboard` | `DashboardView` | Metrics panels & KPI charts |
| `/institutions` | `InstitutionsListView` | Paginated search table of clients |
| `/institutions/onboarding` | `InstitutionOnboardingView` | 5-step onboarding wizard |
| `/institutions/:id` | `InstitutionDetailView` | 8-tab metrics detail view |
| `/subscriptions` | `SubscriptionsListView` | Subscription limits oversight table |
| `/subscriptions/create` | `SubscriptionFormView` | Create subscription form |
| `/subscriptions/:id` | `SubscriptionDetailView` | Usage limits vs actuals counters |
| `/subscriptions/:id/edit` | `SubscriptionFormView` | Modify limits and dates |
| `/exam-configuration` | `ExamConfigView` | Manage versions, UI themes, and behavior policies |
| `/academic-master` | `AcademicMasterView` | Syllabus node tree & mapping panel |
| `/alerts` | `AlertsView` | Dual-pane triage workspace |
| `/notifications` | `NotificationsView` | Time-grouped updates & alerts logs |
| `/settings` | `SettingsView` | Preference checkboxes & profile defaults |

---

## 🛠️ Development & Execution Setup

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run the App Locally
Launches the console in a local web server (desktop viewport recommended):
```bash
flutter run -d web-server --web-port 8080
```
Open `http://localhost:8080` in your web browser.

### 3. Verify Code Quality
Ensure the project complies with styling lints and tests pass:
```bash
flutter analyze
flutter test
```

### 4. Build Production Web Output
Generates static production assets in the `build/web/` directory:
```bash
flutter build web
```
