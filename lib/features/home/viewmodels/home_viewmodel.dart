import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/streamer_model.dart';

class HomeState {
  final String selectedCategory;
  final String selectedCountry;
  final List<StreamerModel> streamers;

  HomeState({
    required this.selectedCategory,
    required this.selectedCountry,
    required this.streamers,
  });

  HomeState copyWith({
    String? selectedCategory,
    String? selectedCountry,
    List<StreamerModel>? streamers,
  }) {
    return HomeState(
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      streamers: streamers ?? this.streamers,
    );
  }
}

class HomeViewModel extends StateNotifier<HomeState> {
  HomeViewModel()
    : super(
        HomeState(
          selectedCategory: 'Stream',
          selectedCountry: 'Global',
          streamers: _mockStreamers,
        ),
      );

  final List<String> categories = const ['Stream', 'Hot', 'Follow'];

  final List<Map<String, String>> countries = const [
    {'name': 'Global', 'flag': '🌐'},
    {'name': 'India', 'flag': '🇮🇳'},
    {'name': 'Philippines', 'flag': '🇵🇭'},
    {'name': 'Brazil', 'flag': '🇧🇷'},
    {'name': 'USA', 'flag': '🇺🇸'},
    {'name': 'Japan', 'flag': '🇯🇵'},
  ];

  static final List<StreamerModel> _mockStreamers = [
    StreamerModel(
      id: '1',
      name: 'Sofia Chen',
      viewerCount: '8.2K',
      country: 'Philippines',
      flagEmoji: '🇵🇭',
      imageUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80',
      avatarUrl:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=100&q=80',
    ),
    StreamerModel(
      id: '2',
      name: 'Priya Sharma',
      viewerCount: '15.4K',
      country: 'India',
      flagEmoji: '🇮🇳',
      imageUrl:
          'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=400&q=80',
      avatarUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=100&q=80',
      isFollowing: true,
    ),
    StreamerModel(
      id: '3',
      name: 'Isabella Silva',
      viewerCount: '5.1K',
      country: 'Brazil',
      flagEmoji: '🇧🇷',
      imageUrl:
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=400&q=80',
      avatarUrl:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=100&q=80',
    ),
    StreamerModel(
      id: '4',
      name: 'Ami Tanaka',
      viewerCount: '21.0K',
      country: 'Japan',
      flagEmoji: '🇯🇵',
      imageUrl:
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=400&q=80',
      avatarUrl:
          'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?auto=format&fit=crop&w=100&q=80',
    ),
    StreamerModel(
      id: '5',
      name: 'Jessica Vance',
      viewerCount: '9.7K',
      country: 'USA',
      flagEmoji: '🇺🇸',
      imageUrl:
          'https://images.unsplash.com/photo-1548142813-c348350df52b?auto=format&fit=crop&w=400&q=80',
      avatarUrl:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=100&q=80',
    ),
    StreamerModel(
      id: '6',
      name: 'Maria Santos',
      viewerCount: '12.3K',
      country: 'Philippines',
      flagEmoji: '🇵🇭',
      imageUrl:
          'https://images.unsplash.com/photo-1502685104226-ee32379fefbe?auto=format&fit=crop&w=400&q=80',
      avatarUrl:
          'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&w=100&q=80',
    ),
    StreamerModel(
      id: '7',
      name: 'Rohan Gupta',
      viewerCount: '3.8K',
      country: 'India',
      flagEmoji: '🇮🇳',
      imageUrl:
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
      avatarUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=100&q=80',
    ),
    StreamerModel(
      id: '8',
      name: 'Lucas Souza',
      viewerCount: '7.9K',
      country: 'Brazil',
      flagEmoji: '🇧🇷',
      imageUrl:
          'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?auto=format&fit=crop&w=400&q=80',
      avatarUrl:
          'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=100&q=80',
    ),
  ];

  List<StreamerModel> get filteredStreamers {
    List<StreamerModel> list = state.streamers;

    if (state.selectedCategory == 'Follow') {
      list = list.where((element) => element.isFollowing).toList();
    } else if (state.selectedCategory == 'Hot') {
      list = List.from(list)
        ..sort((a, b) => b.viewerCount.compareTo(a.viewerCount));
    }

    if (state.selectedCountry != 'Global') {
      list = list
          .where((element) => element.country == state.selectedCountry)
          .toList();
    }

    return list;
  }

  void selectCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  void selectCountry(String country) {
    state = state.copyWith(selectedCountry: country);
  }

  void toggleFollow(String id) {
    state = state.copyWith(
      streamers: state.streamers.map((element) {
        if (element.id == id) {
          return element.copyWith(isFollowing: !element.isFollowing);
        }
        return element;
      }).toList(),
    );
  }
}
