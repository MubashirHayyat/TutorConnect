class MockData {
  // Booking History
  static List<Map<String, String>> get bookings => [
        {
          'tutorName': 'Dr. Sarah Ahmed',
          'subject': 'IGCSE Mathematics',
          'date': 'March 15, 2024',
          'time': '2:00 PM - 3:30 PM',
          'status': 'Active',
        },
        {
          'tutorName': 'Prof. Michael Chen',
          'subject': 'Physics',
          'date': 'March 10, 2024',
          'time': '10:00 AM - 11:30 AM',
          'status': 'Completed',
        },
        {
          'tutorName': 'Ms. Emily Johnson',
          'subject': 'Chemistry',
          'date': 'March 8, 2024',
          'time': '4:00 PM - 5:30 PM',
          'status': 'Completed',
        },
        {
          'tutorName': 'Dr. Ahmed Hassan',
          'subject': 'Biology',
          'date': 'March 5, 2024',
          'time': '1:00 PM - 2:30 PM',
          'status': 'Completed',
        },
      ];

  // Saved Locations
  static List<Map<String, String>> get locations => [
        {
          'title': 'Home',
          'address': 'Building 45, Street 123',
          'buildingNumber': '45',
          'notes': 'Ring doorbell twice',
        },
        {
          'title': 'Office',
          'address': 'Tornado Tower, West Bay',
          'buildingNumber': 'Tornado Tower',
          'notes': 'Reception desk, 15th floor',
        },
        {
          'title': 'Grandma\'s House',
          'address': 'Building 12, Al Sadd',
          'buildingNumber': '12',
          'notes': 'Call when arriving',
        },
      ];

  // Subjects
  static List<String> get subjects => [
        'Mathematics',
        'Physics',
        'Chemistry',
        'Biology',
        'English',
        'Arabic',
      ];

  // Curriculums
  static List<String> get curriculums => [
        'IGCSE',
        'A-Levels',
        'IB',
        'Qatar National Curriculum',
        'American Curriculum',
      ];

  // Transactions
  static List<Map<String, dynamic>> get transactions => [
        {
          'type': 'Earning',
          'description': 'IGCSE Math - Sarah Smith',
          'amount': 75.00,
          'date': 'March 15, 2024',
          'isPositive': true,
        },
        {
          'type': 'Withdrawal',
          'description': 'Bank Transfer',
          'amount': 200.00,
          'date': 'March 10, 2024',
          'isPositive': false,
        },
        {
          'type': 'Earning',
          'description': 'Physics - Mike Johnson',
          'amount': 50.00,
          'date': 'March 8, 2024',
          'isPositive': true,
        },
        {
          'type': 'Earning',
          'description': 'Chemistry - Emily Brown',
          'amount': 60.00,
          'date': 'March 5, 2024',
          'isPositive': true,
        },
        {
          'type': 'Earning',
          'description': 'Biology - Ahmed Hassan',
          'amount': 45.00,
          'date': 'March 3, 2024',
          'isPositive': true,
        },
      ];

  static const double defaultWalletBalance = 450.00;

  // Teacher Messages/Conversations
  static List<Map<String, dynamic>> get teacherConversations => [
        {
          'id': '1',
          'studentName': 'Sarah Smith',
          'subject': 'IGCSE Math',
          'lastMessage': 'Thank you for the session!',
          'time': '2:30 PM',
          'isOnline': true,
          'unreadCount': 2,
        },
        {
          'id': '2',
          'studentName': 'Mike Johnson',
          'subject': 'Physics',
          'lastMessage': 'Can we schedule another session?',
          'time': 'Yesterday',
          'isOnline': false,
          'unreadCount': 0,
        },
        {
          'id': '3',
          'studentName': 'Emily Brown',
          'subject': 'Chemistry',
          'lastMessage': 'I have a question about the homework',
          'time': '10:15 AM',
          'isOnline': true,
          'unreadCount': 1,
        },
        {
          'id': '4',
          'studentName': 'Ahmed Hassan',
          'subject': 'Biology',
          'lastMessage': 'See you tomorrow!',
          'time': 'March 10',
          'isOnline': false,
          'unreadCount': 0,
        },
      ];

  // Student Profile Data
  static Map<String, dynamic> get studentProfile => {
        'name': 'John Doe',
        'email': 'john.doe@example.com',
        'phone': '+974 1234 5678',
        'dateOfBirth': 'January 15, 2005',
        'gender': 'Male',
        'location': 'Doha, Qatar',
        'bio': 'High school student passionate about learning mathematics and science.',
      };

  // Teacher Profile Data
  static Map<String, dynamic> get teacherProfile => {
        'name': 'Dr. Sarah Ahmed',
        'email': 'sarah.ahmed@example.com',
        'phone': '+974 9876 5432',
        'dateOfBirth': 'March 20, 1985',
        'gender': 'Female',
        'location': 'Doha, Qatar',
        'bio': 'Certified math and physics tutor with over 10 years of experience teaching IGCSE and A-Levels.',
        'subjects': ['Mathematics', 'Physics', 'Calculus'],
        'experience': 10,
        'rating': 4.9,
        'totalStudents': 124,
        'totalHours': 850,
      };
}

