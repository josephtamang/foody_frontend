import 'package:flutter/foundation.dart';
import '../../domain/entities/announcement.dart';
import '../../domain/usecases/get_all_announcements.dart';
import '../../domain/usecases/get_active_announcements.dart';
import '../../domain/usecases/create_announcement.dart';
import '../../domain/usecases/update_announcement.dart';
import '../../domain/usecases/delete_announcement.dart';

class AnnouncementProvider extends ChangeNotifier {
  final GetAllAnnouncementsUseCase getAllAnnouncementsUseCase;
  final GetActiveAnnouncementsUseCase getActiveAnnouncementsUseCase;
  final CreateAnnouncementUseCase createAnnouncementUseCase;
  final UpdateAnnouncementUseCase updateAnnouncementUseCase;
  final DeleteAnnouncementUseCase deleteAnnouncementUseCase;

  AnnouncementProvider({
    required this.getAllAnnouncementsUseCase,
    required this.getActiveAnnouncementsUseCase,
    required this.createAnnouncementUseCase,
    required this.updateAnnouncementUseCase,
    required this.deleteAnnouncementUseCase,
  });

  List<Announcement> _announcements = [];
  bool _isLoading = false;
  String? _error;

  List<Announcement> get announcements => _announcements;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Stats
  int get totalCount => _announcements.length;
  int get activeCount => _announcements.where((a) => a.isActive && !a.isExpired).length;
  int get pinnedCount => _announcements.where((a) => a.isPinned).length;
  int get hiddenCount => _announcements.where((a) => !a.isActive || a.isExpired).length;

  Future<void> loadAllAnnouncements() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _announcements = await getAllAnnouncementsUseCase();
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadActiveAnnouncements() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _announcements = await getActiveAnnouncementsUseCase();
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createAnnouncement({
    required String title,
    required String body,
    required String type,
    required bool isPinned,
    required bool isActive,
    DateTime? expiresAt,
    required Function onSuccess,
    required Function(String) onError,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final announcement = await createAnnouncementUseCase(
        title: title,
        body: body,
        type: type,
        isPinned: isPinned,
        isActive: isActive,
        expiresAt: expiresAt,
      );

      _announcements.insert(0, announcement);
      _isLoading = false;
      notifyListeners();

      onSuccess();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      onError(e.toString());
    }
  }

  Future<void> updateAnnouncement({
    required String id,
    required String title,
    required String body,
    required String type,
    required bool isPinned,
    required bool isActive,
    DateTime? expiresAt,
    required Function onSuccess,
    required Function(String) onError,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final announcement = await updateAnnouncementUseCase(
        id: id,
        title: title,
        body: body,
        type: type,
        isPinned: isPinned,
        isActive: isActive,
        expiresAt: expiresAt,
      );

      final index = _announcements.indexWhere((a) => a.id == id);
      if (index != -1) {
        _announcements[index] = announcement;
      }

      _isLoading = false;
      notifyListeners();

      onSuccess();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      onError(e.toString());
    }
  }

  Future<void> deleteAnnouncement({
    required String id,
    required Function onSuccess,
    required Function(String) onError,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      await deleteAnnouncementUseCase(id);

      _announcements.removeWhere((a) => a.id == id);

      _isLoading = false;
      notifyListeners();

      onSuccess();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      onError(e.toString());
    }
  }
}
