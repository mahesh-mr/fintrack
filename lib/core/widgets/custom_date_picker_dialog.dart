// import 'package:fintrack/controller/common/providers/custom_date_picker/custom_date_picker_provider.dart';
// import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
// import 'package:fintrack/core/themes/text/app_text.dart';
// import 'package:fintrack/core/utils/ui_utils.dart';
// import 'package:flutter/material.dart';
// import 'package:fintrack/core/utils/mesurements.dart';
// import 'package:intl/intl.dart';

// /// Dialog calendar matching delivery picker style without holiday markers.
// class CustomDatePickerDialog extends StatefulWidget {
//   const CustomDatePickerDialog({
//     super.key,
//     required this.initialDate,
//     required this.minimumDate,
//     required this.maximumDate,
//     this.initialEndDate,
//     this.isRangeMode = false,
//     this.datePickerProvider,
//   });

//   final DateTime initialDate;
//   final DateTime minimumDate;
//   final DateTime maximumDate;
//   final DateTime? initialEndDate;
//   final bool isRangeMode;

//   /// Optional; a new [CustomDatePickerProvider] is created when omitted.
//   final CustomDatePickerProvider? datePickerProvider;

//   @override
//   State<CustomDatePickerDialog> createState() => _CustomDatePickerDialogState();
// }

// class _CustomDatePickerDialogState extends State<CustomDatePickerDialog> {
//   late final CustomDatePickerProvider _provider;
//   late final bool _ownsProvider;

//   @override
//   void initState() {
//     super.initState();
//     _ownsProvider = widget.datePickerProvider == null;
//     _provider = widget.datePickerProvider ?? CustomDatePickerProvider();
//     _provider.prepare(
//       initialDate: widget.initialDate,
//       initialEndDate: widget.initialEndDate,
//       minimumDate: widget.minimumDate,
//       maximumDate: widget.maximumDate,
//       rangeMode: widget.isRangeMode,
//     );
//   }

//   @override
//   void dispose() {
//     if (_ownsProvider) {
//       _provider.dispose();
//     }
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ListenableBuilder(
//       listenable: _provider,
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
//                 if (widget.isRangeMode) ...[
//                   SizedBox(height: 6.rh(context)),
//                   _rangeHint(context),
//                 ],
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
//                         if (widget.isRangeMode) {
//                           final DateTimeRange? range = _provider.selectedRange;
//                           if (range == null) return;
//                           Navigator.of(context).pop(range);
//                           return;
//                         }
//                         if (!_provider.isSelectable(_provider.selectedDate)) {
//                           return;
//                         }
//                         Navigator.of(context).pop(_provider.selectedDate);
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
//         _navButton(
//           context: context,
//           icon: Icons.chevron_left,
//           onPressed: _provider.goToPreviousMonth,
//         ),
//         Expanded(
//           child: UiUtils.textWidgetCard(
//             title: DateFormat('MMMM yyyy').format(_provider.focusedMonth),
//             context: context,
//             styleType: TextStyleType.subtitle2,
//             fw: FontWeight.w700,
//             color: context.textColor,
//             textAlign: TextAlign.center,
//           ),
//         ),
//         _navButton(
//           context: context,
//           icon: Icons.chevron_right,
//           onPressed: _provider.goToNextMonth,
//         ),
//       ],
//     );
//   }

//   Widget _navButton({
//     required BuildContext context,
//     required IconData icon,
//     required VoidCallback onPressed,
//   }) {
//     return InkWell(
//       onTap: onPressed,
//       borderRadius: BorderRadius.circular(8.rf(context)),
//       child: Padding(
//         padding: EdgeInsets.all(8.rw(context)),
//         child: Icon(icon, color: context.textColor, size: 22.rf(context)),
//       ),
//     );
//   }

//   Widget _rangeHint(BuildContext context) {
//     final DateTime? start = _provider.rangeStart;
//     final DateTime? end = _provider.rangeEnd;
//     String label = 'Select from date, then to date';
//     if (start != null && end != null) {
//       label =
//           '${DateFormat('d MMM yyyy').format(start)} - ${DateFormat('d MMM yyyy').format(end)}';
//     } else if (start != null) {
//       label = 'From ${DateFormat('d MMM yyyy').format(start)} — pick to date';
//     }
//     return UiUtils.textWidgetCard(
//       title: label,
//       context: context,
//       styleType: TextStyleType.extraSmallRegular,
//       color: context.textColor,
//       textAlign: TextAlign.center,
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
//       _provider.focusedMonth,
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
//     final bool isRangeMode = widget.isRangeMode;
//     final bool isRangeStart = isRangeMode && _provider.isRangeStart(day);
//     final bool isRangeEnd = isRangeMode && _provider.isRangeEnd(day);
//     final bool isInRange = isRangeMode && _provider.isInRange(day);
//     final bool isSelected = isRangeMode
//         ? isRangeStart || isRangeEnd
//         : _isSameDay(day, _provider.selectedDate);
//     final bool isToday = _isSameDay(day, _dateOnly(DateTime.now()));
//     final bool isCurrentMonth = dayData.isCurrentMonth;
//     final bool isSunday = day.weekday == DateTime.sunday;
//     final bool selectable = _provider.isSelectable(day);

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
//     } else if (isInRange) {
//       backgroundColor = context.mainColor.withValues(alpha: 0.18);
//       textColor = isSunday ? context.failureColor : context.textColor;
//     } else if (isToday) {
//       backgroundColor = context.mainColor.withValues(alpha: 0.24);
//       border = Border.all(color: context.mainColor.withValues(alpha: 0.55));
//       textColor = isSunday ? context.failureColor : context.textColor;
//     } else if (isSunday) {
//       textColor = isCurrentMonth
//           ? context.failureColor
//           : context.failureColor.withValues(alpha: 0.55);
//     }

//     return InkWell(
//       onTap: () {
//         if (!_provider.isSelectable(day)) {
//           return;
//         }
//         _provider.selectDate(day);
//       },
//       borderRadius: BorderRadius.circular(8.rf(context)),
//       child: Padding(
//         padding: EdgeInsets.symmetric(vertical: 3.rh(context)),
//         child: Container(
//           height: 30.rh(context),
//           width: 30.rh(context),
//           decoration: BoxDecoration(
//             color: backgroundColor,
//             borderRadius: BorderRadius.circular(7.rf(context)),
//             border: border,
//           ),
//           child: Center(
//             child: UiUtils.textWidgetCard(
//               title: '${day.day}',
//               context: context,
//               styleType: TextStyleType.bodyText2,
//               fw: FontWeight.w600,
//               color: textColor,
//             ),
//           ),
//         ),
//       ),
//     );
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

// class _CalendarCellData {
//   final DateTime date;
//   final bool isCurrentMonth;

//   _CalendarCellData({required this.date, required this.isCurrentMonth});
// }
