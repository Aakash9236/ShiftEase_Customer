/// Exact REST endpoints exposed by `service-platform-backend` (`/api/v1`).
class ApiPaths {
  ApiPaths._();

  // Health
  static const String health = '/health';
  static const String healthDatabase = '/health/database';

  // Auth
  static const String otpRequest = '/auth/otp/request';
  static const String otpVerify = '/auth/otp/verify';
  static const String authRefresh = '/auth/refresh';
  static const String switchRole = '/auth/switch-role';
  static const String logout = '/auth/logout';
  static const String logoutAll = '/auth/logout-all';
  static const String authMe = '/auth/me';

  // Users & Addresses
  static const String usersMe = '/users/me';
  static const String userRoles = '/users/me/roles';
  static const String addresses = '/users/me/addresses';
  static String addressById(String id) => '/users/me/addresses/$id';
  static String addressDefault(String id) => '/users/me/addresses/$id/default';

  // Customers
  static const String customerProfile = '/customers/profile';

  // Locations
  static const String cities = '/locations/cities';
  static String cityAreas(String cityId) => '/locations/cities/$cityId/areas';

  // Services & Pricing
  static const String serviceCategories = '/services/categories';
  static const String services = '/services';
  static String serviceRateCards(String serviceId) => '/services/$serviceId/rate-cards';
  static const String pricingRules = '/services/pricing-rules';
  static const String coupons = '/services/coupons';
  static const String validateCoupon = '/services/coupons/validate';
  static const String estimateFare = '/services/estimate';
  static const String pricingEstimateAlias = '/pricing/estimate';
  static const String couponsApplyAlias = '/coupons/apply';

  // Shifting Catalog
  static const String shiftingInventory = '/shifting/inventory';
  static const String shiftingInventoryCategories = '/shifting/inventory-categories';
  static const String shiftingInventoryItems = '/shifting/inventory-items';
  static const String shiftingVehicleTypes = '/shifting/vehicle-types';

  // Bookings & Dispatch
  static const String bookings = '/bookings';
  static const String bookingHomeService = '/bookings/home-services';
  static const String bookingShifting = '/bookings/shifting';
  static const String bookingVehicleRental = '/bookings/vehicle-rental';
  static String bookingById(String id) => '/bookings/$id';
  static String bookingCancel(String id) => '/bookings/$id/cancel';
  static String bookingStatus(String id) => '/bookings/$id/status';
  static String bookingDispatch(String id) => '/bookings/$id/dispatch';

  static const String partnerOffers = '/bookings/dispatch/offers';
  static String acceptPartnerOffer(String assignmentId) =>
      '/bookings/dispatch/offers/$assignmentId/accept';
  static String rejectPartnerOffer(String assignmentId) =>
      '/bookings/dispatch/offers/$assignmentId/reject';

  static const String workerOffers = '/bookings/dispatch/worker-offers';
  static String acceptWorkerOffer(String assignmentId) =>
      '/bookings/dispatch/worker-offers/$assignmentId/accept';
  static String rejectWorkerOffer(String assignmentId) =>
      '/bookings/dispatch/worker-offers/$assignmentId/reject';

  // Tracking
  static const String trackingAvailability = '/tracking/availability';
  static const String trackingLocation = '/tracking/location';
  static String bookingLiveTracking(String bookingId) => '/tracking/bookings/$bookingId/live';
  static const String trackingNearby = '/tracking/nearby';

  // Payments & Partner Wallet
  static const String initiatePayment = '/payments/initiate';
  static String capturePayment(String id) => '/payments/$id/capture';
  static String bookingPayments(String bookingId) => '/payments/bookings/$bookingId';
  static String refundPayment(String id) => '/payments/$id/refund';
  static const String partnerWallet = '/payments/wallet';
  static const String partnerWalletWithdraw = '/payments/wallet/withdraw';

  // Notifications & Reviews
  static const String notifications = '/notifications';
  static const String notificationsReadAll = '/notifications/read-all';
  static String notificationRead(String id) => '/notifications/$id/read';
  static const String reviews = '/notifications/reviews';
  static String reviewsForUser(String userId) => '/notifications/reviews/users/$userId';
  static String reviewsForBooking(String bookingId) => '/notifications/reviews/bookings/$bookingId';

  // Partners Self-Service
  static const String partnerOnboarding = '/partners/onboarding';
  static const String partnerProfile = '/partners/profile';
  static const String partnerDocuments = '/partners/documents';
  static const String partnerSkills = '/partners/skills';
  static const String partnerServiceAreas = '/partners/service-areas';

  // Partner Fleet Vehicles
  static const String vehicleTypesPublic = '/partners/vehicles/types';
  static const String partnerVehicles = '/partners/vehicles';
  static String partnerVehicleById(String id) => '/partners/vehicles/$id';
  static String partnerVehiclePrimary(String id) => '/partners/vehicles/$id/primary';
  static String partnerVehicleStatus(String id) => '/partners/vehicles/$id/status';
  static String partnerVehicleDocuments(String id) => '/partners/vehicles/$id/documents';
  static String partnerVehicleDocumentFile(String vehicleId, String docId) =>
      '/partners/vehicles/$vehicleId/documents/$docId/file';

  // Partner Fleet Drivers
  static const String partnerDriverInvitations = '/partners/drivers/invitations';
  static String partnerDriverInvitationById(String id) => '/partners/drivers/invitations/$id';
  static String revokePartnerDriverInvitation(String id) =>
      '/partners/drivers/invitations/$id/revoke';
  static const String partnerDriverAffiliations = '/partners/drivers/affiliations';
  static String terminatePartnerDriverAffiliation(String id) =>
      '/partners/drivers/affiliations/$id/terminate';
  static const String partnerDriverAssignments = '/partners/drivers/assignments';
  static String partnerDriverAssignmentById(String id) => '/partners/drivers/assignments/$id';
  static String cancelPartnerDriverAssignment(String id) =>
      '/partners/drivers/assignments/$id/cancel';
  static String approveDriverCancellation(String id) =>
      '/partners/drivers/assignments/$id/approve-cancellation';

  // Partner Workers
  static const String partnerWorkerInvitations = '/partners/workers/invitations';
  static String partnerWorkerInvitationById(String id) => '/partners/workers/invitations/$id';
  static String revokePartnerWorkerInvitation(String id) =>
      '/partners/workers/invitations/$id/revoke';
  static String resendPartnerWorkerInvitation(String id) =>
      '/partners/workers/invitations/$id/resend';
  static const String partnerWorkerAffiliations = '/partners/workers/affiliations';
  static String partnerWorkerAffiliationById(String id) => '/partners/workers/affiliations/$id';
  static String terminatePartnerWorkerAffiliation(String id) =>
      '/partners/workers/affiliations/$id/terminate';

  // Driver Self-Service
  static String driverInvitationPublic(String token) => '/drivers/invitations/public/$token';
  static const String driverMe = '/drivers/me';
  static const String driverSubmit = '/drivers/me/submit';
  static const String driverResubmit = '/drivers/me/resubmit';
  static const String driverStatus = '/drivers/me/status';
  static const String driverDocuments = '/drivers/me/documents';
  static String driverDocumentFile(String id) => '/drivers/me/documents/$id/file';
  static const String driverInvitations = '/drivers/invitations';
  static String acceptDriverInvitation(String id) => '/drivers/invitations/$id/accept';
  static String rejectDriverInvitation(String id) => '/drivers/invitations/$id/reject';
  static const String driverAffiliations = '/drivers/affiliations';
  static String driverAffiliationById(String id) => '/drivers/affiliations/$id';
  static String terminateDriverAffiliation(String id) => '/drivers/affiliations/$id/terminate';
  static const String driverAssignments = '/drivers/assignments';
  static String driverAssignmentById(String id) => '/drivers/assignments/$id';
  static String driverStartShift(String id) => '/drivers/assignments/$id/start-shift';
  static String driverCompleteShift(String id) => '/drivers/assignments/$id/complete-shift';
  static String driverCancelShift(String id) => '/drivers/assignments/$id/cancel-shift';
  static const String driverDutyStatus = '/drivers/duty-status';
  static const String driverHeartbeat = '/drivers/heartbeat';

  // Worker Self-Service
  static const String workerInvitationLookup = '/workers/invitations/lookup';
  static String workerInvitationPublic(String token) => '/workers/invitations/public/$token';
  static const String workerMe = '/workers/me';
  static const String workerSubmit = '/workers/me/submit';
  static const String workerResubmit = '/workers/me/resubmit';
  static const String workerStatus = '/workers/me/status';
  static const String workerDocuments = '/workers/me/documents';
  static String workerDocumentById(String id) => '/workers/me/documents/$id';
  static String workerDocumentFile(String id) => '/workers/me/documents/$id/file';
  static const String workerSkills = '/workers/me/skills';
  static String workerSkillById(String id) => '/workers/me/skills/$id';
  static const String workerInvitations = '/workers/me/invitations';
  static String workerInvitationById(String id) => '/workers/me/invitations/$id';
  static String acceptWorkerInvitation(String id) => '/workers/me/invitations/$id/accept';
  static String rejectWorkerInvitation(String id) => '/workers/me/invitations/$id/reject';
  static const String workerAffiliations = '/workers/me/affiliations';
  static const String workerAffiliationsHistory = '/workers/me/affiliations/history';
  static String workerAffiliationById(String id) => '/workers/me/affiliations/$id';
  static String terminateWorkerAffiliation(String id) => '/workers/me/affiliations/$id/terminate';
  static const String workerAvailability = '/workers/me/availability';
  static const String workerDutyStatus = '/workers/me/duty-status';
  static const String workerHeartbeat = '/workers/me/heartbeat';

  // Admin Governance
  static const String adminQueueSummary = '/admin/verification-queues/summary';
  static const String adminPartnersPending = '/admin/partners/pending';
  static String adminPartnerById(String id) => '/admin/partners/$id';
  static String adminApprovePartner(String id) => '/admin/partners/$id/approve';
  static String adminRejectPartner(String id) => '/admin/partners/$id/reject';
  static String adminSuspendPartner(String id) => '/admin/partners/$id/suspend';
  static String adminPartnerDocFile(String id) => '/admin/partners/documents/$id/file';
  static String adminVerifyPartnerDoc(String id) => '/admin/partners/documents/$id/verify';
  static String adminRejectPartnerDoc(String id) => '/admin/partners/documents/$id/reject';
  static String adminVerifyPartnerSkill(String id) => '/admin/partners/skills/$id/verify';
  static String adminRejectPartnerSkill(String id) => '/admin/partners/skills/$id/reject';

  static const String adminVehiclesPending = '/admin/vehicles/pending';
  static String adminVehicleById(String id) => '/admin/vehicles/$id';
  static String adminApproveVehicle(String id) => '/admin/vehicles/$id/approve';
  static String adminRejectVehicle(String id) => '/admin/vehicles/$id/reject';
  static String adminSuspendVehicle(String id) => '/admin/vehicles/$id/suspend';
  static String adminReactivateVehicle(String id) => '/admin/vehicles/$id/reactivate';
  static String adminVerifyVehicleDoc(String docId) => '/admin/vehicles/documents/$docId/verify';
  static String adminRejectVehicleDoc(String docId) => '/admin/vehicles/documents/$docId/reject';
  static String adminVehicleDocFile(String docId) => '/admin/vehicles/documents/$docId/file';
  static String adminVehicleTransfer(String id) => '/admin/vehicles/$id/transfer';

  static const String adminDriversPending = '/admin/drivers/pending';
  static String adminDriverById(String id) => '/admin/drivers/$id';
  static String adminApproveDriver(String id) => '/admin/drivers/$id/approve';
  static String adminRejectDriver(String id) => '/admin/drivers/$id/reject';
  static String adminSuspendDriver(String id) => '/admin/drivers/$id/suspend';
  static String adminReactivateDriver(String id) => '/admin/drivers/$id/reactivate';
  static String adminVerifyDriverDoc(String docId) => '/admin/drivers/documents/$docId/verify';
  static String adminRejectDriverDoc(String docId) => '/admin/drivers/documents/$docId/reject';
  static String adminDriverDocFile(String docId) => '/admin/drivers/documents/$docId/file';

  static const String adminWorkers = '/admin/workers';
  static const String adminWorkersPending = '/admin/workers/pending';
  static String adminWorkerById(String id) => '/admin/workers/$id';
  static String adminApproveWorker(String id) => '/admin/workers/$id/approve';
  static String adminRejectWorker(String id) => '/admin/workers/$id/reject';
  static String adminSuspendWorker(String id) => '/admin/workers/$id/suspend';
  static String adminReactivateWorker(String id) => '/admin/workers/$id/reactivate';
  static String adminVerifyWorkerDoc(String docId) => '/admin/workers/documents/$docId/verify';
  static String adminRejectWorkerDoc(String docId) => '/admin/workers/documents/$docId/reject';
  static String adminWorkerDocFile(String docId) => '/admin/workers/documents/$docId/file';
  static String adminVerifyWorkerSkill(String skillId) => '/admin/workers/skills/$skillId/verify';
  static String adminRejectWorkerSkill(String skillId) => '/admin/workers/skills/$skillId/reject';

  static const String adminKycDocumentTypes = '/admin/kyc-document-types';
  static const String adminKycRules = '/admin/kyc-rules';
  static String adminKycRuleById(String id) => '/admin/kyc-rules/$id';
  static const String adminPermissions = '/admin/permissions';
  static String adminRolePermissions(String roleId) => '/admin/roles/$roleId/permissions';
  static String adminUserRoles(String userId) => '/admin/users/$userId/roles';
  static String adminUserRoleRevoke(String userId, String roleName) =>
      '/admin/users/$userId/roles/$roleName';
}
