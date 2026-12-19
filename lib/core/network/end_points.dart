// class Endpoints {
//   //! common
//   //* fcm
//   static const String fcmToken = 'save-fcm-token';
//   //* auth
//   static const String login = 'user-login';
//   //* due date
//   static const String dueDate = 'payment/due';
//   //*markin
//   static const String markAttendence = 'attendance/mark';
//   static const String attendenceStatus = 'attendance/status';
//   static const String attendenceLocationList = 'list/details';
//   static const String lateAttendance = 'late-markin';
//   static const String batteryPersantage = 'battery-percentage/save';
//   //! sales executive ///
//   //* leave request
//   static const String seLeaveRequest = 'salesexecutive/apply-leave';
//   static const String seLeaveHistory = 'salesexecutive/leaves';
//   static const String seLeaveDelete = 'salesexecutive/delete/leave/';
//   static const String seLeaveUpdate = 'salesexecutive/update/leave';

//   //* expense
//   static const String seExpensesCreate = 'salesexecutive/expenses/request';
//   static const String seExpensesList = 'salesexecutive/get-expense';
//   static const String seDeleteExpense = 'salesexecutive/delete-expense/';
//   static const String seDeleteDetails = 'salesexecutive/expense/details';

//   //* customer

//   static const String seCustomerCreate = 'salesexecutive/customer/store';
//   static const String seCustomerList = 'salesexecutive/customer/list';
//   static const String sePaymentAdd = 'salesexecutive/payment';
//   static const String seLabList = 'salesexecutive/offices/list';
//   static const String seProductList = 'salesexecutive/office-products';
//   static const String seOrderCreate = 'salesexecutive/order/create';
//   static const String seOrderList = 'salesexecutive/sales-orders';
//   static const String seOrderUpdate = 'salesexecutive/edit-order';
//   static const String seOrderDelete = 'salesexecutive/delete-order';
//   static const String seDeliveredList = 'executive/delivery/list';
//   static const String seDeliveredStatusUpdate = 'executive/delivery/update';
//   static const String routeListDropdown = 'locations/';
//   static const String sefeedback = 'customer/feedback';
//   static const String routesearchListDropdown = 'route';

//   static const String meterRadius = 'salesexecutive/checkin-location';

//   static const String sePurposeOfVisit = 'salesexecutive/purpose';
//   static const String stateDropdownList = 'salesexecutive/state/list';
//   static const String seCustomerCheckInCheckOut =
//       'salesexecutive/schedule/store';
//   static const String districtDropdownList = 'salesexecutive/districts/';
//   //* online payment
//   static const String seOnlinePaymentAdd = 'salesexecutive/add/payment';
//   //* payment list
//   static const String sePaymentList = 'salesexecutive/payment/sort';
//   static const String bankDropdown = 'salesexecutive/bank/details';

//   //* activity list
//   static const String seActivityList = 'salesexecutive/activity/list';
//   //* orders list
//   static const String seClinicOrdersList =
//       'salesexecutive/sales-order-products';
//   //* EOD
//   static const String eodReportDetails = 'eod/report/detailed';
//   static const String selfEodReport = 'eod/my-report';
//   static const String teamEodReport = 'eod/team-report';
//   //!sales manager
//   //! near by clinic
//   static const String nearbyClinic = 'route/clinics';
//   static const String nearbyClinicRoute = 'route/list';
//   //* expense approval
//   static const String smExpensesApprovel = 'salesmanager/expense/approval';
//   static const String smExpensesApprovelList = 'salesmanager/expense/list';

//   //* leave approval
//   static const String smLeaveApproveList = 'salesmanager/leave/list';
//   static const String smLeaveApproval = 'salesmanager/leave/approval';

//   //* tracking

//   static const String trackingDetails =
//       'salesmanager/executive/tracking/paymentsales';
//   static const String smTrackingExicutiveDropdownList =
//       'salesmanager/executive/list';
//   static const String smTrackingExicutiveTrakingList =
//       'salesmanager/executive/tracking';
//   static const String smTrackingOrderList =
//       'salesmanager/executive/tracking/sales';

//   static const String smExpensesReport = 'salesmanager/expense/employeelist';
//   static const String livelocationPost = 'salesexecutive/location?user_id=';

//   //* employee
//   static const String smEmployeeList = 'manager/executive/list';
//   //static const String smEmployeeKmPass = 'manager/executive/list';

//   //!jobersws or employees
//   static const String assignedJobList = 'works';
//   static const String assignedWorkList = 'works/';
//   static const String workStart = 'departments/works/start';
//   static const String totalWorkList = 'active/works/list';
//   static const String workEnd = 'departments/works/end';
//   //!completed job
//   static const String completedJobList = 'departments/works/completed';
//   static const String completedWorkList = 'works';

//   //!ip adress
//   static const String ipAdressList = 'ip-addresses';

//   //* app version
//   static const String appVersion = 'app-version/live';
// }
class Endpoints {
  //! common
  //* fcm
  static const String fcmToken = 'save-fcm-token';
  //* auth
  static const String login = 'user-login';
  static const String resetPassword = 'change-password';
  //* due date
  static const String dueDate = 'payment/due';
  //* hollyday
  static const String hollyday = 'holidays';

  //*profile
  static const String profileUpload = 'add-profile';
  static const String profileView = 'get-profile';
  //*markin
  static const String markAttendence = 'attendance/mark';
  static const String attendenceStatus = 'attendance/status';
  static const String attendenceLocationList = 'list/details';
  static const String lateAttendance = 'late-markin';
  static const String batteryPersantage = 'battery-percentage/save';
  //895|yncpCeAgut0xFDYeJxccabIY8MTp6pzZn2tkeHmp0586ddab
  //* notification
  static const String allNotificationList = 'notifications';
  static const String unreadNotificationList = 'notifications';
  static const String readAllNotificationList = 'notifications/read-all';
  //! sales executive ///
  //* leave request
  static const String seLeaveRequest = 'salesexecutive/apply-leave';
  static const String seLeaveHistory = 'salesexecutive/leaves';
  static const String seLeaveDelete = 'salesexecutive/delete/leave/';
  static const String seLeaveUpdate = 'salesexecutive/update/leave';

  //* expense
  static const String seExpensesCreate = 'salesexecutive/expenses/request';
  static const String seExpensesList = 'salesexecutive/get-expense';
  static const String seDeleteExpense = 'salesexecutive/delete-expense/';
  static const String seDeleteDetails = 'salesexecutive/expense/details';

  //* customer

  static const String seCustomerCreate = 'salesexecutive/customer/store';
  static const String seCustomerList = 'salesexecutive/customer/list';
  static const String seCustomerScheduleList =
      'salesexecutive/customer/details';
  static const String sePaymentAdd = 'salesexecutive/payment';
  static const String seLabList = 'salesexecutive/offices/list';
  static const String seProductList = 'salesexecutive/office-products';
  static const String shadeList = 'salesexecutive/shades/list';
  static const String deliveryMethodList =
      'salesexecutive/delivery-methods/list';
  static const String seOrderCreate = 'salesexecutive/order/create';
  static const String seOrderList = 'salesexecutive/sales-orders';
  static const String seOrderUpdate = 'salesexecutive/edit-order';
  static const String seOrderDelete = 'salesexecutive/delete-order';
  static const String seDeliveredList = 'executive/delivery/list';
  static const String upcomingDeliveryList = 'upcoming-delivery/list';
  static const String seDeliveredStatusUpdate = 'executive/delivery/update';
  static const String routeListDropdown = 'locations/';
  static const String sefeedback = 'customer/feedback';
  static const String routesearchListDropdown = 'route';
  static const String priceApproval = 'salesmanager/price-approval/action';
  static const String priceApprovalList = 'salesmanager/price-approval/list';

  static const String meterRadius = 'salesexecutive/checkin-location';
  // 851|wkDSUAD68dQ3mlEC1KPsbv1PuY4522oQ65CaxGWl611b41e1

  static const String updateSalesOrderRequest =
      'salesmanager/work-start-status/confirm';

  static const String updateSalesRequestList =
      'salesmanager/work-start-status/list';
  static const String updateSalesApprovalAccept =
      'salesmanager/work-start-status/approval';
  //!dispatch

  static const String dispatchfeildList =
      'salesexecutive/sales-return-order/displatch';

  static const String dispatchfeildApprove =
      'salesexecutive/sales-return-order/return-dispatch-add';
  //! return order list

  static const String salesReturnOrderList =
      'salesexecutive/sales-return-order/list';
  static const String qrCodeScanSearch =
      'salesexecutive/sales-return/scan-qr/lookup';
  //!return
  static const String addReturn = 'salesexecutive/sales-return-order';
  static const String deliveredReturnOrderList =
      'salesexecutive/deliverdsalesorder';

  static const String sePurposeOfVisit = 'salesexecutive/purpose';
  static const String stateDropdownList = 'salesexecutive/state/list';
  static const String seCustomerCheckInCheckOut =
      'salesexecutive/schedule/store';
  static const String districtDropdownList = 'salesexecutive/districts/';
  //* online payment
  static const String seOnlinePaymentAdd = 'salesexecutive/add/payment';
  //* payment list
  static const String sePaymentList = 'salesexecutive/payment/sort';
  static const String bankDropdown = 'salesexecutive/bank/details';

  //* activity list
  static const String seActivityList = 'salesexecutive/activity/list';
  static const String seActivityDetails = 'salesexecutive/activity/details';
  //* orders list
  static const String seClinicOrdersList =
      'salesexecutive/sales-order-products';
  static const String orderStatusList = 'employee/route-wise-orders';
  //* EOD
  static const String eodReportDetails = 'eod/report/detailed';
  static const String selfEodReport = 'eod/my-report';
  static const String teamEodReport = 'eod/team-report';
  //!sales manager
  //! near by clinic
  static const String nearbyClinic = 'route/clinics';
  static const String nearbyClinicRoute = 'route/list';
  //* expense approval
  static const String smExpensesApprovel = 'salesmanager/expense/approval';
  static const String smExpensesApprovelList = 'salesmanager/expense/list';

  //* leave approval
  static const String smLeaveApproveList = 'salesmanager/leave/list';
  static const String smLeaveApproval = 'salesmanager/leave/approval';

  //*task
  static const String taskCustomerDropdownList = 'task/customers';
  static const String taskCreateList = 'salesmanager/task/store';
  static const String taskManagerTaskList = 'task/list';

  //! all executives
  static const String allExecutiveDropdownList = 'employee/details';
  //* tracking

  static const String trackingDetails =
      'salesmanager/executive/tracking/paymentsales';
  static const String smTrackingExicutiveDropdownList =
      'salesmanager/executive/list';
  static const String smTrackingExicutiveTrakingList =
      'salesmanager/executive/tracking';
  static const String smTrackingOrderList =
      'salesmanager/executive/tracking/sales';

  static const String smExpensesReport = 'salesmanager/expense/employeelist';
  static const String livelocationPost = 'salesexecutive/location?user_id=';
  //!executive request item
  static const String exRequestItemCreate = 'item-requests';
  static const String exRequestItemList = 'item-requests';
  //* employee
  static const String smEmployeeList = 'manager/executive/list';

  //*collection
  static const String collectionList = 'job/despatch/confirmed';
  static const String collectionJobList = 'job/despatch/confirmed/basic';
  static const String collectionConfirm = 'job/despatch/collection/confirm';
  static const String collectedList = 'job/despatch/collection/confirmed';

  //!jobersws or employees

  static const String workUserStatus = 'job/work-user-status';
  static const String workUserStatusList =
      'job/work-user-status/list'; //--  problem backend
  static const String traineeAssignedWork =
      'job/work-user-status/trainee-assigned-work';
  static const String traineeAssignedWorkCompleted =
      'job/work-user-status/trainee-assigned-work-completed';
  static const String workStart = 'job/work-user-status/progress';
  static const String materialDropdownList = 'raw-materials/list';
  static const String workTrakingHistory = 'employee/work-tracking/history';
  static const String completedJobList = 'job/work-user-status/complete';
  static const String traineeDropdownList =
      'job/trainee-users/list'; //- problem backend
  static const String supervisorAssignJob = 'job/work-user-status/trainee-list';
  static const String supervisorAssignCompleteJob =
      'job/work-user-status/trainee-complete';

  static const String customerBillList = 'customer/bill?';
  static const String singleCustomerBill = 'customer/transactions';
  static const String customerBillExportPdf = 'customer/bill/export/pdf?';
  static const String singleCustomerLedgerExportPdf =
      'customer/transactions/export/pdf';

  //! supervisor tracking
  static const String supervisorTracking = 'supervisor/work-tracking';



  //!iten request
  static const String meterialItemDropdownList = 'raw-materials/list';
  static const String requestItemCreate = 'request-item/store';
  static const String requestItemList = 'request-item/list';
  static const String employeeDropdownList = 'receivedby/employees';

  static const String departmentQcJobList = 'job/status-dept-qc/list';
  static const String departmentQcApprove = 'job/status-dept-qc/review';
  static const String departmentQcCompletedJob = 'job/status-dept-qc/completed';
  static const String finalQcJobList = 'job/status-final-qc/list';
  static const String finalQcApprove = 'job/status-final-qc/review';
  static const String departmentDropdownList = 'departments/list';
  static const String finalQcCompletedJob = 'job/status-final-qc/completed';

  //!dispatch
  static const String dispatchCurrentJobRoute = 'job-route/list';
  static const String dispatchCurrentJobRouteDetails = 'job-location/saleslist';
  static const String dispatchJobList = 'job/despatch/list';
  // static const String dispatchApprove = 'job/despatch/create';
  static const String dispatchApprove = 'job-dispatch/create';
  static const String dispatchCompleted = 'job/despatch/completed';
  static const String dispatchSalesReturnItems =
      'salesexecutive/sales-return-order/return-dispatch-collection-list';
  static const String dispatchSalesReturnCollectionAdd =
      'salesexecutive/sales-return-order/return-dispatch-collection-add';

  //!===========================
  static const String assignedJobList = 'works';
  static const String assignedWorkList = 'works/';

  static const String totalWorkList = 'active/works/list';
  static const String workEnd = 'departments/works/end';

  //!completed job
  // static const String completedJobList = 'departments/works/completed';
  static const String completedWorkList = 'works';

  //!ip adress
  static const String ipAdressList = 'ip-addresses';

  //* app version
  static const String appVersion = 'app-version/live';
  static const String versionPriorityCheck = 'app-version/platform-and-version';

  //!perfomance
  static const String myPerfoamnceList = "salesexecutive/executive/dashboard";
  static const String myCustomerList =
      "salesexecutive/executive/custometr/list";
  static const String myTeamList = "salesexecutive/executive/dashboard/list";


//!director
  static const String directorHome = "director/dashboard";
  static const String directorStaffList = "director/staff-performance";
  static const String directorManagerDropdown = "director/managers";
  static const String directorAreaDropdown = "director/districts";
  static const String directorPaymentBehaviourDropdown = "payment/behaviour/dropdown";
  static const String directorExecutiveDropdown = "all/executive/list";
  static const String directorEmployeeDetails = "director/executive/details";
  static const String directorManagerDetails = "salesexecutive/manager/dashboard/list";
  static const String directorDrlassDetails = "salesexecutive/doctor/dashboard/list";
  static const String directorCustomerList = "doctor/list/customer/details";
  static const String directorCustomerDetails = "doctor/details";
  static const String directorProductTracking = "product/tracking";
  static const String directorProductListTracking = "product/tracking/orders";
  static const String directorOrderTracking = "product/tracking/order/status";
}
