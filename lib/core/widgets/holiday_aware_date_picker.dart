// import 'package:fintrack/controller/common/providers/hollydays/hollydays_provider.dart';
// import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
// import 'package:fintrack/core/themes/text/app_text.dart';
// import 'package:fintrack/core/utils/ui_utils.dart';
// import 'package:flutter/material.dart';
// import 'package:fintrack/core/utils/mesurements.dart';
// import 'package:intl/intl.dart';

// /// Delivery-date calendar that marks holidays in red and blocks selecting them.
// class HolidayAwareDatePickerDialog extends StatefulWidget {
//   const HolidayAwareDatePickerDialog({
//     super.key,
//     required this.initialDate,
//     required this.minimumDate,
//     required this.maximumDate,
//     required this.holidaysProvider,
//   });

//   final DateTime initialDate;
//   final DateTime minimumDate;
//   final DateTime maximumDate;
//   final HollydaysProvider holidaysProvider;

//   @override
//   State<HolidayAwareDatePickerDialog> createState() =>
//       _HolidayAwareDatePickerDialogState();
// }

// class _HolidayAwareDatePickerDialogState
//     extends State<HolidayAwareDatePickerDialog> {
//   late final _HolidayDatePickerNotifier _notifier;

//   @override
//   void initState() {
//     super.initState();
//     _notifier = _HolidayDatePickerNotifier(
//       initialDate: widget.initialDate,
//       minimumDate: widget.minimumDate,
//       maximumDate: widget.maximumDate,
//       holidaysProvider: widget.holidaysProvider,
//     );
//   }

//   @override
//   void dispose() {
//     _notifier.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ListenableBuilder(
//       listenable: _notifier,
//       builder: (BuildContext context, Widget? child) {
//         return Dialog(
//           backgroundColor: context.cardColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16.rf(context)),
//           ),
//           child: Padding(
//             padding: EdgeInsets.symmetric(
//               horizontal: 12.rw(context),
//               vertical: 14.rh(context),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _monthHeader(context),
//                 SizedBox(height: 10.rh(context)),
//                 _weekdayHeader(context),
//                 SizedBox(height: 8.rh(context)),
//                 _calendarGrid(context),
//                 SizedBox(height: 14.rh(context)),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     TextButton(
//                       onPressed: () => Navigator.of(context).pop(),
//                       child: UiUtils.textWidgetCard(
//                         title: 'Cancel',
//                         context: context,
//                         styleType: TextStyleType.bodyText2,
//                         fw: FontWeight.w600,
//                         color: context.textColor,
//                       ),
//                     ),
//                     TextButton(
//                       onPressed: () {
//                         if (_notifier.isHoliday(_notifier.selectedDate)) {
//                           _showHolidayMessage(context, _notifier.selectedDate);
//                           return;
//                         }
//                         if (!_notifier.isSelectable(_notifier.selectedDate)) {
//                           return;
//                         }
//                         Navigator.of(context).pop(_notifier.selectedDate);
//                       },
//                       child: UiUtils.textWidgetCard(
//                         title: 'Done',
//                         context: context,
//                         styleType: TextStyleType.bodyText2,
//                         fw: FontWeight.w700,
//                         color: context.mainColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _monthHeader(BuildContext context) {
//     return Row(
//       children: [
//         IconButton(
//           onPressed: _notifier.goToPreviousMonth,
//           icon: Icon(Icons.chevron_left, color: context.textColor),
//         ),
//         Expanded(
//           child: Column(
//             children: [
//               UiUtils.textWidgetCard(
//                 title: DateFormat('MMMM yyyy').format(_notifier.focusedMonth),
//                 context: context,
//                 styleType: TextStyleType.subtitle2,
//                 fw: FontWeight.w700,
//                 color: context.textColor,
//               ),
//             ],
//           ),
//         ),
//         IconButton(
//           onPressed: _notifier.goToNextMonth,
//           icon: Icon(Icons.chevron_right, color: context.textColor),
//         ),
//       ],
//     );
//   }

//   Widget _weekdayHeader(BuildContext context) {
//     const List<String> weekDays = <String>[
//       'Mon',
//       'Tue',
//       'Wed',
//       'Thu',
//       'Fri',
//       'Sat',
//       'Sun',
//     ];
//     return Row(
//       children: weekDays
//           .map(
//             (String day) => Expanded(
//               child: Center(
//                 child: UiUtils.textWidgetCard(
//                   title: day,
//                   context: context,
//                   styleType: TextStyleType.bodyText2,
//                   fw: FontWeight.w700,
//                   color: day == 'Sun'
//                       ? context.failureColor
//                       : context.textColor,
//                 ),
//               ),
//             ),
//           )
//           .toList(),
//     );
//   }

//   Widget _calendarGrid(BuildContext context) {
//     final List<_CalendarCellData> days = _buildCalendarDates(
//       _notifier.focusedMonth,
//     );
//     return LayoutBuilder(
//       builder: (BuildContext context, BoxConstraints constraints) {
//         final double itemWidth = constraints.maxWidth / 7;
//         return Wrap(
//           children: days
//               .map(
//                 (_CalendarCellData day) =>
//                     SizedBox(width: itemWidth, child: _dayCell(context, day)),
//               )
//               .toList(),
//         );
//       },
//     );
//   }

//   Widget _dayCell(BuildContext context, _CalendarCellData dayData) {
//     final DateTime day = _dateOnly(dayData.date);
//     final bool isSelected = _isSameDay(day, _notifier.selectedDate);
//     final bool isToday = _isSameDay(day, _dateOnly(DateTime.now()));
//     final bool hasHoliday = _notifier.isHoliday(day);
//     final int? holidayStatus = widget.holidaysProvider.statusForDay(day);
//     final bool isCurrentMonth = dayData.isCurrentMonth;
//     final bool isSunday = day.weekday == DateTime.sunday;
//     final bool selectable = _notifier.isSelectable(day);
//     final Color? holidayColor = hasHoliday
//         ? (holidayStatus == 0 ? context.yellowColor : context.failureColor)
//         : null;

//     Color backgroundColor = Colors.transparent;
//     Color textColor = isCurrentMonth
//         ? context.textColor
//         : context.textColor.withValues(alpha: 0.45);
//     Border? border;

//     if (!selectable) {
//       textColor = isCurrentMonth
//           ? context.textColor.withValues(alpha: 0.35)
//           : context.textColor.withValues(alpha: 0.2);
//     } else if (isSelected) {
//       backgroundColor = context.mainColor;
//       textColor = context.buttonForegroundColor;
//     } else if (isToday) {
//       backgroundColor = context.mainColor.withValues(alpha: 0.24);
//       border = Border.all(color: context.mainColor.withValues(alpha: 0.55));
//       textColor = isSunday ? context.failureColor : context.textColor;
//     } else if (isSunday) {
//       textColor = isCurrentMonth
//           ? context.failureColor
//           : context.failureColor.withValues(alpha: 0.55);
//     } else if (holidayColor != null) {
//       textColor = isCurrentMonth
//           ? holidayColor
//           : holidayColor.withValues(alpha: 0.55);
//     }

//     return InkWell(
//       onTap: () {
//         if (_notifier.isHoliday(day)) {
//           _showHolidayMessage(context, day);
//           return;
//         }
//         if (!_notifier.isSelectable(day)) {
//           return;
//         }
//         _notifier.selectDate(day);
//       },
//       borderRadius: BorderRadius.circular(8.rf(context)),
//       child: Padding(
//         padding: EdgeInsets.symmetric(vertical: 3.rh(context)),
//         child: Column(
//           children: [
//             Container(
//               height: 30.rh(context),
//               width: 30.rh(context),
//               decoration: BoxDecoration(
//                 color: backgroundColor,
//                 borderRadius: BorderRadius.circular(7.rf(context)),
//                 border: border,
//               ),
//               child: Center(
//                 child: UiUtils.textWidgetCard(
//                   title: '${day.day}',
//                   context: context,
//                   styleType: TextStyleType.bodyText2,
//                   fw: FontWeight.w600,
//                   color: textColor,
//                 ),
//               ),
//             ),
//             SizedBox(height: 1.rh(context)),
//             SizedBox(
//               height: 4.rh(context),
//               child: hasHoliday
//                   ? Container(
//                       width: 15.rw(context),
//                       decoration: BoxDecoration(
//                         color: holidayColor,
//                         borderRadius: BorderRadius.circular(99.rf(context)),
//                       ),
//                     )
//                   : const SizedBox.shrink(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showHolidayMessage(BuildContext context, DateTime day) {
//     final List<HolidayEvent> events = widget.holidaysProvider.eventsForDay(day);
//     final String message = events.isNotEmpty ? events.first.title : 'Holiday';
//     UiUtils.showSnackBarMessage(context, message, isSuccess: false);
//   }

//   bool _isSameDay(DateTime a, DateTime b) =>
//       a.year == b.year && a.month == b.month && a.day == b.day;

//   DateTime _dateOnly(DateTime dateTime) =>
//       DateTime(dateTime.year, dateTime.month, dateTime.day);

//   List<_CalendarCellData> _buildCalendarDates(DateTime month) {
//     final DateTime firstDayOfMonth = DateTime(month.year, month.month, 1);
//     final int daysInMonth = DateUtils.getDaysInMonth(month.year, month.month);
//     final int leadingDays = firstDayOfMonth.weekday - 1;

//     final DateTime previousMonth = DateTime(month.year, month.month - 1);
//     final int daysInPreviousMonth = DateUtils.getDaysInMonth(
//       previousMonth.year,
//       previousMonth.month,
//     );

//     final List<_CalendarCellData> result = <_CalendarCellData>[];

//     for (int i = leadingDays - 1; i >= 0; i--) {
//       result.add(
//         _CalendarCellData(
//           date: DateTime(
//             previousMonth.year,
//             previousMonth.month,
//             daysInPreviousMonth - i,
//           ),
//           isCurrentMonth: false,
//         ),
//       );
//     }

//     for (int day = 1; day <= daysInMonth; day++) {
//       result.add(
//         _CalendarCellData(
//           date: DateTime(month.year, month.month, day),
//           isCurrentMonth: true,
//         ),
//       );
//     }

//     final int trailingDays = (7 - (result.length % 7)) % 7;
//     final DateTime nextMonth = DateTime(month.year, month.month + 1);
//     for (int day = 1; day <= trailingDays; day++) {
//       result.add(
//         _CalendarCellData(
//           date: DateTime(nextMonth.year, nextMonth.month, day),
//           isCurrentMonth: false,
//         ),
//       );
//     }
//     return result;
//   }
// }

// class _HolidayDatePickerNotifier extends ChangeNotifier {
//   _HolidayDatePickerNotifier({
//     required DateTime initialDate,
//     required DateTime minimumDate,
//     required DateTime maximumDate,
//     required HollydaysProvider holidaysProvider,
//   }) : _minimumDate = _dateOnly(minimumDate),
//        _maximumDate = _dateOnly(maximumDate),
//        _holidaysProvider = holidaysProvider {
//     selectedDate = _dateOnly(initialDate);
//     focusedMonth = DateTime(selectedDate.year, selectedDate.month);
//   }

//   final DateTime _minimumDate;
//   final DateTime _maximumDate;
//   final HollydaysProvider _holidaysProvider;

//   late DateTime selectedDate;
//   late DateTime focusedMonth;

//   void goToPreviousMonth() {
//     focusedMonth = DateTime(focusedMonth.year, focusedMonth.month - 1);
//     notifyListeners();
//   }

//   void goToNextMonth() {
//     focusedMonth = DateTime(focusedMonth.year, focusedMonth.month + 1);
//     notifyListeners();
//   }

//   void selectDate(DateTime date) {
//     selectedDate = _dateOnly(date);
//     notifyListeners();
//   }

//   bool isHoliday(DateTime day) => _holidaysProvider.hasHoliday(day);

//   bool isSelectable(DateTime day) {
//     final DateTime normalized = _dateOnly(day);
//     if (normalized.isBefore(_minimumDate)) {
//       return false;
//     }
//     if (normalized.isAfter(_maximumDate)) {
//       return false;
//     }
//     return !isHoliday(normalized);
//   }

//   static DateTime _dateOnly(DateTime dateTime) =>
//       DateTime(dateTime.year, dateTime.month, dateTime.day);
// }

// class _CalendarCellData {
//   final DateTime date;
//   final bool isCurrentMonth;

//   _CalendarCellData({required this.date, required this.isCurrentMonth});
// }
