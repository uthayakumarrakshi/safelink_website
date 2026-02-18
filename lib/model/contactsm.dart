// class TContact {
//   int? _id;
//   String? _number;
//   String? _name;

//   TContact(this._number, this._name);
//   TContact.withId(this._id, this._number, this._name);

//   //getters
//   int get id => _id!;
//   String get number => _number!;
//   String get name => _name!;

//   @override
//   String toString() {
//     return 'Contact: {id: $_id, name: $_name, number: $_number}';
//   }

//   //setters
//   set number(String newNumber) => this._number = newNumber;
//   set name(String newName) => this._name = newName;

//   //convert a Contact object to a Map object
//   Map<String, dynamic> toMap() {
//     var map = new Map<String, dynamic>();

//     map['id'] = this._id;
//     map['number'] = this._number;
//     map['name'] = this._name;

//     return map;
//   }

//   //Extract a Contact Object from a Map object
//   TContact.fromMapObject(Map<String, dynamic> map) {
//     this._id = map['id'];
//     this._number = map['number'];
//     this._name = map['name'];
//   }
// }

// class TContact {
//   int? _id;
//   String? _number;
//   String? _name;

//   TContact(this._number, this._name);
//   TContact.withId(this._id, this._number, this._name);

//   //getters
//   int get id => _id!;
//   String get number => _number!;
//   String get name => _name!;

//   @override
//   String toString() {
//     return 'Contact: {id: $_id, name: $_name, number: $_number}';
//   }

//   //setters
//   set number(String newNumber) => this._number = newNumber;
//   set name(String newName) => this._name = newName;

//   //convert a Contact object to a Map object
//   Map<String, dynamic> toMap() {
//     var map = new Map<String, dynamic>();

//     map['id'] = this._id;
//     map['number'] = this._number;
//     map['name'] = this._name;

//     return map;
//   }

//   //Extract a Contact Object from a Map object
//   TContact.fromMapObject(Map<String, dynamic> map) {
//     this._id = map['id'];
//     this._number = map['number'];
//     this._name = map['name'];
//   }
// }

import 'package:hive/hive.dart';

part 'contactsm.g.dart'; // This will be generated

@HiveType(typeId: 0)
class TContact {
  @HiveField(0)
  int? id;
  
  @HiveField(1)
  String name;
  
  @HiveField(2)
  String number;

  TContact({
    this.id,
    required this.name,
    required this.number,
  });

  // Constructor with ID
  TContact.withId(this.id, this.number, this.name);

  @override
  String toString() {
    return 'Contact: {id: $id, name: $name, number: $number}';
  }

  // Convert to Map (useful for debugging)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'number': number,
    };
  }

  // Create from Map
  factory TContact.fromMapObject(Map<String, dynamic> map) {
    return TContact(
      id: map['id'],
      name: map['name'] ?? '',
      number: map['number'] ?? '',
    );
  }
}