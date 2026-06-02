import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thuchanhbuoi3nhom3/main.dart';
import 'package:thuchanhbuoi3nhom3/features/profile/data/models/profile.dart';
import 'package:thuchanhbuoi3nhom3/features/profile/data/profile_database.dart';

void main() {
  testWidgets('creates and reads profile data through profile store', (
    WidgetTester tester,
  ) async {
    final store = _MemoryProfileDataSource();
    ProfileDatabase.active = store;
    addTearDown(() {
      ProfileDatabase.active = ProfileDatabase.instance;
    });
    await store.deleteAllProfiles();

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Orlando Diggs'), findsNothing);
    expect(find.text('Create profile'), findsOneWidget);
    expect(find.text('About me'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('edit-profile-button')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText).at(0), 'Nguyen Van A');
    await tester.enterText(
      find.byType(EditableText).at(3),
      'Flutter developer',
    );
    await tester.ensureVisible(find.text('SAVE'));
    await tester.tap(find.text('SAVE'));
    await tester.pumpAndSettle();

    expect(find.text('Profile information saved'), findsOneWidget);
    expect(find.text('Flutter developer'), findsOneWidget);
    expect(find.text('Work experience'), findsOneWidget);
  });
}

class _MemoryProfileDataSource implements ProfileDataSource {
  final List<UserProfile> _profiles = [];
  int _nextId = 1;

  @override
  Future<int> createProfile(UserProfile profile) async {
    final id = _nextId++;
    _profiles.add(profile.copyWith(id: id));
    return id;
  }

  @override
  Future<int> deleteProfile(int id) async {
    final before = _profiles.length;
    _profiles.removeWhere((profile) => profile.id == id);
    return before - _profiles.length;
  }

  @override
  Future<void> deleteAllProfiles() async {
    _profiles.clear();
  }

  @override
  Future<List<UserProfile>> readAllProfiles() async {
    return List.unmodifiable(_profiles.reversed);
  }

  @override
  Future<UserProfile?> readLatestProfile() async {
    if (_profiles.isEmpty) return null;
    return _profiles.last;
  }

  @override
  Future<UserProfile?> readProfile(int id) async {
    for (final profile in _profiles) {
      if (profile.id == id) return profile;
    }
    return null;
  }

  @override
  Future<int> updateProfile(UserProfile profile) async {
    final index = _profiles.indexWhere((item) => item.id == profile.id);
    if (index == -1) return 0;
    _profiles[index] = profile;
    return 1;
  }
}
