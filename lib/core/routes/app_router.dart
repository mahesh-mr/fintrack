import 'package:fintrack/core/routes/route_names.dart';
import 'package:fintrack/core/widgets/custom_transition_page_widget.dart';
import 'package:fintrack/view/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: <RouteBase>[
    //! common

    // //* splash
    // GoRoute(
    //   path: '/splash',
    //   name: RouteNames.splash,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SplashScreen(),
    //     key: state.pageKey,
    //   ),
    // ),

    // //* login
    // GoRoute(
    //   path: '/login',
    //   name: RouteNames.login,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const LoginScreen(),
    //     key: state.pageKey,
    //   ),
    // ),

    // //* settings
    // GoRoute(
    //   path: '/settings',
    //   name: RouteNames.settings,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SettingsScreen(),
    //     key: state.pageKey,
    //   ),
    // ),

    //* home
    GoRoute(
      path: '/home',
      name: RouteNames.home,
      pageBuilder: (context, state) => customTransitionPageWidget(
        child: const HomeScreen(),
        key: state.pageKey,
      ),
    ),

    // //* delivery
    // GoRoute(
    //   path: '/delivery_list',
    //   name: RouteNames.deliveryList,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const DeliveryListScreen(),
    //     key: state.pageKey,
    //   ),
    // ),

    // //*eod report
    // GoRoute(
    //   path: '/self_eod_report',
    //   name: RouteNames.selfEodReport,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const EodReport(),
    //     key: state.pageKey,
    //   ),
    //   routes: <RouteBase>[
    //     GoRoute(
    //       path: 'eod_details_screen',
    //       name: RouteNames.eodDetails,
    //       pageBuilder: (context, state) {
    //         final extraData = state.extra as Map<String, dynamic>;
    //         return customTransitionPageWidget(
    //           child: EodDetailsScreen(
    //             startDate: extraData['start_date'] as String,
    //             userId: extraData['user_id'] as String,
    //           ),
    //           key: state.pageKey,
    //         );
    //       },
    //     ),
    //   ],
    // ),
    // //! sales executive

    // //* expense
    // GoRoute(
    //   path: '/se_expenses',
    //   name: RouteNames.seExpenses,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SeExpensesCreateScreen(),
    //     key: state.pageKey,
    //   ),
    //   routes: <RouteBase>[
    //     GoRoute(
    //       path: 'se_expenses_list',
    //       name: RouteNames.seExpensesList,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: const SeExpenseListScreen(),
    //         key: state.pageKey,
    //       ),
    //       routes: <RouteBase>[
    //         GoRoute(
    //           path: 'se_expenses_image_list',
    //           name: RouteNames.seExpensesImageList,
    //           pageBuilder: (context, state) => customTransitionPageWidget(
    //             child: SeExpenseImageListScreen(
    //               images: state.extra as List<SeExpenseImages>,
    //             ),
    //             key: state.pageKey,
    //           ),
    //         ),
    //       ],
    //     ),
    //   ],
    // ),

    // //* leave
    // GoRoute(
    //   path: '/se_leave_request',
    //   name: RouteNames.seLeaveRequest,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SeLeaveRequestScreen(),
    //     key: state.pageKey,
    //   ),
    //   routes: <RouteBase>[
    //     GoRoute(
    //       path: 'se_leave_history',
    //       name: RouteNames.seLeaveHistory,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: const SeLeaveHistoryScreen(),
    //         key: state.pageKey,
    //       ),
    //     ),
    //   ],
    // ),

    // //* customers
    // GoRoute(
    //   path: '/se_customers_list',
    //   name: RouteNames.seCustomersList,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SeCustomersListScreen(),
    //     key: state.pageKey,
    //   ),
    //   routes: <RouteBase>[
    //     GoRoute(
    //       path: 'se_customer_create',
    //       name: RouteNames.seCustomerCreate,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: const SeCustomerCreateScreen(),
    //         key: state.pageKey,
    //       ),
    //     ),
    //     GoRoute(
    //       path: 'se_customer_checkin_checkout',
    //       name: RouteNames.seCustomerCheckInCheckOut,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: SeCustomerCheckinAndCheckoutScreen(
    //           selectedCustomer: state.extra as Customers,
    //         ),
    //         key: state.pageKey,
    //       ),

    //       routes: [
    //         GoRoute(
    //           path: 'se_sales_order_list',
    //           name: RouteNames.seSalesOrderList,
    //           pageBuilder: (context, state) => customTransitionPageWidget(
    //             child: SeSalesOrderList(
    //               selectedCustomers: state.extra as Customers,
    //             ),
    //             key: state.pageKey,
    //           ),
    //         ),
    //         GoRoute(
    //           path: 'se_sales_order_create',
    //           name: RouteNames.seSalesOrderCreate,
    //           pageBuilder: (context, state) {
    //             final extraData = state.extra as Map<String, dynamic>;
    //             return customTransitionPageWidget(
    //               child: SeSalesOrderCreate(
    //                 selectedCustomers:
    //                     extraData['selectedCustomers'] as Customers,
    //                 editOrderData: extraData['editOrderData'], // nullable
    //               ),
    //               key: state.pageKey,
    //             );
    //           },
    //         ),
    //         GoRoute(
    //           path: 'se_delivered',
    //           name: RouteNames.seDelivered,
    //           pageBuilder: (context, state) => customTransitionPageWidget(
    //             child: SeDeliveredScreen(customerId: state.extra as String),
    //             key: state.pageKey,
    //           ),
    //         ),
    //       ],
    //     ),
    //   ],
    // ),

    // //* orders
    // GoRoute(
    //   path: '/se_orders_screen',
    //   name: RouteNames.seOrders,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SeOrdersScreen(),
    //     key: state.pageKey,
    //   ),
    //   routes: [
    //     GoRoute(
    //       path: 'se_clinic_product_orders_screen',
    //       name: RouteNames.seClinicProductsOrders,
    //       pageBuilder: (context, state) {
    //         final args = state.extra as SeClinicOrderArgs;
    //         return customTransitionPageWidget(
    //           child: SeClinicProductOrderScreen(
    //             orders: args.orders,
    //             clinicName: args.clinicName,
    //             location: args.location,
    //           ),
    //           key: state.pageKey,
    //         );
    //       },
    //     ),
    //   ],
    // ),

    // //* payments
    // GoRoute(
    //   path: '/se_payments_screen',
    //   name: RouteNames.sePayments,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SePaymentsScreen(),
    //     key: state.pageKey,
    //   ),
    // ),

    // //* activity
    // GoRoute(
    //   path: '/se_activity_screen',
    //   name: RouteNames.seActivity,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SeActivityScreen(),
    //     key: state.pageKey,
    //   ),
    // ),

    // //! sales manager

    // //* tracking
    // GoRoute(
    //   path: '/sm_traking_screen',
    //   name: RouteNames.smTracking,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SmTrackingScreen(),
    //     key: state.pageKey,
    //   ),
    //   routes: [
    //     GoRoute(
    //       path: '/sm_track_order',
    //       name: RouteNames.smTrackingOrder,
    //       pageBuilder: (context, state) {
    //         return customTransitionPageWidget(
    //           child: SmTrackingOrderScreen(
    //             trackingData: state.extra as TrackingData,
    //           ),
    //           key: state.pageKey,
    //         );
    //       },
    //     ),
    //   ],
    // ),

    // //* expenses approvel
    // GoRoute(
    //   path: '/sm_expenses_approvel',
    //   name: RouteNames.smExpesesApprovel,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SmExpensesApprovel(),
    //     key: state.pageKey,
    //   ),
    //   routes: <RouteBase>[
    //     GoRoute(
    //       path: 'sm_expenses_image_list',
    //       name: RouteNames.smExpeseApprovalImages,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: SmEApprovelImage(
    //           images: state.extra as List<EAprovelImages>,
    //         ),
    //         key: state.pageKey,
    //       ),
    //     ),
    //   ],
    // ),

    // //* leave approvel
    // GoRoute(
    //   path: '/sm_leave_approval',
    //   name: RouteNames.smLeaveApproval,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SmLeaveApprovalScreen(),
    //     key: state.pageKey,
    //   ),
    // ),

    // //* leave
    // GoRoute(
    //   path: '/sm_leave_request',
    //   name: RouteNames.smLeaveRequest,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SmLeaveRequestScreen(),
    //     key: state.pageKey,
    //   ),
    //   routes: <RouteBase>[
    //     GoRoute(
    //       path: 'sm_leave_history',
    //       name: RouteNames.smLeaveHistory,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: const SmLeaveHistoryScreen(),
    //         key: state.pageKey,
    //       ),
    //     ),
    //   ],
    // ),

    // //* expense
    // GoRoute(
    //   path: '/sm_expenses',
    //   name: RouteNames.smExpenses,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const SmExpenseCreateScreen(),
    //     key: state.pageKey,
    //   ),
    //   routes: <RouteBase>[
    //     GoRoute(
    //       path: 'sm_expenses_list',
    //       name: RouteNames.smExpensesList,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: const SmExpenseListScreen(),
    //         key: state.pageKey,
    //       ),
    //       routes: <RouteBase>[
    //         GoRoute(
    //           path: 'sm_expenses_image_list',
    //           name: RouteNames.smExpensesImageList,
    //           pageBuilder: (context, state) => customTransitionPageWidget(
    //             child: SmExpenseImagesScreen(
    //               images: state.extra as List<SmExpenseImages>,
    //             ),
    //             key: state.pageKey,
    //           ),
    //         ),
    //       ],
    //     ),
    //   ],
    // ),
    // GoRoute(
    //   path: '/sm_expenses_report',
    //   name: RouteNames.smExpensesReport,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const ExpensesReportScreen(),
    //     key: state.pageKey,
    //   ),
    // ),

    // //! employee
    // //* employee
    // GoRoute(
    //   path: '/sm_employee_list',
    //   name: RouteNames.smEmployeeList,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const EmployeeListScreen(),
    //     key: state.pageKey,
    //   ),
    //   routes: [
    //     //!map
    //     GoRoute(
    //       path: 'sm_employee_Track',
    //       name: RouteNames.smEmployeeTrack,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: EmployeeTrackScreen(
    //           employeeData: state.extra as ManagerExecutivesList,
    //         ),
    //         key: state.pageKey,
    //       ),
    //     ),
    //     GoRoute(
    //       path: 'sm_live_location',
    //       name: RouteNames.smEmployeeLiveLocation,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: EmployeeTrackScreen(
    //           employeeData: state.extra as ManagerExecutivesList,
    //         ),
    //         key: state.pageKey,
    //       ),
    //     ),
    //   ],
    // ),
    // //!employee or jobers
    // GoRoute(
    //   path: '/assinged_jobs_list',
    //   name: RouteNames.assingedJobsList,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const AssignedJobList(),
    //     key: state.pageKey,
    //   ),
    //   routes: [
    //     GoRoute(
    //       path: 'assinged_work_list',
    //       name: RouteNames.assingedWorkList,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: AssignedWorkList(jobId: state.extra as String),
    //         key: state.pageKey,
    //       ),
    //     ),
    //   ],
    // ),
    // GoRoute(
    //   path: '/qr_code_screen',
    //   name: RouteNames.qrCoceScreen,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const BarcodeScreen(),
    //     key: state.pageKey,
    //   ),
    // ),

    // GoRoute(
    //   path: '/completed_jobs',
    //   name: RouteNames.completedJobs,
    //   pageBuilder: (context, state) => customTransitionPageWidget(
    //     child: const CompletedJobList(),
    //     key: state.pageKey,
    //   ),
    //   routes: [
    //     GoRoute(
    //       path: '/completed_Works',
    //       name: RouteNames.completedWorks,
    //       pageBuilder: (context, state) => customTransitionPageWidget(
    //         child: CompletedWorkList(workId: state.extra as String),
    //         key: state.pageKey,
    //       ),
    //     ),
    //   ],
    // ),
  ],
);

class GlobalContextService {
  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();
}
