library;

// Config & Errors
export 'src/config/app_env.dart';
export 'src/errors/app_exception.dart';

// Network & Realtime
export 'src/network/api_paths.dart';
export 'src/network/dio_client.dart';
export 'src/network/token_storage.dart';
export 'src/realtime/socket_service.dart';

// Models
export 'src/models/api_envelope.dart';
export 'src/models/auth_models.dart';
export 'src/models/location_models.dart';
export 'src/models/service_models.dart';
export 'src/models/booking_models.dart';
export 'src/models/tracking_models.dart';
export 'src/models/payment_models.dart';
export 'src/models/notification_models.dart';

// Repositories & BLoC Core
export 'src/repositories/auth_repository.dart';
export 'src/repositories/locations_repository.dart';
export 'src/bloc/core_bloc.dart';

// Theme & Utilities
export 'src/theme/app_colors.dart';
export 'src/theme/app_spacing.dart';
export 'src/theme/app_typography.dart';
export 'src/theme/app_theme.dart';
export 'src/utils/validators.dart';
export 'src/utils/formatters.dart';

// Reusable UI Kit
export 'src/widgets/app_button.dart';
export 'src/widgets/app_text_field.dart';
export 'src/widgets/app_card.dart';
export 'src/widgets/status_badge.dart';
export 'src/widgets/state_views.dart';
export 'src/widgets/app_dialogs.dart';
export 'src/widgets/app_scaffold_widgets.dart';
export 'src/widgets/otp_code_boxes.dart';
export 'src/widgets/server_config_sheet.dart';
export 'src/widgets/welcome_showcase.dart';
