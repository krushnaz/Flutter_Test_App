# Flutter Test App

A Flutter implementation of the Flutter interview assignment based on the provided Figma design.

## Project Description

This project implements a **Manager's Team View** dashboard for managing team tasks and viewing team performance.

The application is built using Flutter with a feature-based project structure and Cubit for state management.

The implementation focuses on:

- UI implementation based on the provided Figma design
- Reusable and maintainable Flutter widgets
- Dynamic task and team-member data
- Team member selection
- Duration selection
- Task filtering and sorting
- Open, Overdue, and Closed task management
- Team performance tracking
- Responsive layouts
- Separation of UI, data models, and business/state logic

## Setup Instructions

### Prerequisites

Make sure the following are installed:

- Flutter SDK
- Dart SDK
- Android Studio or Xcode
- Android Emulator or iOS Simulator
- Physical Android or iOS device (optional)

### Clone the Repository

Clone the repository and navigate to the project directory:

```bash
git clone <repository-url>
cd Flutter_Test_App
```

> Replace `<repository-url>` with the repository URL provided for the assignment.

### Install Dependencies

Install the required Flutter packages:

```bash
flutter pub get
```

## Steps to Run the Application

### 1. Verify Flutter Installation

```bash
flutter doctor
```

### 2. Check Available Devices

```bash
flutter devices
```

### 3. Run the Application

```bash
flutter run
```

### 4. Run on a Specific Device

```bash
flutter run -d <device-id>
```

Replace `<device-id>` with the device ID shown by `flutter devices`.

### 5. Analyze the Project

```bash
flutter analyze
```

### 6. Format the Code

```bash
dart format lib
```

## Short Overview of Implemented Functionality

### Manager's Team Dashboard

The dashboard provides an overview of team tasks and activity.

- Team member selection
- Duration selection
- Open task count
- Overdue task count
- Closed task count
- Property statistics
- Opportunity statistics
- Navigation to Team Performance
- Navigation to Team's Task

### Team Performance

The Team Performance screen provides a member-wise overview of task activity.

- Team member profile and avatar
- Total task count
- Open task count
- Overdue task count
- Closed task count
- Visual task performance representation
- Duration selection

### Team's Task

The Team's Task screen provides task-level information and controls.

- Open tasks
- Overdue tasks
- Closed tasks
- Team member filtering
- Task sorting
- Task title
- Assigned team member
- Team member avatar
- Due date and time
- Overdue information
- Closed task status
- Swipe navigation between task states

## Project Structure

The project follows a feature-based Flutter structure:

```text
lib/
├── main.dart
├── app.dart
│
├── data/
│   ├── models/
│   │   ├── task.dart
│   │   ├── team_member.dart
│   │   └── dashboard_filters.dart
│   │
│   └── mock/
│       ├── mock_tasks.dart
│       └── mock_team_members.dart
│
└── features/
    ├── team_dashboard/
    │   ├── cubit/
    │   ├── screens/
    │   └── widgets/
    │
    ├── team_performance/
    │   ├── cubit/
    │   ├── screens/
    │   └── widgets/
    │
    └── team_tasks/
        ├── cubit/
        ├── screens/
        └── widgets/
```

## State Management

The application uses **Cubit** from the `flutter_bloc` package for state management.

Cubit manages:

- Selected team member
- Selected duration
- Selected task tab
- Task filtering
- Task sorting
- Loading state
- Error state

The UI components are responsible for presentation, while state changes and related logic are handled by the corresponding feature Cubits.

## Data

The application uses mock/local data because no backend API was provided as part of the assignment.

The data layer contains:

- Task models
- Team member models
- Dashboard filter models
- Mock task data
- Mock team member data

The data structure is separated from the UI so that the mock data source can be replaced with an API-based data source in the future.

## Dependencies

Main dependencies used in the project:

- `flutter_bloc`
- `google_fonts`
- `cupertino_icons`

## Notes

This project was implemented according to the provided Figma design and assignment requirements, with an emphasis on reusable components, feature-based architecture, dynamic UI behavior, and maintainable Flutter code.
