class WorkDay {
  DateTime _timeStart;
  DateTime? _actualEnd;
  final Duration _lengthWorkDay;
  final Duration _lunchTime;
  final List<Duration> _absences = [];

  WorkDay({
    required DateTime timeStart,
    Duration lengthWorkDay = const Duration(hours: 8),
    Duration lunchTime = const Duration(hours: 1),
  }) : _timeStart = timeStart,
       _lengthWorkDay = lengthWorkDay,
       _lunchTime = lunchTime
  {
    if(_lengthWorkDay <= Duration.zero)
    {
      throw ArgumentError('Время должно быть больше нуля');
    }
    if(_lunchTime < const Duration(minutes:30) || _lunchTime > const Duration(minutes:60))
    {
      throw ArgumentError('Укажите время обеда от 30 минут до часу');
    }
  }
  //начало рабочего дня
  DateTime get timeStart => _timeStart;
  //длина рабочего дня
  Duration get lengthWorkDay => _lengthWorkDay;
  //обеденный перерыв
  Duration get lunchTime => _lunchTime;
  //отсутствие на рабочем месте
  Duration get totalAbsence {
    Duration total = Duration.zero;
    for (Duration absence in _absences) {
      total += absence;
    }
    return total;
  }
  //конец рабочего времени
  DateTime? get actualEnd => _actualEnd;
  //планируемый конец рабочего времени
  DateTime get plannedEnd =>
      _timeStart.add(_lengthWorkDay).add(_lunchTime).add(totalAbsence);
  //отработанное реальное время (с учетом обеда и прогулов)    
  Duration? get actualWork {
    final end = _actualEnd;
    if (end == null) {
      return null;
    }
    return end.difference(_timeStart) - _lunchTime - totalAbsence;
  }
  //переработанное время
  Duration? get overtime {
    final end = _actualEnd;
    if (end == null) {
      return null;
    }

    if (end.isAfter(plannedEnd)) {
      return end.difference(plannedEnd);
    } else {
      return Duration.zero;
    }
  }
  //неотработанное время
  Duration? get undertime {
    final end = _actualEnd;
    if (end == null) {
      return null;
    }
    if (end.isBefore(plannedEnd)) {
      return plannedEnd.difference(end);
    }
    else
    {
      return Duration.zero;
    }
  }
  //узнаем текущий статус (работаем, переработали и тд)
  WorkDayStatus get status{
    final over = overtime;
    final under = undertime;
    if(over == null || under == null)
    {
      return WorkDayStatus.inProgress;
    }
    else if(over > Duration.zero)
    {
      return WorkDayStatus.overtime;
    }
    else if(under > Duration.zero)
    {
      return WorkDayStatus.undertime;
    }
    else
    {
      return WorkDayStatus.completedOnTime;
    }
  }

  //установить время начало рабочего дня
  set timeStart(DateTime value) {
    final end = _actualEnd;
    if(end != null && value.isAfter(end))
    {
       throw ArgumentError('Начало рабочего дня нельзя установить после завршения рабочего дня.'); 
    }
    _timeStart = value;
  }

  //получить неотработанное время 
  void addAbsence(Duration absence) => _absences.add(absence);

  //Узнать время рабочего дня
  void finishWork(DateTime end) {
      if(end.isBefore(_timeStart))
      {
          throw ArgumentError('Конец рабочего дня нельзя установить раньше начала рабочего дня');
      }
    _actualEnd = end;
  }
}

enum WorkDayStatus{
  inProgress,
  overtime,
  undertime,
  completedOnTime
}