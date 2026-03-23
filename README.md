# my_stocks

A demo Flutter Project to swap stock position in the list.

## Approach

- The project follows BLOC with clean architecture principles, creating feature specific folders, followed by 3 distinct sublayers, decoupling business logic, data source handling and ui& state management.

- For State Management I have used bloc which handles user events and triggers business logic based on the event, and updates the state to reflect it on the UI.

- To make the UI responsive. I have used `flutter_screenutil` package.

- For Navigation, created a centralized singleton NavigationService, which helps to enable navigation from anywhere without the need of BuildContext. Also have created NamedRoutes and route generator which used PageRouteBuilder for uniform and custom page transition.

- Now, for the swapping and updating the Watchlist. I have created a local `_draftItems` to save the changes locally until it is saved using the Save Watchlist CTA.

- For Reordering the watchlist item. I have used the `reorderables` package.

### Watchlist Tabs
- Multiple watchlists are displayed as tabs using a `TabBar` / `TabBarView`.
- The active tab index is persisted in the BLoC state (`WatchlistLoaded.selectedIndex`), so it survives widget rebuilds.
- The `TabController` is kept in sync bi-directionally: user swipes update the BLoC, and BLoC state changes animate the tab.

### Edit & Reorder Watchlist
- Tapping **Sort by** on any watchlist tab navigates to `EditWatchlistScreen`, passing the watchlist ID as a route argument.
- The edit screen creates a **local draft copy** of the items list using `setState`, so reordering is instant and non-destructive until the user taps **Save Watchlist**.
- On save, a `SaveWatchlistOrder` event is dispatched to the BLoC, which replaces the items list for that watchlist in the global state. The screen then pops via `NavigationService`.
- The `ReorderableListView` uses `ValueKey` on each item to correctly identify items during reorder operations.


## Project Structure

lib/
├─ main.dart # App entry point; BlocProvider setup, theme, routing
│
├── core/
│ ├── navigation/
│ │ ├── app_routes.dart # Named route string constants
│ │ ├── navigation_service.dart # Singleton navigator helper (context-free navigation)
│ │ ├── route_generator.dart # Route factory with fade transitions
│ │ └── no_route_screen.dart # Fallback screen for unknown routes
│ └── widgets/
│ └── screen_header.dart # (Unused — scaffolded for future shared header)
│
└── features/
└── watchlist/
├── domain/
│ └── entities/
│ ├── watchlist.dart # Watchlist entity (id, name, items)
│ └── watchlist_item.dart # WatchlistItem entity (price, change, segment, etc.)
│
├── data/
│ ├── models/
│ │ └── watchlist_item_model.dart # Extends WatchlistItem; adds fromJson/toJson
│ └── mock/
│ └── watchlist_mock.dart # In-memory mock data (3 watchlists, 17 items)
│
└── presentation/
├── bloc/
│ ├── watchlist_bloc.dart # Event handlers: load, select tab, save order
│ ├── watchlist_event.dart # LoadWatchlists | SelectWatchlistTab | SaveWatchlistOrder
│ └── watchlist_state.dart # WatchlistInitial | WatchlistLoading | WatchlistLoaded | WatchlistError
│
├── screens/
│ ├── watchlist_screen.dart # Root watchlist screen (hosts WatchlistTabWidget)
│ └── edit_watchlist_screen.dart # Reorder screen with local draft state + Save button
│
└── widgets/
├── watchlist_tab_widget.dart # TabBar + TabBarView; syncs TabController with BLoC
├── watchlist_widget.dart # ListView of WatchlistCards
├── watchlist_card.dart # Displays name, price (green/red), exchange, change%
├── reorderable_watchlist.dart # ReorderableListView wrapper


## Additional Details
-  I have used a mock watchlist data stored locally in `lib/features/watchlist/data/mock/watchlist_mock.dart` to replicate the UI.

- The Delete icon functionality is not added yet. As it was not the focus right now. Also have skipped few UI that were independent from the given task. 

