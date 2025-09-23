// This is an example of an interface (using an abstract class).
// Interfaces define a contract that other classes must follow.
// This is useful for creating loosely coupled components and for dependency injection.

// For example, you could have a `UserRepository` interface that defines
// how to fetch and update user data, and then have different implementations
// for a remote API and a local database.

abstract class ExampleRepository {
  // A method to fetch data.
  Future<String> fetchData();

  // A method to post data.
  Future<void> postData(String data);
}

// An example implementation of the interface.
class ExampleRepositoryImpl implements ExampleRepository {
  @override
  Future<String> fetchData() async {
    // In a real implementation, you would make an API call or query a database here.
    await Future.delayed(const Duration(seconds: 1));
    return 'Data from repository';
  }

  @override
  Future<void> postData(String data) async {
    // In a real implementation, you would make an API call or save to a database here.
    print('Posting data: $data');
    await Future.delayed(const Duration(seconds: 1));
  }
}
