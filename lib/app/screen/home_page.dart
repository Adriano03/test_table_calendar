import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<DateTime> _daysWithEvents = [
    DateTime.utc(2024, 08, 12),
    DateTime.utc(2024, 08, 26),
    DateTime.utc(2024, 08, 29),
    DateTime.utc(2024, 08, 06),
  ];

  final List<DateTime> _daysReserve = [
    DateTime.utc(2024, 09, 15),
    DateTime.utc(2024, 09, 22),
    DateTime.utc(2024, 09, 02),
    DateTime.utc(2024, 09, 07),
  ];

  DateTime? _selectedDay;
  DateTime? _selectedStartDay;
  DateTime? _selectedEndDay;
  // CalendarFormat _calendarFormat = CalendarFormat.month;
  List _events = [];

  List _eventLoader(DateTime dateTime) {
    if (_daysWithEvents.contains(dateTime)) {
      return [
        'Evento na casa do Klh',
        'Festa de aniversário',
        'Jogo de bola',
        'Apresentação no faustão',
        'Festa de aniversário',
        'Jogo de bola',
        'Apresentação no faustão',
      ];
    }
    return [];
  }

  DateTime _focusedDay = DateTime.now();
  DateTime? _rangeStart;
  DateTime? _rangeEnd;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Table Calendar'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            children: [
              //! Calendário com Range
              // TableCalendar(
              //   firstDay: DateTime.now(),
              //   lastDay: DateTime(2099),
              //   focusedDay: _focusedDay,
              //   enabledDayPredicate: (day) {
              //     return !_daysWithEvents.contains(day);
              //   },
              //   rangeStartDay: _rangeStart,
              //   rangeEndDay: _rangeEnd,
              //   rangeSelectionMode: RangeSelectionMode.toggledOn,
              //   onRangeSelected: (start, end, focusedDay) {
              //     setState(() {
              //       _focusedDay = focusedDay;
              //       _rangeStart = start;
              //       _rangeEnd = end;
              //     });
              //   },
              //   onPageChanged: (focusedDay) {
              //     _focusedDay = focusedDay;
              //   },
              // ),
              TextButton(
                onPressed: () {
                  log('Data inicial: $_rangeStart | Data final $_rangeEnd');
                },
                child: const Text('enviar'),
              ),
              //! Calendário padrão
              TableCalendar(
                currentDay: _selectedDay,
                focusedDay: _focusedDay,
                // rangeSelectionMode: RangeSelectionMode.toggledOn,
                rangeStartDay: _selectedStartDay,
                rangeEndDay: _selectedEndDay,
                onRangeSelected: (start, end, focusedDay) {
                  setState(() {
                    _selectedStartDay = start;
                    _selectedEndDay = end;
                  });
                },
                firstDay: DateTime.utc(2023, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                onDaySelected: (selectedDay, focusedDay) {
                  _events = _eventLoader(selectedDay);

                  setState(() {
                    log('selectedDay $selectedDay focusedDay $focusedDay');
                    _selectedDay = selectedDay;
                  });
                },

                selectedDayPredicate: (day) {
                  return _daysWithEvents.contains(day);
                },
                enabledDayPredicate: (day) {
                  return !_daysReserve.contains(day);
                },
                holidayPredicate: (day) {
                  if (day == DateTime.utc(2023, 12, 25)) {
                    return true;
                  }
                  return false;
                },
                eventLoader: _eventLoader,
                locale: 'pt_BR',
                availableGestures: AvailableGestures.horizontalSwipe,
                headerStyle: const HeaderStyle(
                  titleCentered: true,
                  formatButtonVisible: false,
                  titleTextStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                calendarStyle: const CalendarStyle(
                  defaultTextStyle: TextStyle(color: Colors.blue),
                  weekendTextStyle: TextStyle(color: Colors.blue),
                  disabledTextStyle: TextStyle(
                    color: Colors.grey,
                    decoration: TextDecoration.lineThrough,
                  ),
                  holidayTextStyle: TextStyle(color: Colors.lightBlueAccent),
                  markerMargin: EdgeInsets.symmetric(horizontal: 1),
                  markerDecoration: BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
                  todayTextStyle: TextStyle(color: Colors.white),
                  todayDecoration: BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                height: 20,
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: _events.length,
                  itemBuilder: (context, index) {
                    return Text(_events[index].toString());
                  },
                  separatorBuilder: (context, index) => const SizedBox(width: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
