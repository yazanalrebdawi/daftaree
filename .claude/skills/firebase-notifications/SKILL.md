---
name: firebase-notifications
description: >-
  Work with Firebase Cloud Messaging, local notifications, an inbox unread badge,
  and notification tap navigation in a Flutter app. Use when adding notification
  types, handling push payloads, wiring notification routes, showing the unread
  badge, editing the FCM or local notification services, the notification Bloc,
  or when the user mentions Firebase notifications, FCM, or push.
---

# Firebase notifications (Flutter)

Stack: **firebase_core** + **firebase_messaging** + **flutter_local_notifications** + an app-scoped **NotificationBloc** (flutter_bloc).

## Layout

All code lives in one feature folder, `lib/features/notifications/`:

| What | Path |
|------|------|
| FCM service (callbacks, initial message, pending route) | `data/services/fcm_notification_service.dart` |
| Local display and tap payload | `data/services/local_notification_service.dart` |
| Inbox model | `data/models/app_notification.dart` |
| Payload mapper | `helpers/fcm_message_mapper.dart` |
| Types | `helpers/notification_type.dart` |
| Bloc, events, state | `presentation/bloc/notification_*.dart` |
| Badge | `presentation/widgets/badge/notification_bloc_selector.dart` |
| Firebase init and background handler registration | `lib/core/bootstrap/firebase_bootstrap_step.dart` |
| Provider and callback wiring | the root app widget (see Wiring below) |

Firebase startup is an optional bootstrap step. It runs inside `AppBootstrap.init()` before `runApp()`, and a failure is logged without blocking launch.

Background handler: a top-level function annotated `@pragma('vm:entry-point')` in the FCM service file. It initializes Firebase and the local plugin, then shows a local notification. It does not touch the Bloc.

## Runtime flow

```
FCM message
  → FcmMessageMapper.fromRemoteMessage()
  → AppNotification

Foreground:  onMessage → LocalNotificationService.show + onNotificationReceived → NotificationBloc
Background:  firebaseMessagingBackgroundHandler → LocalNotificationService.show (no Bloc)
Tap:         payload / data.route → onNotificationRoute → router.go(route)
Badge:       NotificationState.unreadCount via NotificationBlocSelector
```

FCM does not show a system banner for foreground messages, so the app shows a local notification itself. Messages that carry a `notification` block are shown by the system while the app is in the background, and the background handler is not called for them. The handler only runs for data-only messages.

## Wiring

The root widget owns the Bloc and connects the FCM callbacks in `initState`:

```dart
final fcm = FcmNotificationService.instance;
fcm.onNotificationReceived = (n) => _notificationBloc.add(NotificationReceived(n));
fcm.onNotificationRoute = _router.go;
WidgetsBinding.instance.addPostFrameCallback((_) => fcm.flushPendingRoute());
```

Provide the Bloc once above the router (`BlocProvider.value`), and close it in `dispose`. Do not create a second provider for the badge.

Cold start: `getInitialMessage()` runs during bootstrap, before any callback is set. The service stores that route as pending, and `flushPendingRoute()` opens it after the first frame. Taps while the app is running go straight to `onNotificationRoute`, or are stored as pending if the callback is not set yet.

## Expected FCM payload

Send `notification` (title and body) plus `data` for routing and typing:

```json
{
  "notification": { "title": "...", "body": "..." },
  "data": {
    "notification_id": "uuid-123",
    "type": "sale",
    "route": "/home",
    "image_url": "https://..."
  }
}
```

| Data key | Required | Notes |
|----------|----------|-------|
| `notification_id` | Preferred | Dedup id. Falls back to `messageId`, then to a timestamp. |
| `type` | Preferred | Must match a `NotificationType` value name. Unknown values map to `system`. |
| `route` | For navigation | A valid router path. |
| `title` / `body` | Fallback | Used when the FCM `notification` block is missing. |
| `image_url` | Optional | Stored on the model. The local notification does not show it yet. |

Extra data keys are kept on `AppNotification.data`.

## Workflow A: add a notification type

1. Add the value to `NotificationType`. `fromName` maps unknown names to `system`.
2. Add user-facing labels to the app's string constants, not inline.
3. Backend sends `"type": "<exact enum name>"`.

No change to the FCM handlers is needed. The mapper and the enum cover it.

For a new first-class field, not just a `data` key:

1. Add it to `AppNotification`, including `props`.
2. Map it in `FcmMessageMapper.fromRemoteMessage()`.
3. Use it in the UI.

## Workflow B: tap navigates to a screen

1. The route must exist in the app's router.
2. The backend includes `data.route` with that path.
3. Taps already go through `onNotificationRoute`. Local notification taps use the payload, which is the route.

## Workflow C: unread badge

```dart
NotificationBlocSelector(
  onPressed: () => context.push('/notifications'),
)
```

The selector reads `NotificationState.unreadCount`, which is computed from the list. Do not store a separate count.

## Android setup

- Add the `POST_NOTIFICATIONS` permission to the manifest (Android 13 and later), and `INTERNET` for FCM in release builds.
- `flutter_local_notifications` v10 and later requires core library desugaring. Enable `coreLibraryDesugaringEnabled true` in `compileOptions` and add the `coreLibraryDesugaring` dependency to the app's Gradle file.
- The Google services plugin and `firebase_options.dart` come from the FlutterFire CLI (`flutterfire configure`). Do not hand-write them.

## Token and backend

- `FirebaseMessaging.instance.getToken()` gives the device token. Nothing in this pattern persists it or sends it to a server yet.
- To add registration: after sign-in, get the token, listen to `onTokenRefresh`, and POST the token from a use case or repository that receives its dependencies through the constructor.
- Keep network calls out of `FcmNotificationService` and the widgets.

## Do and don't

| Do | Don't |
|----|--------|
| Map `RemoteMessage` through `FcmMessageMapper` | Parse `RemoteMessage` in widgets or the Bloc |
| Put the navigation path in `data.route` | Add a second routing key without updating the mapper and the tap handlers |
| Match `type` to the enum name | Send display labels as `type` |
| Use `NotificationBlocSelector` for the badge | Duplicate the unread count in another Bloc |
| Keep the background handler top-level with `@pragma('vm:entry-point')` | Touch UI or the Bloc from the background isolate |
| Dedupe by notification id in the Bloc | Assume each push arrives once |

## Verify

Run the app on a device or emulator, then check:

1. Foreground message: a local notification appears, the item is in the list, and the badge increments.
2. Background message: a local notification appears.
3. Tapping a local or FCM notification opens the correct route, including when the app was closed.
4. The inbox list: unread state and mark-as-read update the badge.

Also run `flutter analyze` and `flutter test`.
