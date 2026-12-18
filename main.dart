/*
    Метод	Назначение
    add()	Прибавление временного интервала
    subtract()	Вычитание временного интервала
    difference()	Получение разницы между двумя датами
    isBefore()	Проверка, наступает ли указанное время раньше другого
    isAfter()	Проверка, наступает ли указанное время позже другого
    */

import 'employee.dart';
import 'work_day.dart';

void main() {
  WorkDay workDay = WorkDay(
    timeStart: DateTime(2026, 12, 16, 8, 15),
    lengthWorkDay: Duration(hours: 8),
    lunchTime: Duration(hours: 1),
  );
  Employee employee = Employee(id: 1, name: 'Роман');
  workDay.timeStart = DateTime(2026, 12, 16, 11, 0);

  workDay.addAbsence(Duration(minutes: 30));
  workDay.addAbsence(Duration(minutes: 45));

  Duration totalAbsence = workDay.totalAbsence;
  DateTime plannedEnd = workDay.plannedEnd;

  print('-----------------------------------');
  
  try{
    workDay.finishWork(DateTime(2026, 12, 16, 18, 00));
  }
  on ArgumentError catch (error){
    print('Ошибка! ${error.message}');
  }

  final actualEnd = workDay.actualEnd;
  final actualWork = workDay.actualWork;
  final overtime = workDay.overtime;
  final undertime = workDay.undertime;
  final status = workDay.status;

  print('Сотрудник: ${employee.name}');
  print('Начало рабочего дня: ${formatDateTime(workDay.timeStart)}');
  print('Плановое окончание: ${formatDateTime(plannedEnd)}');

  if (actualEnd != null) {
    print('Фактическое окончание: ${formatDateTime(actualEnd)}');
  }
  if (actualWork != null) {
    print('Фактически отработано: ${formatDuration(actualWork)}');
  }

  String statusAfter = 'переработка';
  String statusBefore = 'недоработка';

   switch(status)
   {
    case WorkDayStatus.inProgress:
        print('Рабочий день продолжается');
    case WorkDayStatus.overtime:
    {
        if(overtime == null)
        {
            break;
        }
        print('Статус: ${statusAfter}');
        print('Переработка: ${formatDuration(overtime)}');
    }
    case WorkDayStatus.undertime:
    {
        if(undertime == null)
        {
            break;
        }
        print('Статус: ${statusBefore}');
        print('Недоработка: ${formatDuration(undertime)}');
    }
    case WorkDayStatus.completedOnTime:
    print('Рабочая норма выполнена');
   } 

  print('Суммарное отсутствие: ${formatDuration(totalAbsence)}');

  print('------------------------------------');
  print('Имя: ${employee.name}');

  employee.name = 'Александр';

  print('Имя после изменения: ${employee.name}');

  employee.name = "";

  print('Ввели пустую строку: ${employee.name}');
}

String formatDuration(Duration duration) =>
    '${duration.inHours} ч ${duration.inMinutes % 60} мин';

String formatDateTime(DateTime datetime) =>
    '${datetime.hour}:${datetime.minute}';
