import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const HotelReservationApp());
}

class HotelReservationApp extends StatelessWidget {
  const HotelReservationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StayEase Hotels',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF315C55),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  DateTime? checkInDate;
  DateTime? checkOutDate;

  String? selectedRoomType;
  int numberOfGuests = 1;

  final Map<String, int> roomPrices = {
    'Standard Room': 150,
    'Deluxe Room': 250,
    'Suite': 400,
  };

  int get numberOfNights {
    if (checkInDate == null || checkOutDate == null) {
      return 0;
    }

    return checkOutDate!.difference(checkInDate!).inDays;
  }

  int get totalPrice {
    if (selectedRoomType == null || numberOfNights <= 0) {
      return 0;
    }

    return roomPrices[selectedRoomType]! * numberOfNights;
  }

  String formatDate(DateTime? date) {
    if (date == null) {
      return 'Not selected';
    }

    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  Future<void> selectCheckInDate() async {
    final today = DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: checkInDate ?? today,
      firstDate: DateTime(today.year, today.month, today.day),
      lastDate: DateTime(today.year + 2),
    );

    if (pickedDate != null) {
      setState(() {
        checkInDate = pickedDate;

        if (checkOutDate != null &&
            !checkOutDate!.isAfter(pickedDate)) {
          checkOutDate = null;
        }
      });
    }
  }

  Future<void> selectCheckOutDate() async {
    final today = DateTime.now();

    final firstAllowedDate = checkInDate ??
        DateTime(today.year, today.month, today.day);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: checkOutDate ??
          firstAllowedDate.add(const Duration(days: 1)),
      firstDate: firstAllowedDate.add(const Duration(days: 1)),
      lastDate: DateTime(today.year + 2),
    );

    if (pickedDate != null) {
      setState(() {
        checkOutDate = pickedDate;
      });
    }
  }

  void showBookingConfirmation() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (checkInDate == null || checkOutDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select your check-in and check-out dates.'),
        ),
      );
      return;
    }

    if (selectedRoomType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a room type.'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 30,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text('Booking Successful!'),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Your reservation has been submitted successfully.',
                ),
                const SizedBox(height: 16),
                const Divider(),

                const Text(
                  'Customer Details',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                Text('Name: ${nameController.text}'),
                Text('Email: ${emailController.text}'),

                const SizedBox(height: 16),

                const Text(
                  'Reservation Details',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                Text('Check-in: ${formatDate(checkInDate)}'),
                Text('Check-out: ${formatDate(checkOutDate)}'),
                Text('Room: $selectedRoomType'),
                Text('Guests: $numberOfGuests'),
                Text('Nights: $numberOfNights'),

                const SizedBox(height: 16),
                const Divider(),

                Text(
                  'Total Price: RM$totalPrice',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF315C55),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget buildDateField({
    required String label,
    required DateTime? selectedDate,
    required VoidCallback onTap,
    required String? Function() validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: InputDecorator(
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.calendar_month),
              errorText: validator(),
            ),
            child: Text(
              selectedDate == null
                  ? 'Select $label date'
                  : formatDate(selectedDate),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildRoomCard({
    required String roomName,
    required String description,
    required int price,
    required IconData icon,
  }) {
    final isSelected = selectedRoomType == roomName;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected
              ? const Color(0xFF315C55)
              : Colors.grey.shade300,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: Material(
          color: isSelected
              ? const Color(0xFFE4EFEC)
              : Colors.white,
          child: ListTile(
            onTap: () {
              setState(() {
                selectedRoomType = roomName;
              });
            },
            leading: Icon(
              icon,
              size: 32,
              color: const Color(0xFF315C55),
            ),
            title: Text(
              roomName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              '$description\nRM$price per night',
            ),
            isThreeLine: true,
            trailing: Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: const Color(0xFF315C55),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F6),
      appBar: AppBar(
        title: const Text(
          'StayEase Hotels',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF315C55),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Book Your Stay',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF315C55),
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Complete the form below to reserve your room.',
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 24),

              const Text(
                'Full Name',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  hintText: 'Enter your full name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your full name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              const Text(
                'Email Address',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'Enter your email address',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your email address';
                  }

                  final emailPattern =
                      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

                  if (!emailPattern.hasMatch(value.trim())) {
                    return 'Please enter a valid email address';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              buildDateField(
                label: 'Check-in',
                selectedDate: checkInDate,
                onTap: selectCheckInDate,
                validator: () {
                  if (checkInDate == null) {
                    return 'Please select a check-in date';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              buildDateField(
                label: 'Check-out',
                selectedDate: checkOutDate,
                onTap: selectCheckOutDate,
                validator: () {
                  if (checkOutDate == null) {
                    return 'Please select a check-out date';
                  }

                  if (checkInDate != null &&
                      !checkOutDate!.isAfter(checkInDate!)) {
                    return 'Check-out must be after check-in';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              const Text(
                'Room Type',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                initialValue: selectedRoomType,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.hotel),
                  hintText: 'Select room type',
                ),
                items: roomPrices.keys.map((room) {
                  return DropdownMenuItem<String>(
                    value: room,
                    child: Text(room),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedRoomType = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select a room type';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              const Text(
                'Number of Guests',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              DropdownButtonFormField<int>(
                initialValue: numberOfGuests,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.people),
                ),
                items: [1, 2, 3, 4].map((number) {
                  return DropdownMenuItem<int>(
                    value: number,
                    child: Text(
                      '$number Guest${number > 1 ? 's' : ''}',
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      numberOfGuests = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 24),

              const Text(
                'Available Rooms',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF315C55),
                ),
              ),

              const SizedBox(height: 12),

              buildRoomCard(
                roomName: 'Standard Room',
                description: 'Comfortable and affordable stay.',
                price: 150,
                icon: Icons.bed,
              ),

              buildRoomCard(
                roomName: 'Deluxe Room',
                description: 'Spacious room with extra comfort.',
                price: 250,
                icon: Icons.king_bed,
              ),

              buildRoomCard(
                roomName: 'Suite',
                description: 'Premium room with luxury facilities.',
                price: 400,
                icon: Icons.apartment,
              ),

              const SizedBox(height: 20),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Card(
                  key: ValueKey(
                    '$selectedRoomType-$numberOfNights-$totalPrice',
                  ),
                  elevation: 2,
                  color: const Color(0xFFE4EFEC),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Booking Price Summary',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF315C55),
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'Room: ${selectedRoomType ?? 'Not selected'}',
                        ),

                        Text('Number of nights: $numberOfNights'),

                        Text(
                          'Price per night: RM${selectedRoomType == null ? 0 : roomPrices[selectedRoomType]}',
                        ),

                        const Divider(height: 24),

                        Text(
                          'Total Price: RM$totalPrice',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF315C55),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: showBookingConfirmation,
                  icon: const Icon(Icons.book_online),
                  label: const Text(
                    'Book Now',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF315C55),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
