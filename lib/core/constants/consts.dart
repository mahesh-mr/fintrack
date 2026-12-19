//import 'package:fintrack/model/common/dropdown/dropdown_model.dart';

// String currentDate = DateTime.now().toIso8601String().split('T').first;

// List<DropdownModel> monthList = [
//   DropdownModel(dropdownId: '1', dropdownName: "January"),
//   DropdownModel(dropdownId: '2', dropdownName: "February"),
//   DropdownModel(dropdownId: '3', dropdownName: "March"),
//   DropdownModel(dropdownId: '4', dropdownName: "April"),
//   DropdownModel(dropdownId: '5', dropdownName: "May"),
//   DropdownModel(dropdownId: '6', dropdownName: "June"),
//   DropdownModel(dropdownId: '7', dropdownName: "July"),
//   DropdownModel(dropdownId: '8', dropdownName: "August"),
//   DropdownModel(dropdownId: '9', dropdownName: "September"),
//   DropdownModel(dropdownId: '10', dropdownName: "October"),
//   DropdownModel(dropdownId: '11', dropdownName: "November"),
//   DropdownModel(dropdownId: '12', dropdownName: "December"),
// ];
// List<DropdownModel> leaveTypes = [
//   DropdownModel(dropdownId: '1', dropdownName: "Sick Leave"),
//   DropdownModel(dropdownId: '2', dropdownName: "Casual Leave"),
//   DropdownModel(dropdownId: '3', dropdownName: "Wedding Leave"),
//   DropdownModel(dropdownId: '4', dropdownName: "Festival Leave"),
// ];

// List<DropdownModel> productTypes = [
//   DropdownModel(dropdownId: '1', dropdownName: "ACTIVE"),
//   DropdownModel(dropdownId: '2', dropdownName: "IN PRODUCTION"),
//   DropdownModel(dropdownId: '3', dropdownName: "IN TRANSIT"),
//   DropdownModel(dropdownId: '4', dropdownName: "DELAYED"),
//   DropdownModel(dropdownId: '5', dropdownName: "DELIVERED"),
//   DropdownModel(dropdownId: '6', dropdownName: "RETURNED"),
// ];

// List<DropdownModel> targetsAndProgress = [
//   DropdownModel(dropdownId: '1', dropdownName: "oct 2026"),
//   DropdownModel(dropdownId: '2', dropdownName: "nov 2026"),
//   DropdownModel(dropdownId: '3', dropdownName: "dec 2026"),
//   DropdownModel(dropdownId: '4', dropdownName: "jan 2027"),
//   DropdownModel(dropdownId: '5', dropdownName: "feb 2027"),
//   DropdownModel(dropdownId: '6', dropdownName: "mar 2027"),
//   DropdownModel(dropdownId: '7', dropdownName: "apr 2027"),
//   DropdownModel(dropdownId: '8', dropdownName: "may 2027"),
//   DropdownModel(dropdownId: '9', dropdownName: "jun 2027"),
//   DropdownModel(dropdownId: '10', dropdownName: "jul 2027"),
//   DropdownModel(dropdownId: '11', dropdownName: "aug 2027"),
//   DropdownModel(dropdownId: '12', dropdownName: "sep 2027"),
// ];

// List<String> listDatas = ["All", "Pending", "Approved", "Rejected"];

// List<String> customerListDsta = ["Customer", "Bus stand", "courier Point"];

// class CustomerTabType {
//   static const int customer = 0;
//   static const int bustand = 1;
//   static const int courier = 2;
// }

// /// Tabs that should show collection-only actions in check-in/check-out.
// const Set<int> collectionOnlyCustomerTabs = <int>{
//   CustomerTabType.bustand,
//   CustomerTabType.courier,
// };

// List<String> listEod = ["Team Report", "My Report"];

// List<String> listTask = ["Pending", "Completed"];
// List<String> listAssignTask = ["Assign", "Completed"];
// List<DropdownModel> excutiveActivity = [
//   DropdownModel(dropdownId: '1', dropdownName: "sales"),
//   DropdownModel(dropdownId: '2', dropdownName: "payment"),
//   DropdownModel(dropdownId: '3', dropdownName: "purposecall"),
//   DropdownModel(dropdownId: '4', dropdownName: "feedback"),
//   DropdownModel(dropdownId: '5', dropdownName: "return"),
//   DropdownModel(dropdownId: '4', dropdownName: "dispatch"),
//   DropdownModel(dropdownId: '5', dropdownName: "collection"),
//   DropdownModel(dropdownId: '6', dropdownName: "delivery"),
//   DropdownModel(dropdownId: '7', dropdownName: "onlinepayment"),
// ];
// List<DropdownModel> taskPurposes = [
//   DropdownModel(dropdownId: '1', dropdownName: "Payment"),
//   DropdownModel(dropdownId: '2', dropdownName: "Sales Order"),
//   DropdownModel(dropdownId: '3', dropdownName: "Scan"),
// ];
// List<String> deliveredDatas = [
//   "All",
//   "Today",
//   "Upcoming",
//   "NoDate",
//   "Previous",
// ];
// List<String> completionItems = ['Completed', 'Proceed', 'Trail'];

// List<String> periodList = ['Today', 'This Month', 'Custom'];
// List<String> directorStaffTabList = ['Executives', 'Managers'];

// List<DropdownModel> areaTypeList = [
//   DropdownModel(dropdownId: '1', dropdownName: "All"),
//   DropdownModel(dropdownId: '2', dropdownName: "Area 1"),
//   DropdownModel(dropdownId: '3', dropdownName: "Area 2"),
//   DropdownModel(dropdownId: '4', dropdownName: "Area 3"),
//   DropdownModel(dropdownId: '5', dropdownName: "Area 4"),
//   DropdownModel(dropdownId: '6', dropdownName: "Area 5"),
//   DropdownModel(dropdownId: '7', dropdownName: "Area 6"),
//   DropdownModel(dropdownId: '8', dropdownName: "Area 7"),
//   DropdownModel(dropdownId: '9', dropdownName: "Area 8"),
//   DropdownModel(dropdownId: '10', dropdownName: "Area 9"),
//   DropdownModel(dropdownId: '11', dropdownName: "Area 10"),
// ];

// List<DropdownModel> managerTypeList = [
//   DropdownModel(dropdownId: '1', dropdownName: "All"),
//   DropdownModel(dropdownId: '2', dropdownName: "Msg 1"),
//   DropdownModel(dropdownId: '3', dropdownName: "Msg 2"),
//   DropdownModel(dropdownId: '4', dropdownName: "Msg 3"),
//   DropdownModel(dropdownId: '5', dropdownName: "Msg 4"),
//   DropdownModel(dropdownId: '6', dropdownName: "Msg 5"),
//   DropdownModel(dropdownId: '7', dropdownName: "Msg 6"),
//   DropdownModel(dropdownId: '8', dropdownName: "Msg 7"),
//   DropdownModel(dropdownId: '9', dropdownName: "Msg 8"),
//   DropdownModel(dropdownId: '10', dropdownName: "Msg 9"),
//   DropdownModel(dropdownId: '11', dropdownName: "Msg 10"),
// ];

// List<String> directorDoctorSortList = [
//   'Payment ▼',
//   'Executive ▼',
//   'Manager ▼',
//   'Area ▼',
// ];

// // const List<String> supervisorTraineeOptions = [
// //   "Trainee 1",
// //   "Trainee 2",
// //   "Trainee 3",
// // ];
// // List<String> _dropdownItems = [
// //   'Select Task Type',
// //   'Installation',
// //   'Service',
// //   'Training',
// // ];

// //List<String> deliveredDatas = ["Today", "Upcoming", "Previous", "NoDate"];
