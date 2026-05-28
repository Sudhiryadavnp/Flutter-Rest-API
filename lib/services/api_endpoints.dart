class ApiEndpoints {
  // Base configuration
  static const String baseUrl = 'https://fakestoreapi.com/';
  
  // Advanced configuration
  static const int connectionTimeout = 10; // in seconds
  static const int receiveTimeout = 10;    // in seconds

  // Specific API routes
  static const String posts = 'posts';
  static const String comments = 'comments';
}