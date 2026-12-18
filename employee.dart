class Employee {
  final int _id;
  String _name;
  Employee({
    required int id, 
    required String name
    }) : _id = id, 
    _name = name;

  int get id => _id;
  String get name => _name;

  set name(String value) {
    if (value.isNotEmpty) {
      _name = value; 
    }
    else if(value.isEmpty)
    {
        print('Имя не может быть пустым! Введите корректное значение!');
    }
  }
}
