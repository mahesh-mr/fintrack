// import 'package:flutter/material.dart';

// class HolidayEvent {
//   final String title;
//   final String? reason;
//   final String? leaveMode;
//   final int status;
//   final DateTime date;
//   final int? leaveStatus;

//   HolidayEvent({
//     required this.title,
//     required this.date,
//     required this.status,
//     this.reason,
//     this.leaveMode,
//     this.leaveStatus,
//   });
// }

// class HollydaysProvider with ChangeNotifier {
//   HollydaysProvider() {
//     _selectedDate = _dateOnly(DateTime.now());
//     _focusedMonth = DateTime(_selectedDate.year, _selectedDate.month);
//   }

//   late DateTime _selectedDate;
//   late DateTime _focusedMonth;
//   final Map<String, List<HolidayEvent>> _holidayMap =
//       <String, List<HolidayEvent>>{};

//   DateTime get selectedDate => _selectedDate;
//   DateTime get focusedMonth => _focusedMonth;

//   List<HolidayEvent> get selectedDayEvents =>
//       _holidayMap[_dayKey(_selectedDate)] ?? const <HolidayEvent>[];

//   void goToPreviousMonth() {
//     _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
//     notifyListeners();
//   }

//   void goToNextMonth() {
//     _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1);
//     notifyListeners();
//   }

//   void selectDate(DateTime date) {
//     final normalized = _dateOnly(date);
//     _selectedDate = normalized;
//     _focusedMonth = DateTime(normalized.year, normalized.month);
//     notifyListeners();
//   }

//   bool isToday(DateTime day) =>
//       _isSameDay(_dateOnly(day), _dateOnly(DateTime.now()));

//   bool isSelectedDate(DateTime day) =>
//       _isSameDay(_dateOnly(day), _selectedDate);

//   bool hasHoliday(DateTime day) =>
//       _holidayMap.containsKey(_dayKey(_dateOnly(day)));

//   int? statusForDay(DateTime day) {
//     final List<HolidayEvent> events = eventsForDay(day);
//     if (events.isEmpty) {
//       return null;
//     }
//     if (events.any((HolidayEvent event) => event.status == 0)) {
//       return 0;
//     }
//     return 1;
//   }

//   List<HolidayEvent> eventsForDay(DateTime day) =>
//       _holidayMap[_dayKey(_dateOnly(day))] ?? const <HolidayEvent>[];

//   void setHolidays(List<HolidayEvent> holidays) {
//     _holidayMap.clear();
//     for (final HolidayEvent holiday in holidays) {
//       final String key = _dayKey(_dateOnly(holiday.date));
//       final list = _holidayMap.putIfAbsent(key, () => <HolidayEvent>[]);
//       list.add(holiday);
//     }
//     notifyListeners();
//   }

//   void setHolidaysFromApi(HollydayModel? model) {
//     final Holidays? monthData = model?.holidays;
//     if (monthData == null) {
//       setHolidays(const <HolidayEvent>[]);
//       return;
//     }

//     final List<HolidayMonth> allHolidays = <HolidayMonth>[
//       ...?monthData.january,
//       ...?monthData.february,
//       ...?monthData.march,
//       ...?monthData.april,
//       ...?monthData.may,
//       ...?monthData.june,
//       ...?monthData.july,
//       ...?monthData.august,
//       ...?monthData.september,
//       ...?monthData.october,
//       ...?monthData.november,
//       ...?monthData.december,
//     ];

//     final List<HolidayEvent> events = <HolidayEvent>[];
//     for (final HolidayMonth holiday in allHolidays) {
//       final DateTime? parsedDate = DateTime.tryParse(holiday.holidayDate ?? '');
//       if (parsedDate == null) {
//         continue;
//       }
//       final int eventStatus = holiday.status ?? 1;
//       events.add(
//         HolidayEvent(
//           title:
//               (holiday.holidayName == null ||
//                   holiday.holidayName!.trim().isEmpty)
//               ? 'Holiday'
//               : holiday.holidayName!.trim(),
//           date: _dateOnly(parsedDate),
//           status: eventStatus,
//           reason: eventStatus == 1 ? null : _normalize(holiday.reason),
//           leaveMode: eventStatus == 1 ? null : _normalize(holiday.leaveMode),
//           leaveStatus: holiday.leaveStatus,
//         ),
//       );
//     }

//     setHolidays(events);
//   }

//   bool _isSameDay(DateTime a, DateTime b) =>
//       a.year == b.year && a.month == b.month && a.day == b.day;

//   DateTime _dateOnly(DateTime dateTime) =>
//       DateTime(dateTime.year, dateTime.month, dateTime.day);

//   String _dayKey(DateTime dateTime) {
//     final String year = dateTime.year.toString();
//     final String month = dateTime.month.toString().padLeft(2, '0');
//     final String day = dateTime.day.toString().padLeft(2, '0');
//     return '$year-$month-$day';
//   }

//   String? _normalize(String? value) {
//     if (value == null) {
//       return null;
//     }
//     final String cleaned = value.trim();
//     if (cleaned.isEmpty || cleaned.toLowerCase() == 'null') {
//       return null;
//     }
//     return cleaned;
//   }
// }
