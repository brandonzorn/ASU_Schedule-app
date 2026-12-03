import "package:asu_schedule/models/schedule_models.dart";
import "package:asu_schedule/utils/date_format.dart";

class DaySchedule {
  final int weekdayIndex;
  final String dateStr;
  final List<ScheduleLesson> lessons;
  final List<ScheduleCancellation> cancellations;

  const DaySchedule({
    required this.weekdayIndex,
    required this.dateStr,
    required this.lessons,
    required this.cancellations,
  });
}

int _compareLessons(ScheduleLesson a, ScheduleLesson b) {
  final int byPair = a.pair.compareTo(b.pair);
  if (byPair != 0) {
    return byPair;
  }
  final int bySubgroup = (a.subgroup ?? 0).compareTo(b.subgroup ?? 0);
  return bySubgroup != 0 ? bySubgroup : a.id.compareTo(b.id);
}

List<DaySchedule> groupScheduleByDay(ScheduleWeek schedule) {
  final DateTime start = DateTime.parse("${schedule.weekStart}T00:00:00Z");

  final Map<String, List<ScheduleLesson>> lessonsByDate =
      <String, List<ScheduleLesson>>{};
  for (final ScheduleLesson lesson in schedule.lessons) {
    (lessonsByDate[lesson.date] ??= <ScheduleLesson>[]).add(lesson);
  }

  final List<DaySchedule> days = <DaySchedule>[];
  for (int i = 0; i < DateTime.daysPerWeek; i++) {
    final DateTime date = DateTime.utc(start.year, start.month, start.day + i);
    final String dateStr = toIsoDate(date);

    final List<ScheduleLesson> dayLessons = (lessonsByDate[dateStr] ?? const [])
      ..sort(_compareLessons);

    final List<ScheduleCancellation> cancellations = schedule.cancellations
        .where(
          (ScheduleCancellation c) =>
              dateStr.compareTo(c.startDate) >= 0 &&
              dateStr.compareTo(c.endDate) <= 0,
        )
        .toList();

    if ((dayLessons.isEmpty) && cancellations.isEmpty) {
      continue;
    }

    days.add(
      DaySchedule(
        weekdayIndex: date.weekday - 1,
        dateStr: dateStr,
        lessons: dayLessons,
        cancellations: cancellations,
      ),
    );
  }
  return days;
}
