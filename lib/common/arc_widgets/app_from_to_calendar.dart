import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class AppFromToCalendarWidget extends StatefulWidget {
  const AppFromToCalendarWidget({
    super.key,
    required this.allowedRangePerRequest,
    required this.allowedMaxRange,
    required this.submitDates,
    required this.startDefaultRange,
    this.initializeRange = true,
  });

  final int allowedRangePerRequest;
  final int allowedMaxRange;
  final bool initializeRange;
  final int startDefaultRange;

  final Function(DateTime fromDate, DateTime toDate) submitDates;

  @override
  FromToCalendarState createState() => FromToCalendarState();
}

class FromToCalendarState extends State<AppFromToCalendarWidget> {
  final PageController _fromController = PageController();
  final PageController _toController = PageController();
  late DateTime _toDate;
  late DateTime _fromDate;
  late DateTime _fromCalendarFirstDate;
  late DateTime _fromCalendarLastDate;
  late DateTime _toCalendarFirstDate;
  late DateTime _toCalendarLastDate;
  late ValueNotifier<DateTime> _fromCalendarFocusedDay;
  late ValueNotifier<DateTime> _toCalendarFocusedDay;

  String _formatDate(DateTime date) {
    return DateFormat('d MMM, y').format(date);
  }

  void _initializeDates() {
    final now = DateTime.now();
    _toDate = now;
    _fromDate = _toDate.subtract(Duration(days: widget.startDefaultRange));
    _fromCalendarFirstDate =
        now.subtract(Duration(days: widget.allowedMaxRange));
    _toCalendarFirstDate = _fromDate;
    _fromCalendarLastDate = now;
    _toCalendarLastDate = now;
    _fromCalendarFocusedDay = ValueNotifier(_fromDate);
    _toCalendarFocusedDay = ValueNotifier(_toDate);
  }

  @override
  void dispose() {
    _fromCalendarFocusedDay.dispose();
    _toCalendarFocusedDay.dispose();
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _initializeDates();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showCalendarDialog(
        isFrom: true,
        allowedRangePerRequest: widget.allowedRangePerRequest,
        callback: () {
          setState(() {});
          _showCalendarDialog(
              isFrom: false,
              callback: () {
                setState(() {});
                widget.submitDates(_fromDate, _toDate);
              },
              pageController: _toController,
              selectedDate: _toDate,
              dismissible: false,
              allowedRangePerRequest: widget.allowedRangePerRequest);
        },
        pageController: _fromController,
        selectedDate: _fromDate,
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border.all(
            color:
                Theme.of(context).inputDecorationTheme.border!.borderSide.color,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            widget.initializeRange
                ? Row(
                    children: [
                      Text(
                        '${'from'}: ',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        _formatDate(_fromDate),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(
                        width: 20.0,
                      ),
                      Text(
                        '${'to'}: ',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        _formatDate(_toDate),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(
                        width: 10.0,
                      ),
                    ],
                  )
                : Text('select_date_range_hint',
                    style: Theme.of(context).textTheme.titleMedium),
            Icon(
              Icons.calendar_month,
              color: Theme.of(context).primaryColor,
            )
          ],
        ),
      ),
    );
  }

  _showCalendarDialog({
    required bool isFrom,
    required VoidCallback callback,
    required PageController pageController,
    required DateTime selectedDate,
    bool dismissible = true,
    required int allowedRangePerRequest,
  }) {
    showGeneralDialog(
      pageBuilder: (context, animation1, animation2) {
        return Container();
      },
      barrierLabel: '',
      transitionBuilder: (context, a1, a2, widget) {
        return Transform.scale(
          scale: a1.value,
          child: Opacity(
            opacity: a1.value,
            child: Dialog(
              child: StatefulBuilder(
                  builder: (BuildContext context, StateSetter setState) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 100,
                      width: double.infinity,
                      color: Theme.of(context).primaryColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isFrom ? 'title_from_date' : 'title_to_date',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Expanded(
                            child: Text(
                              isFrom
                                  ? _formatDate(_fromCalendarFocusedDay.value)
                                  : _formatDate(_toCalendarFocusedDay.value),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          ValueListenableBuilder<DateTime>(
                            valueListenable: isFrom
                                ? _fromCalendarFocusedDay
                                : _toCalendarFocusedDay,
                            builder: (context, value, _) {
                              return _CalendarHeader(
                                focusedDay: value,
                                onLeftArrowTap: () {
                                  pageController.previousPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeOut,
                                  );
                                },
                                onRightArrowTap: () {
                                  pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeOut,
                                  );
                                },
                              );
                            },
                          ),
                          const SizedBox(
                            height: 10.0,
                          ),
                          TableCalendar(
                            onPageChanged: (focusedDay) {
                              if (isFrom) {
                                _fromCalendarFocusedDay.value = focusedDay;
                              } else {
                                _toCalendarFocusedDay.value = focusedDay;
                              }
                            },
                            onCalendarCreated: (controller) =>
                                pageController = controller,
                            focusedDay: isFrom
                                ? _fromCalendarFocusedDay.value
                                : _toCalendarFocusedDay.value,
                            firstDay: isFrom
                                ? _fromCalendarFirstDate
                                : _toCalendarFirstDate,
                            lastDay: isFrom
                                ? _fromCalendarLastDate
                                : _toCalendarLastDate,
                            selectedDayPredicate: (day) {
                              return isSameDay(selectedDate, day);
                            },
                            calendarBuilders: CalendarBuilders(
                              dowBuilder: (context, day) {
                                final text = DateFormat.E().format(day)[0];
                                return Center(
                                  child: Text(
                                    text,
                                    style: const TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                );
                              },
                            ),
                            calendarStyle: CalendarStyle(
                                outsideDaysVisible: false,
                                selectedDecoration: BoxDecoration(
                                  color: Theme.of(context).primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                todayDecoration: const BoxDecoration(),
                                todayTextStyle:
                                    const TextStyle(color: Colors.black)),
                            headerVisible: false,
                            onDaySelected: (selectedDay, focusedDay) {
                              setState(() {
                                selectedDate = selectedDay;
                                if (isFrom) {
                                  _fromCalendarFocusedDay.value = selectedDay;
                                  _fromDate = selectedDate;
                                  _toCalendarFirstDate = _fromDate;

                                  final temp = _fromDate.add(
                                      Duration(days: allowedRangePerRequest));
                                  _toCalendarLastDate =
                                      temp.isBefore(DateTime.now())
                                          ? temp
                                          : DateTime.now();
                                  _toDate = _toCalendarLastDate;
                                  _toCalendarFocusedDay.value = _toDate;
                                } else {
                                  _toCalendarFocusedDay.value = selectedDay;
                                  _toDate = selectedDate;
                                }
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Divider(),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              callback();
                            },
                            child: Text(
                              'lbl_ok',
                              style: TextStyle(
                                  color: Theme.of(context).primaryColor),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                );
              }),
            ),
          ),
        );
      },
      context: context,
      barrierDismissible: dismissible,
    );
  }
}

class _CalendarHeader extends StatelessWidget {
  final DateTime focusedDay;
  final VoidCallback onLeftArrowTap;
  final VoidCallback onRightArrowTap;

  const _CalendarHeader({
    required this.focusedDay,
    required this.onLeftArrowTap,
    required this.onRightArrowTap,
  });

  @override
  Widget build(BuildContext context) {
    final headerText = DateFormat.MMMM().format(focusedDay);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.arrow_left,
                  color: Colors.grey,
                ),
                onPressed: onLeftArrowTap,
              ),
              Text(
                headerText,
                style: const TextStyle(fontSize: 20.0),
              ),
              IconButton(
                icon: const Icon(
                  Icons.arrow_right,
                  color: Colors.grey,
                ),
                onPressed: onRightArrowTap,
              ),
            ],
          ),
          const Divider(),
        ],
      ),
    );
  }
}
