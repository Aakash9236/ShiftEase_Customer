import 'package:customer_app/core/core.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bookings/data/customer_bookings_repository.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../notifications/data/notifications_reviews_repository.dart';
import '../../profile/data/customer_profile_repository.dart';

/// Controls the active bottom navigation tab in [CustomerShellScreen].
class CustomerNavCubit extends Cubit<int> {
  CustomerNavCubit([super.initialIndex = 0]);

  void selectTab(int index) {
    final safe = index.clamp(0, 3);
    if (safe != state) emit(safe);
  }
}

class HomeCatalogState extends Equatable {
  const HomeCatalogState({
    this.loading = true,
    this.loadingServices = false,
    this.error,
    this.cities = const <CityModel>[],
    this.selectedCityId,
    this.addresses = const <UserAddressModel>[],
    this.categories = const <ServiceCategoryModel>[],
    this.selectedCategoryId,
    this.searchQuery = '',
    this.services = const <ServiceItemModel>[],
    this.nearbyPartners = const <NearbyPartnerModel>[],
    this.activeBooking,
  });

  final bool loading;
  final bool loadingServices;
  final Object? error;
  final List<CityModel> cities;
  final String? selectedCityId;
  final List<UserAddressModel> addresses;
  final List<ServiceCategoryModel> categories;
  final String? selectedCategoryId;
  final String searchQuery;
  final List<ServiceItemModel> services;
  final List<NearbyPartnerModel> nearbyPartners;
  final BookingModel? activeBooking;

  UserAddressModel? get defaultAddress =>
      addresses.where((a) => a.isDefault).firstOrNull ?? addresses.firstOrNull;

  List<ServiceItemModel> get filteredServices {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return services;
    return services
        .where(
          (s) =>
              s.serviceName.toLowerCase().contains(q) ||
              (s.description?.toLowerCase().contains(q) ?? false),
        )
        .toList();
  }

  HomeCatalogState copyWith({
    bool? loading,
    bool? loadingServices,
    Object? error,
    bool clearError = false,
    List<CityModel>? cities,
    String? selectedCityId,
    bool clearCityId = false,
    List<UserAddressModel>? addresses,
    List<ServiceCategoryModel>? categories,
    String? selectedCategoryId,
    bool clearCategoryId = false,
    String? searchQuery,
    List<ServiceItemModel>? services,
    List<NearbyPartnerModel>? nearbyPartners,
    BookingModel? activeBooking,
    bool clearActiveBooking = false,
  }) {
    return HomeCatalogState(
      loading: loading ?? this.loading,
      loadingServices: loadingServices ?? this.loadingServices,
      error: clearError ? null : (error ?? this.error),
      cities: cities ?? this.cities,
      selectedCityId: clearCityId ? null : (selectedCityId ?? this.selectedCityId),
      addresses: addresses ?? this.addresses,
      categories: categories ?? this.categories,
      selectedCategoryId:
          clearCategoryId ? null : (selectedCategoryId ?? this.selectedCategoryId),
      searchQuery: searchQuery ?? this.searchQuery,
      services: services ?? this.services,
      nearbyPartners: nearbyPartners ?? this.nearbyPartners,
      activeBooking:
          clearActiveBooking ? null : (activeBooking ?? this.activeBooking),
    );
  }

  @override
  List<Object?> get props => [
        loading,
        loadingServices,
        error,
        cities,
        selectedCityId,
        addresses,
        categories,
        selectedCategoryId,
        searchQuery,
        services,
        nearbyPartners,
        activeBooking,
      ];
}

class HomeCatalogCubit extends Cubit<HomeCatalogState> {
  HomeCatalogCubit({
    required LocationsRepository locationsRepo,
    required CatalogRepository catalogRepo,
    required CustomerBookingsRepository bookingsRepo,
  })  : _locationsRepo = locationsRepo,
        _catalogRepo = catalogRepo,
        _bookingsRepo = bookingsRepo,
        super(const HomeCatalogState());

  final LocationsRepository _locationsRepo;
  final CatalogRepository _catalogRepo;
  final CustomerBookingsRepository _bookingsRepo;

  Future<void> loadAll() async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final results = await Future.wait([
        _locationsRepo.getActiveCities(),
        _locationsRepo.getMyAddresses().catchError((_) => const <UserAddressModel>[]),
        _catalogRepo.getCategories(),
        _bookingsRepo.listBookings(page: 1).catchError(
              (_) => const PaginatedResult<BookingModel>(
                items: [],
                meta: PaginationMeta(total: 0, page: 1, limit: 20, totalPages: 1),
              ),
            ),
      ]);

      final cities = results[0] as List<CityModel>;
      final addresses = results[1] as List<UserAddressModel>;
      final categories = results[2] as List<ServiceCategoryModel>;
      final bookingsPage = results[3] as PaginatedResult<BookingModel>;

      final cityId = state.selectedCityId ??
          (cities.isNotEmpty ? cities.first.id : null);
      final defaultAddr =
          addresses.where((a) => a.isDefault).firstOrNull ?? addresses.firstOrNull;
      final activeBooking = bookingsPage.items
          .where((b) => !{'COMPLETED', 'CANCELLED'}.contains(b.bookingStatus))
          .firstOrNull;

      final services = await _catalogRepo.getServices(
        categoryId: state.selectedCategoryId,
        cityId: cityId,
      );

      var nearby = const <NearbyPartnerModel>[];
      if (defaultAddr != null) {
        try {
          nearby = await _catalogRepo.findNearbyPartners(
            latitude: defaultAddr.latitude,
            longitude: defaultAddr.longitude,
          );
        } catch (_) {}
      }

      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            clearError: true,
            cities: cities,
            selectedCityId: cityId,
            addresses: addresses,
            categories: categories,
            services: services,
            nearbyPartners: nearby,
            activeBooking: activeBooking,
            clearActiveBooking: activeBooking == null,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(loading: false, error: e));
      }
    }
  }

  Future<void> selectCity(String? cityId) async {
    emit(state.copyWith(selectedCityId: cityId, loadingServices: true));
    try {
      final services = await _catalogRepo.getServices(
        categoryId: state.selectedCategoryId,
        cityId: cityId,
      );
      if (!isClosed) {
        emit(state.copyWith(services: services, loadingServices: false));
      }
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(loadingServices: false, error: e));
      }
    }
  }

  Future<void> selectCategory(String? categoryId) async {
    final next = state.selectedCategoryId == categoryId ? null : categoryId;
    emit(
      state.copyWith(
        selectedCategoryId: next,
        clearCategoryId: next == null,
        loadingServices: true,
      ),
    );
    try {
      final services = await _catalogRepo.getServices(
        categoryId: next,
        cityId: state.selectedCityId,
      );
      if (!isClosed) {
        emit(state.copyWith(services: services, loadingServices: false));
      }
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(loadingServices: false, error: e));
      }
    }
  }

  void setSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }
}

class BookingsListState extends Equatable {
  const BookingsListState({
    this.loading = true,
    this.error,
    this.items = const <BookingModel>[],
    this.meta = const PaginationMeta(total: 0, page: 1, limit: 20, totalPages: 1),
    this.page = 1,
    this.statusFilter,
  });

  final bool loading;
  final Object? error;
  final List<BookingModel> items;
  final PaginationMeta meta;
  final int page;
  final String? statusFilter;

  BookingsListState copyWith({
    bool? loading,
    Object? error,
    bool clearError = false,
    List<BookingModel>? items,
    PaginationMeta? meta,
    int? page,
    String? statusFilter,
    bool clearStatus = false,
  }) {
    return BookingsListState(
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      items: items ?? this.items,
      meta: meta ?? this.meta,
      page: page ?? this.page,
      statusFilter: clearStatus ? null : (statusFilter ?? this.statusFilter),
    );
  }

  @override
  List<Object?> get props => [loading, error, items, meta, page, statusFilter];
}

class BookingsListCubit extends Cubit<BookingsListState> {
  BookingsListCubit(this._repo) : super(const BookingsListState());

  final CustomerBookingsRepository _repo;

  Future<void> load({
    int? page,
    String? statusFilter,
    bool updateStatus = false,
  }) async {
    final targetPage = page ?? state.page;
    final targetStatus = updateStatus ? statusFilter : state.statusFilter;

    emit(
      state.copyWith(
        loading: true,
        clearError: true,
        page: targetPage,
        statusFilter: targetStatus,
        clearStatus: targetStatus == null,
      ),
    );

    try {
      final res = await _repo.listBookings(page: targetPage, status: targetStatus);
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            clearError: true,
            items: res.items,
            meta: res.meta,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) emit(state.copyWith(loading: false, error: e));
    }
  }
}

class NotificationsState extends Equatable {
  const NotificationsState({
    this.loading = true,
    this.error,
    this.items = const <AppNotificationModel>[],
    this.meta = const PaginationMeta(total: 0, page: 1, limit: 20, totalPages: 1, unreadCount: 0),
  });

  final bool loading;
  final Object? error;
  final List<AppNotificationModel> items;
  final PaginationMeta meta;

  NotificationsState copyWith({
    bool? loading,
    Object? error,
    bool clearError = false,
    List<AppNotificationModel>? items,
    PaginationMeta? meta,
  }) {
    return NotificationsState(
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      items: items ?? this.items,
      meta: meta ?? this.meta,
    );
  }

  @override
  List<Object?> get props => [loading, error, items, meta];
}

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._repo) : super(const NotificationsState());

  final NotificationsReviewsRepository _repo;

  Future<void> load({int page = 1}) async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final res = await _repo.listNotifications(page: page);
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            clearError: true,
            items: res.items,
            meta: res.meta,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) emit(state.copyWith(loading: false, error: e));
    }
  }

  Future<void> markRead(String id) async {
    await _repo.markRead(id);
    await load();
  }

  Future<void> markAllRead() async {
    await _repo.markAllRead();
    await load();
  }
}

class CustomerProfileState extends Equatable {
  const CustomerProfileState({
    this.loading = true,
    this.error,
    this.profile,
    this.addresses = const <UserAddressModel>[],
  });

  final bool loading;
  final Object? error;
  final CustomerProfileModel? profile;
  final List<UserAddressModel> addresses;

  CustomerProfileState copyWith({
    bool? loading,
    Object? error,
    bool clearError = false,
    CustomerProfileModel? profile,
    List<UserAddressModel>? addresses,
  }) {
    return CustomerProfileState(
      loading: loading ?? this.loading,
      error: clearError ? null : (error ?? this.error),
      profile: profile ?? this.profile,
      addresses: addresses ?? this.addresses,
    );
  }

  @override
  List<Object?> get props => [loading, error, profile, addresses];
}

class CustomerProfileCubit extends Cubit<CustomerProfileState> {
  CustomerProfileCubit({
    required CustomerProfileRepository profileRepo,
    required LocationsRepository locationsRepo,
  })  : _profileRepo = profileRepo,
        _locationsRepo = locationsRepo,
        super(const CustomerProfileState());

  final CustomerProfileRepository _profileRepo;
  final LocationsRepository _locationsRepo;

  Future<void> load() async {
    emit(state.copyWith(loading: true, clearError: true));
    try {
      CustomerProfileModel? prof;
      try {
        prof = await _profileRepo.getProfile();
      } on NotFoundException {
        prof = null;
      }
      final addrs = await _locationsRepo.getMyAddresses().catchError(
            (_) => const <UserAddressModel>[],
          );
      if (!isClosed) {
        emit(
          state.copyWith(
            loading: false,
            clearError: true,
            profile: prof,
            addresses: addrs,
          ),
        );
      }
    } catch (e) {
      if (!isClosed) emit(state.copyWith(loading: false, error: e));
    }
  }

  Future<void> refreshAddresses() async {
    try {
      final addrs = await _locationsRepo.getMyAddresses();
      if (!isClosed) {
        emit(state.copyWith(addresses: addrs, clearError: true));
      }
    } catch (e) {
      if (!isClosed) emit(state.copyWith(error: e));
    }
  }
}
