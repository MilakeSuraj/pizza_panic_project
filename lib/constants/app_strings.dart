class AppStrings {
  // App General
  static const String appName = 'Pizza Panic';
  static const String appSubtitle = 'Mamma Mia\'s Pizza Palace';
  static const String staffPortal = 'Staff Portal';
  static const String internalOnly = 'Internal Use Only';

  // Authentication
  static const String login = 'Staff Login';
  static const String signup = 'Register as Staff';
  static const String logout = 'Logout';
  static const String toggleTheme = 'Toggle Theme';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String name = 'Staff Name';
  static const String dontHaveAccount = 'Not registered yet?';
  static const String alreadyHaveAccount = 'Already have credentials?';

  // Navigation
  static const String home = 'Orders';
  static const String orders = 'All Orders';
  static const String profile = 'Profile';
  static const String details = 'Order Details';

  // Orders
  static const String myOrders = 'Current Orders';
  static const String trackOrder = 'Order Progress';
  static const String noOrders = 'No orders in queue';
  static const String orderNow = 'View Menu';
  static const String swipeToOrder = 'Swipe to complete';
  static const String placeOrder = 'Create Order';
  static const String deleteOrder = 'Remove Order?';
  static const String deleteConfirmation = 'Are you sure want to delete order?';
  static const String yes = 'Yes';
  static const String no = 'No';
  static const String ok = 'OK';
  static const String cancel = 'Cancel';

  // Order Status
  static const String placed = 'Order Placed';
  static const String preparing = 'Preparing';
  static const String outForDelivery = 'On the Way';
  static const String delivered = 'Delivered';

  // Order Details
  static const String quantity = 'Quantity';
  static const String address = 'Delivery Address';
  static const String status = 'Status';
  static const String orderid = 'Order ID';
  static const String totalAmount = 'Total Amount';
  static const String price = 'Price';
  static const String ingredients = 'Ingredients';
  static const String orderProgress = 'Delivery Progress';

  // Pizza Details
  static const String pizzaName = 'Pizza';
  static const String description = 'Description';
  static const String rating = '4.0';
  static const String reviews = 'Reviews';

  // Profile
  static const String myProfile = 'My Shift';
  static const String totalOrders = 'Orders Handled';
  static const String completed = 'Completed';
  static const String inProgress = 'In Progress';
  static const String userRating = 'Performance';
  static const String favorites = 'Quick Actions';
  static const String totalSpent = 'Total Value';
  static const String loyaltyPoints = 'Points';
  static const String weeklyOrders = 'Weekly';
  static const String friends = 'Team';
  static const String addFriends = '+ Team';
  static const String settings = 'Settings';

  // Date/Time
  static const String orderedToday = 'Ordered Today';
  static const String orderedYesterday = 'Ordered Yesterday';

  // Error Messages
  static const String errorLoadingOrders = 'Error loading orders';
  static const String errorPlacingOrder = 'Error creating order';
  static const String errorDeletingOrder = 'Error removing order';
  static const String pleaseEnterAddress = 'Please enter delivery address';
  static const String pleaseLogin = 'Please log in to continue';
  static const String successOrderPlaced = 'Order created successfully!';
  static const String errorOccurred = 'Error';
  static const String success = 'Success';

  // Form Validation
  static const String requiredField = 'This field is required';
  static const String nameRequired = 'Name is required';
  static const String emailRequired = 'Email is required';
  static const String passwordRequired = 'Password is required';
  static const String confirmPasswordRequired = 'Please confirm your password';
  static const String invalidEmail = 'Invalid email address';
  static const String passwordTooShort =
      'Password must be at least 6 characters';
  static const String passwordsMismatch = 'Passwords do not match';

  // Authentication Messages
  static const String loginSuccess = 'Login successful!';
  static const String signupSuccess = 'Account created successfully!';
  static const String emailAlreadyExists =
      'Email already exists. Please try another email or login';
  static const String loginFailed = 'Invalid email or password';
  static const String signupFailed = 'Signup failed. Please try again';

  // Days of Week
  static const List<String> daysOfWeek = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun'
  ];

  // Months
  static const List<String> months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];

  // Format order status
  static String formatOrderStatus(String status) {
    switch (status.toLowerCase()) {
      case 'placed':
        return placed;
      case 'preparing':
        return preparing;
      case 'outfordelivery':
        return outForDelivery;
      case 'delivered':
        return delivered;
      default:
        return status;
    }
  }

  // Filter options
  static const String filterAll = 'All';
  static const String filterDelivered = 'Delivered';
  static const String filterPreparing = 'Preparing';
  static const String filterPlaced = 'Placed';
}
