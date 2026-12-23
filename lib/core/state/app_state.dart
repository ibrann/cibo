import 'package:flutter/material.dart';

import '../../data/mock/mock_data.dart';
import '../../data/models/chat_message.dart';
import '../../data/models/gear_item.dart';
import '../../data/models/gear_kit.dart';
import '../../data/models/trip_event.dart';
import '../theme/app_colors.dart';

class AppState extends ChangeNotifier {
  AppState()
      : _kits = MockData.initialKits(),
        _trips = MockData.initialTrips(),
        _messages = MockData.initialMessages();

  String userName = 'Dea Ananda';
  String userEmail = 'deaananda@trailmail.id';
  String selectedLocation = MockData.locations.first;

  int activeTabIndex = 0;
  int previousTabIndex = 0;

  String selectedHomeCategory = 'Tents';
  String? selectedExploreTag;
  String searchQuery = '';

  String selectedKitId = 'kit-rinjani';
  int selectedTripDay = 15;

  final List<GearKit> _kits;
  final List<TripEvent> _trips;
  final List<ChatMessage> _messages;
  final Set<String> _bookedItemIds = <String>{};

  List<GearKit> get kits => List.unmodifiable(_kits);
  List<TripEvent> get trips => List.unmodifiable(_trips);
  List<ChatMessage> get messages => List.unmodifiable(_messages);
  Set<String> get bookedItemIds => Set.unmodifiable(_bookedItemIds);

  int get totalSavedItems =>
      _kits.fold(0, (sum, kit) => sum + kit.savedItemsCount);

  GearKit get selectedKit => _kits.firstWhere(
        (k) => k.id == selectedKitId,
        orElse: () => _kits.first,
      );

  String get firstName => userName.trim().split(' ').first.toUpperCase();

  void updateUser({String? name, String? email}) {
    if (name != null && name.trim().isNotEmpty) {
      userName = name.trim();
    }
    if (email != null && email.trim().isNotEmpty) {
      userEmail = email.trim();
    }
    notifyListeners();
  }

  void setLocation(String location) {
    selectedLocation = location;
    notifyListeners();
  }

  void setTab(int index) {
    if (index == activeTabIndex) return;
    previousTabIndex = activeTabIndex;
    activeTabIndex = index;
    notifyListeners();
  }

  void returnFromChat() {
    activeTabIndex = previousTabIndex == 3 ? 0 : previousTabIndex;
    notifyListeners();
  }

  void setHomeCategory(String category) {
    selectedHomeCategory = category;
    notifyListeners();
  }

  void toggleExploreTag(String tag) {
    selectedExploreTag = selectedExploreTag == tag ? null : tag;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    searchQuery = query;
    notifyListeners();
  }

  List<GearItem> get homeFilteredGear {
    final matches = MockData.gearItems
        .where((g) => g.category == selectedHomeCategory)
        .toList();
    if (matches.length >= 2) return matches;
    // Keep the horizontal shelf rich by padding with featured items.
    final extras = MockData.gearItems
        .where((g) => !matches.any((m) => m.id == g.id))
        .take(2 - matches.length);
    return [...matches, ...extras];
  }

  List<GearItem> get exploreFilteredGear {
    final q = searchQuery.trim().toLowerCase();
    return MockData.gearItems.where((item) {
      final matchesTag = selectedExploreTag == null ||
          item.tags.contains(selectedExploreTag);
      final matchesQuery = q.isEmpty ||
          item.name.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q) ||
          item.outpostName.toLowerCase().contains(q) ||
          item.specLabel.toLowerCase().contains(q);
      return matchesTag && matchesQuery;
    }).toList();
  }

  GearItem? findGearById(String id) {
    for (final item in MockData.gearItems) {
      if (item.id == id) return item;
    }
    return null;
  }

  void selectKit(String kitId) {
    selectedKitId = kitId;
    notifyListeners();
  }

  void createKit(String name, {bool useOrange = true}) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    final id = 'kit-${DateTime.now().millisecondsSinceEpoch}';
    final kit = GearKit(
      id: id,
      name: trimmed,
      accentColor: useOrange ? AppColors.primaryOrange : AppColors.forestOlive,
      coverAsset: useOrange
          ? 'assets/images/basecamp_cikole.png'
          : 'assets/images/stove_titanium.png',
      itemIds: const ['tent-alpine-2p'],
      savedItemsCount: 1,
      totalWeightKg: 1.8,
    );
    _kits.insert(0, kit);
    selectedKitId = id;
    notifyListeners();
  }

  void addItemToKit(String gearId, {String? kitId}) {
    final targetId = kitId ?? selectedKitId;
    final idx = _kits.indexWhere((k) => k.id == targetId);
    if (idx == -1) return;
    final kit = _kits[idx];
    if (kit.itemIds.contains(gearId)) return;
    final gear = findGearById(gearId);
    final addedWeightKg = (gear?.weightGrams ?? 0) / 1000.0;
    _kits[idx] = kit.copyWith(
      itemIds: [...kit.itemIds, gearId],
      savedItemsCount: kit.savedItemsCount + 1,
      totalWeightKg: double.parse(
        (kit.totalWeightKg + addedWeightKg).toStringAsFixed(1),
      ),
    );
    notifyListeners();
  }

  int totalDailyPriceForKit(GearKit kit) {
    return kit.itemIds.fold(0, (sum, id) {
      final item = findGearById(id);
      return sum + (item?.rentPricePerDay ?? 0);
    });
  }

  bool isBooked(String gearId) => _bookedItemIds.contains(gearId);

  void toggleBookItem(String gearId) {
    if (_bookedItemIds.contains(gearId)) {
      _bookedItemIds.remove(gearId);
    } else {
      _bookedItemIds.add(gearId);
    }
    notifyListeners();
  }

  void bookAllInSelectedKit() {
    for (final id in selectedKit.itemIds) {
      _bookedItemIds.add(id);
    }
    final nextOrder = 420 + _trips.length;
    _trips.insert(
      0,
      TripEvent(
        id: 'trip-${DateTime.now().millisecondsSinceEpoch}',
        dayOfMonth: selectedTripDay,
        dateLabel: 'DEC $selectedTripDay · PICKUP 08:00',
        title: '${selectedKit.name} — Full Kit Rental',
        details:
            'Order #CB-$nextOrder · Dago Outpost · ${selectedKit.itemIds.length} items booked',
        location: 'Dago Outpost Locker B2',
        orderCode: '#CB-$nextOrder',
        status: TripStatus.ready,
      ),
    );
    notifyListeners();
  }

  void selectTripDay(int day) {
    selectedTripDay = day;
    notifyListeners();
  }

  bool hasTripOnDay(int day) => _trips.any((t) => t.dayOfMonth == day);

  void addTrip({
    required String title,
    required String location,
    required int dayOfMonth,
    required String details,
  }) {
    final nextOrder = 420 + _trips.length;
    _trips.add(
      TripEvent(
        id: 'trip-${DateTime.now().millisecondsSinceEpoch}',
        dayOfMonth: dayOfMonth,
        dateLabel: 'DEC $dayOfMonth · SCHEDULED',
        title: title.trim(),
        details: details.trim().isEmpty
            ? 'Order #CB-$nextOrder · $location'
            : details.trim(),
        location: location.trim(),
        orderCode: '#CB-$nextOrder',
        status: TripStatus.scheduled,
      ),
    );
    selectedTripDay = dayOfMonth;
    notifyListeners();
  }

  void sendChatMessage(String text, {String? imageAsset, String? metaLabel}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty && imageAsset == null) return;
    final now = TimeOfDay.now();
    final timeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    _messages.add(
      ChatMessage(
        id: 'msg-${DateTime.now().millisecondsSinceEpoch}',
        sender: MessageSender.user,
        text: trimmed,
        timeLabel: timeStr,
        imageAsset: imageAsset,
        metaLabel: metaLabel,
        isRead: true,
      ),
    );
    notifyListeners();

    Future<void>.delayed(const Duration(milliseconds: 900), () {
      _messages.add(
        ChatMessage(
          id: 'reply-${DateTime.now().millisecondsSinceEpoch}',
          sender: MessageSender.specialist,
          text:
              'Got it! Our Bandung outpost team has noted your request for #CB-409. We will update your locker checklist shortly.',
          timeLabel: '$timeStr · CIBO Specialist',
        ),
      );
      notifyListeners();
    });
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found in widget tree');
    return scope!.notifier!;
  }
}
