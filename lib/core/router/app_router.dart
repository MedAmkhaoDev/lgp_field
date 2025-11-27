import 'package:go_router/go_router.dart';
import 'package:lgp_field/features/auth/presentation/pages/splash_page.dart';
import 'package:lgp_field/features/auth/presentation/pages/login_page.dart';
import 'package:lgp_field/features/attendance/presentation/pages/dashboard_page.dart';
import 'package:lgp_field/features/visits/presentation/pages/visits_page.dart';
import 'package:lgp_field/features/visits/presentation/pages/visit_details_page.dart';
import 'package:lgp_field/features/tasks/presentation/pages/tasks_page.dart';
import 'package:lgp_field/features/tasks/presentation/pages/task_details_page.dart';
import 'package:lgp_field/features/profile/presentation/pages/profile_page.dart';
import 'package:lgp_field/features/leave/presentation/pages/leave_list_page.dart';
import 'package:lgp_field/features/leave/presentation/pages/apply_leave_page.dart';
import 'package:lgp_field/features/expenses/presentation/pages/expense_list_page.dart';
import 'package:lgp_field/features/expenses/presentation/pages/submit_expense_page.dart';
import 'package:lgp_field/features/communication/presentation/pages/announcement_list_page.dart';
import 'package:lgp_field/features/communication/presentation/pages/announcement_details_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashPage()),
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(path: '/home', builder: (context, state) => const DashboardPage()),
    GoRoute(
      path: '/visits',
      builder: (context, state) => const VisitsPage(),
      routes: [
        GoRoute(
          path: ':id',
          builder: (context, state) =>
              VisitDetailsPage(visitId: state.pathParameters['id']!),
        ),
      ],
    ),
    GoRoute(
      path: '/tasks',
      builder: (context, state) => const TasksPage(),
      routes: [
        GoRoute(
          path: ':id',
          builder: (context, state) {
            final taskId = state.pathParameters['id']!;
            return TaskDetailsPage(taskId: taskId);
          },
        ),
      ],
    ),
    GoRoute(path: '/profile', builder: (context, state) => const ProfilePage()),
    GoRoute(
      path: '/leave',
      builder: (context, state) => const LeaveListPage(),
      routes: [
        GoRoute(
          path: 'apply',
          builder: (context, state) => const ApplyLeavePage(),
        ),
      ],
    ),
    GoRoute(
      path: '/expenses',
      builder: (context, state) => const ExpenseListPage(),
      routes: [
        GoRoute(
          path: 'submit',
          builder: (context, state) => const SubmitExpensePage(),
        ),
      ],
    ),
    GoRoute(
      path: '/announcements',
      builder: (context, state) => const AnnouncementListPage(),
      routes: [
        GoRoute(
          path: ':id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return AnnouncementDetailsPage(announcementId: id);
          },
        ),
      ],
    ),
  ],
);
