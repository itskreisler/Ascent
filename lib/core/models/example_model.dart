// This is an example of a data model class.
// Models are used to represent the structure of your data.
// For example, you could have a `UserModel` to represent a user's profile.

// It's a good practice to make your models immutable by using final properties
// and creating a new instance of the model when you need to update it.
// Packages like `freezed` can help you create immutable models with less boilerplate.

class ExampleModel {
  final int id;
  final String name;

  ExampleModel({
    required this.id,
    required this.name,
  });

  // A factory constructor to create a new `ExampleModel` from a JSON object.
  factory ExampleModel.fromJson(Map<String, dynamic> json) {
    return ExampleModel(
      id: json['id'],
      name: json['name'],
    );
  }

  // A method to convert a `ExampleModel` instance to a JSON object.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}
