import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/views/forget_password_view.dart';
import '../../features/auth/presentation/views/login_view.dart';
import '../../features/auth/presentation/views/reset_password_view.dart';
import '../../features/auth/presentation/views/sign_up_view.dart';
import '../../features/auth/presentation/views/success_view.dart';
import '../../features/auth/presentation/views/verification_view.dart';
import '../../features/bookings/data/models/booking_model.dart';
import '../../features/bookings/presentation/views/booking_details_view.dart';
import '../../features/bookings/presentation/views/bookings_view.dart';
import '../../features/chat/data/models/call_model.dart';
import '../../features/chat/data/models/conversation_model.dart';
import '../../features/chat/presentation/views/all_chats_view.dart';
import '../../features/chat/presentation/views/call_view.dart';
import '../../features/chat/presentation/views/conversation_view.dart';
import '../../features/main_layout/presentation/views/main_layout.dart';
import '../../features/more/presentation/views/more_view.dart';
import '../../features/more/presentation/views/terms_conditions_view.dart';
import '../../features/notifications/presentation/views/notification_view.dart';
import '../../features/services/presentation/views/add_details_view.dart';
import '../../features/services/presentation/views/checkout_success_view.dart';
import '../../features/services/presentation/views/choose_location_view.dart';
import '../../features/services/presentation/views/confirm_location_view.dart';
import '../../features/services/presentation/views/review_details.dart';
import '../../features/services/presentation/views/services_view.dart';
import 'routes_args/success_arg.dart';
import 'routes_args/verification_arg.dart';
import 'routes_names.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RoutesNames.signUpView,
    routes: [
      GoRoute(
        path: RoutesNames.signUpView,
        builder: (context, state) => SignUpView(),
      ),
      GoRoute(
        path: RoutesNames.loginView,
        builder: (context, state) => LoginView(),
      ),
      GoRoute(
        path: RoutesNames.verificationView,
        builder: (context, state) =>
            VerificationView(verificationArg: state.extra as VerificationArg),
      ),
      GoRoute(
        path: RoutesNames.successView,
        builder: (context, state) {
          final successArgs = state.extra as SuccessArgs;

          return SuccessView(successArgs: successArgs);
        },
      ),
      GoRoute(
        path: RoutesNames.forgetPasswordView,
        builder: (context, state) => ForgetPasswordView(),
      ),
      GoRoute(
        path: RoutesNames.resetPasswordView,
        builder: (context, state) => ResetPasswordView(),
      ),
      GoRoute(
        path: RoutesNames.mainLayoutView,
        builder: (context, state) => MainLayout(),
      ),
      GoRoute(
        path: RoutesNames.servicesView,
        builder: (context, state) => ServicesView(),
      ),
      GoRoute(
        path: RoutesNames.chooseLocationView,
        builder: (context, state) => ChooseLocationView(),
      ),
      GoRoute(
        path: RoutesNames.confirmLocationView,
        builder: (context, state) => ConfirmLocationView(),
      ),
      GoRoute(
        path: RoutesNames.addDetailsView,
        builder: (context, state) => AddDetailsView(),
      ),
      GoRoute(
        path: RoutesNames.reviewDetailsView,
        builder: (context, state) =>
            ReviewDetailsView(bookingModel: state.extra as BookingModel),
      ),
      GoRoute(
        path: RoutesNames.checkoutSuccessView,
        builder: (context, state) => CheckoutSuccessView(),
      ),
      GoRoute(
        path: RoutesNames.bookingsView,
        builder: (context, state) => BookingsView(),
      ),
      GoRoute(
        path: RoutesNames.bookingDetailsView,
        builder: (context, state) =>
            BookingDetailsView(bookingModel: state.extra as BookingModel),
      ),
      GoRoute(
        path: RoutesNames.notificationsView,
        builder: (context, state) => NotificationView(),
      ),
      GoRoute(
        path: RoutesNames.allChatsView,
        builder: (context, state) => AllChatsView(),
      ),
      GoRoute(
        path: RoutesNames.conversationView,
        builder: (context, state) => ConversationView(
          conversationModel: state.extra as ConversationModel,
        ),
      ),
      GoRoute(
        path: RoutesNames.callView,
        builder: (context, state) =>
            CallView(callModel: state.extra as CallModel),
      ),
      GoRoute(
        path: RoutesNames.moreView,
        builder: (context, state) => MoreView(),
      ),
      GoRoute(
        path: RoutesNames.termsAndConditionsView,
        builder: (context, state) => TermsAndConditionsView(),
      ),
    ],
  );
}
