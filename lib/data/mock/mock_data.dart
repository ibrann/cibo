import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../models/basecamp.dart';
import '../models/chat_message.dart';
import '../models/gear_item.dart';
import '../models/gear_kit.dart';
import '../models/trip_event.dart';

abstract final class MockData {
  static const List<String> homeCategories = [
    'Tents',
    'Cooking Gear',
    'Backpacks',
    'Camp',
    'Lighting',
  ];

  static const List<String> exploreQuickTags = [
    'Ultralight',
    'Family Camp',
    'Trail Run',
    'Survival',
  ];

  static const List<String> locations = [
    'Bandung, West Java',
    'Lembang, West Bandung',
    'Ciwidey, South Bandung',
    'Garut, West Java',
    'Yogyakarta, Central Java',
  ];

  static const List<GearItem> gearItems = [
    GearItem(
      id: 'tent-alpine-2p',
      name: 'Semut Alpine 2P Tent',
      shortName: 'Semut Alpine 2P',
      category: 'Tents',
      tags: ['Ultralight', 'Family Camp'],
      weightLabel: '1.8 kg',
      weightGrams: 1800,
      specLabel: '4-Season Ripstop',
      rentPricePerDay: 145,
      buyPriceLabel: 'Buy 3.2M',
      rating: 4.9,
      reviewCount: 94,
      outpostName: 'Lembang Hub',
      distanceKm: 6.8,
      availabilityBadge: '3 UNITS LEFT',
      imageAsset: 'assets/images/tent_alpine.png',
      description:
          'Built for high-wind ridges across Java and Lombok. Double-wall 20D silicone-coated ripstop nylon with aluminum DAC-style poles and rapid pitch clips.',
    ),
    GearItem(
      id: 'stove-ember-ti',
      name: 'Ember Titanium Stove',
      shortName: 'Ember Stove',
      category: 'Cooking Gear',
      tags: ['Ultralight', 'Survival'],
      weightLabel: '320 g',
      weightGrams: 320,
      specLabel: 'Windproof Burner',
      rentPricePerDay: 55,
      buyPriceLabel: 'Buy 890K',
      rating: 4.8,
      reviewCount: 72,
      outpostName: 'Dago Outpost',
      distanceKm: 2.1,
      availabilityBadge: 'AVAILABLE TODAY',
      imageAsset: 'assets/images/stove_titanium.png',
      description:
          'Precision micro-regulated titanium burner with windproof recessed head. Boils 500ml in 2m 20s even at 2,500m ASL.',
    ),
    GearItem(
      id: 'pack-ridge-45l',
      name: 'CIBO Ridge 45L Tactical Pack',
      shortName: 'CIBO Ridge 45L',
      category: 'Backpacks',
      tags: ['Ultralight', 'Trail Run', 'Survival'],
      weightLabel: '1.1 kg',
      weightGrams: 1100,
      specLabel: 'Waterproof Ripstop',
      rentPricePerDay: 95,
      buyPriceLabel: 'Buy 1.9M',
      rating: 4.9,
      reviewCount: 128,
      outpostName: 'Dago Outpost',
      distanceKm: 2.4,
      availabilityBadge: 'AVAILABLE TODAY',
      imageAsset: 'assets/images/pack_ridge.png',
      description:
          'Ergonomic 45L frame pack featuring weather-sealed Cordura ripstop, modular MOLLE lash points, and bottom sleeping-pad straps.',
    ),
    GearItem(
      id: 'tent-alpine-exp',
      name: 'Semut Alpine 2P Expedition',
      shortName: 'Alpine 2P Exp',
      category: 'Tents',
      tags: ['Family Camp', 'Survival'],
      weightLabel: '2.0 kg',
      weightGrams: 2000,
      specLabel: 'Aluminum Poles',
      rentPricePerDay: 145,
      buyPriceLabel: 'Buy 3.4M',
      rating: 4.8,
      reviewCount: 94,
      outpostName: 'Lembang Hub',
      distanceKm: 6.8,
      availabilityBadge: '3 UNITS LEFT',
      imageAsset: 'assets/images/tent_alpine.png',
      description:
          'Reinforced expedition edition with dual vestibules, reflective guy-lines, and seam-taped storm floor for multi-day alpine traverses.',
    ),
    GearItem(
      id: 'camp-deck-kit',
      name: 'Cikole Pine Deck Kit',
      shortName: 'Pine Deck Kit',
      category: 'Camp',
      tags: ['Family Camp'],
      weightLabel: '4.6 kg',
      weightGrams: 4600,
      specLabel: '2 Chairs + Tarp',
      rentPricePerDay: 120,
      buyPriceLabel: 'Buy 2.6M',
      rating: 4.9,
      reviewCount: 53,
      outpostName: 'Cikole Base',
      distanceKm: 14.0,
      availabilityBadge: 'READY NOW',
      imageAsset: 'assets/images/basecamp_cikole.png',
      description:
          'Complete comfort basecamp bundle: olive canvas shade tarp, two foldable aluminum camp chairs, and roll-top timber table.',
    ),
    GearItem(
      id: 'lamp-base-halo',
      name: 'Halo Warm Basecamp Lantern',
      shortName: 'Halo Lantern',
      category: 'Lighting',
      tags: ['Family Camp', 'Trail Run'],
      weightLabel: '240 g',
      weightGrams: 240,
      specLabel: 'IPX6 · 40h Battery',
      rentPricePerDay: 35,
      buyPriceLabel: 'Buy 480K',
      rating: 4.7,
      reviewCount: 61,
      outpostName: 'Dago Outpost',
      distanceKm: 2.4,
      availabilityBadge: 'AVAILABLE TODAY',
      imageAsset: 'assets/images/basecamp_ranca.png',
      description:
          'Stepless warm amber dimming lantern with USB-C power bank output and magnetic hanger for tents and ridge shelters.',
    ),
  ];

  static const List<Basecamp> basecamps = [
    Basecamp(
      id: 'cikole-pine',
      name: 'Cikole Pine Ridge',
      location: 'Lembang',
      elevationMeters: 1420,
      distanceKm: 14,
      pricePerNightK: 85,
      statusBadge: 'OPEN',
      imageAsset: 'assets/images/basecamp_cikole.png',
      temperatureC: 16,
      condition: 'DRY DECK',
      description:
          'Elevated timber tent decks nestled under tall Merkusii pines in Lembang. Ideal for sunrise coffee and beginner-friendly weekend shakedowns.',
      amenities: ['Timber Decks', 'Hot Shower', 'Gear Locker', 'Campfire Pit'],
    ),
    Basecamp(
      id: 'ranca-upas',
      name: 'Ranca Upas Highland',
      location: 'Ciwidey',
      elevationMeters: 1700,
      distanceKm: 38,
      pricePerNightK: 95,
      statusBadge: '4 SPOTS',
      imageAsset: 'assets/images/basecamp_ranca.png',
      temperatureC: 12,
      condition: 'MISTY VALLEY',
      description:
          'Wide highland meadow famous for morning fog, deer sanctuary trails, and cold-weather tent testing under clear southern skies.',
      amenities: ['Hot Springs', 'Parking Access', 'Guide Post', 'Water Point'],
    ),
  ];

  static const List<OutpostPin> outpostPins = [
    OutpostPin(
      id: 'dago',
      name: 'Dago Outpost',
      area: 'Central Bandung · Locker B4',
      gearCount: 42,
      xFraction: 0.32,
      yFraction: 0.56,
      isPrimary: true,
    ),
    OutpostPin(
      id: 'lembang',
      name: 'Lembang Hub',
      area: 'North Ridge · Cikole Gate',
      gearCount: 28,
      xFraction: 0.65,
      yFraction: 0.42,
      isPrimary: true,
    ),
    OutpostPin(
      id: 'ciwidey',
      name: 'Ciwidey Station',
      area: 'South Basin · Ranca Upas',
      gearCount: 19,
      xFraction: 0.78,
      yFraction: 0.74,
      isPrimary: false,
    ),
  ];

  static List<GearKit> initialKits() => [
        const GearKit(
          id: 'kit-rinjani',
          name: 'Weekend Rinjani Setup',
          accentColor: AppColors.primaryOrange,
          coverAsset: 'assets/images/tent_alpine.png',
          itemIds: ['tent-alpine-2p', 'stove-ember-ti', 'pack-ridge-45l'],
          savedItemsCount: 6,
          totalWeightKg: 4.2,
        ),
        const GearKit(
          id: 'kit-solo',
          name: 'Ultralight Solo Gear',
          accentColor: AppColors.forestOlive,
          coverAsset: 'assets/images/pack_ridge.png',
          itemIds: ['pack-ridge-45l', 'stove-ember-ti'],
          savedItemsCount: 5,
          totalWeightKg: 2.1,
        ),
      ];

  static List<TripEvent> initialTrips() => [
        const TripEvent(
          id: 'trip-cikole',
          dayOfMonth: 15,
          dateLabel: 'DEC 15 · PICKUP 08:00',
          title: 'Cikole Pine Forest Camp — Tent & Stove Rental',
          details: 'Order #CB-409 · Dago Outpost Locker B4 · Semut 2P + Ember Stove',
          location: 'Dago Outpost Locker B4',
          orderCode: '#CB-409',
          status: TripStatus.ready,
        ),
        const TripEvent(
          id: 'trip-papandayan',
          dayOfMonth: 18,
          dateLabel: 'DEC 18–20 · 3 DAYS',
          title: 'Mt. Papandayan Crater Expedition',
          details: 'Ridge 45L Pack + Ultralight Sleep Pad · Guide Briefing 06:30',
          location: 'Cisurupan Basecamp, Garut',
          orderCode: '#CB-412',
          status: TripStatus.scheduled,
        ),
        const TripEvent(
          id: 'trip-rinjani-prep',
          dayOfMonth: 19,
          dateLabel: 'DEC 19 · SHAKEDOWN',
          title: 'Rinjani Pack Weight Check',
          details: 'Trail Guide session at Lembang Hub · Confirm fuel canister count',
          location: 'Lembang Hub',
          orderCode: '#CB-415',
          status: TripStatus.scheduled,
        ),
      ];

  static List<ChatMessage> initialMessages() => [
        const ChatMessage(
          id: 'm1',
          sender: MessageSender.specialist,
          text:
              'Morning Dea! Ready for Cikole? Here is Zone B campsite setup with the Alpine 2P tent this morning.',
          timeLabel: '09:12 · CIBO Specialist',
          imageAsset: 'assets/images/basecamp_cikole.png',
          metaLabel: 'CIKOLE ZONE B · 16°C · DRY DECK',
        ),
        const ChatMessage(
          id: 'm2',
          sender: MessageSender.user,
          text:
              'Looks awesome! Can I add the Ember Titanium Stove + 230g fuel canister to pickup #CB-409?',
          timeLabel: '09:15',
          isRead: true,
        ),
        const ChatMessage(
          id: 'm3',
          sender: MessageSender.specialist,
          text:
              'Added to your Dago locker! Total pack weight is now 2.4 kg. Ready for 08:00 pickup.',
          timeLabel: '09:16 · CIBO Specialist',
        ),
      ];
}
