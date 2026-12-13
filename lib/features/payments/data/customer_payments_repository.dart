import 'package:customer_app/core/core.dart';

class CustomerPaymentsRepository {
  CustomerPaymentsRepository(this._client);

  final ApiClient _client;

  Future<PaymentModel> initiatePayment({
    required String bookingId,
    required String paymentMethod,
    required String idempotencyKey,
    double? amount,
  }) async {
    final env = await _client.post(
      ApiPaths.initiatePayment,
      data: {
        'bookingId': bookingId,
        'paymentMethod': paymentMethod,
        'idempotencyKey': idempotencyKey,
        'amount': ?amount,
      },
      parser: (raw) => PaymentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<PaymentModel> capturePayment(
    String paymentId, {
    String? gatewayPaymentId,
    String? gatewaySignature,
  }) async {
    final env = await _client.post(
      ApiPaths.capturePayment(paymentId),
      data: {
        if (gatewayPaymentId != null && gatewayPaymentId.isNotEmpty)
          'gatewayPaymentId': gatewayPaymentId,
        if (gatewaySignature != null && gatewaySignature.isNotEmpty)
          'gatewaySignature': gatewaySignature,
      },
      parser: (raw) => PaymentModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<PaymentModel>> getBookingPayments(String bookingId) async {
    final env = await _client.get(
      ApiPaths.bookingPayments(bookingId),
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => PaymentModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }
}
