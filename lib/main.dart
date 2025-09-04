// Import necessary packages
import 'dart:async';
import 'package:flutter/material.dart';

// The main function, entry point of the application
void main() {
  runApp(const AnimalPersonalityApp());
}

// The root widget of the application
class AnimalPersonalityApp extends StatelessWidget {
  const AnimalPersonalityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // App title
      title: ' شخصيتك ',
      // Theming
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Cairo', // A good font for Arabic
        scaffoldBackgroundColor: Colors.grey[50],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            textStyle: const TextStyle(fontSize: 18, fontFamily: 'Cairo'),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      // Set text direction to Right-to-Left for Arabic
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: WelcomeScreen(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

// 1. Welcome Screen
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive UI
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'مرحباً بك في اختبار شخصية الحيوان',
                // Responsive font size
                style: TextStyle(
                  fontSize: screenWidth * 0.07,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
                textAlign: TextAlign.center,
              ),
              // Responsive spacing
              SizedBox(height: screenHeight * 0.03),
              Text(
                'اكتشف الحيوان الذي يمثلك في جوانب مختلفة من شخصيتك.',
                // Responsive font size
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
              // Responsive spacing
              SizedBox(height: screenHeight * 0.06),
              ElevatedButton(
                child: const Text('ابدأ الاختبار'),
                onPressed: () {
                  // Navigate to User Info Screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => const Directionality(
                            textDirection: TextDirection.rtl,
                            child: UserInfoScreen(),
                          ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 2. User Info Screen
class UserInfoScreen extends StatefulWidget {
  const UserInfoScreen({super.key});

  @override
  State<UserInfoScreen> createState() => _UserInfoScreenState();
}

class _UserInfoScreenState extends State<UserInfoScreen> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // If the form is valid, navigate to the countdown screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (context) => Directionality(
                textDirection: TextDirection.rtl,
                child: CountdownScreen(
                  name: _nameController.text,
                  age: int.parse(_ageController.text),
                ),
              ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text('المعلومات الشخصية')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'من فضلك، أدخل اسمك وعمرك',
                  style: TextStyle(
                    fontSize: screenWidth * 0.055,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: screenHeight * 0.04),
                // Name Input Field
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'الاسم',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال اسمك';
                    }
                    return null;
                  },
                ),
                SizedBox(height: screenHeight * 0.025),
                // Age Input Field
                TextFormField(
                  controller: _ageController,
                  decoration: InputDecoration(
                    labelText: 'العمر',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.cake),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال عمرك';
                    }
                    if (int.tryParse(value) == null || int.parse(value) <= 0) {
                      return 'الرجاء إدخال عمر صحيح';
                    }
                    return null;
                  },
                ),
                SizedBox(height: screenHeight * 0.05),
                ElevatedButton(onPressed: _submit, child: const Text('التالي')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 3. Countdown Screen
class CountdownScreen extends StatefulWidget {
  final String name;
  final int age;

  const CountdownScreen({required this.name, required this.age, super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  int _countdown = 10;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 1) {
        setState(() {
          _countdown--;
        });
      } else {
        _timer?.cancel();
        // Navigate to the first question
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder:
                (context) => Directionality(
                  textDirection: TextDirection.rtl,
                  child: QuestionScreen(
                    questionNumber: 1,
                    name: widget.name,
                    age: widget.age,
                    answers: const [],
                  ),
                ),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'استعد!',
              style: TextStyle(
                fontSize: screenWidth * 0.08,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            Text(
              'السؤال الأول سيبدأ خلال...',
              style: TextStyle(
                fontSize: screenWidth * 0.05,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: screenHeight * 0.04),
            Text(
              '$_countdown',
              style: TextStyle(
                fontSize: screenWidth * 0.2,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 4. Question Screen
class QuestionScreen extends StatefulWidget {
  final int questionNumber;
  final String name;
  final int age;
  final List<String> answers;

  const QuestionScreen({
    required this.questionNumber,
    required this.name,
    required this.age,
    required this.answers,
    super.key,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  final _animalController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _animalController.dispose();
    super.dispose();
  }

  void _submitAnswer() {
    if (_formKey.currentState!.validate()) {
      List<String> newAnswers = List.from(widget.answers);
      newAnswers.add(_animalController.text);

      if (widget.questionNumber < 3) {
        // Go to the next question
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder:
                (context) => Directionality(
                  textDirection: TextDirection.rtl,
                  child: QuestionScreen(
                    questionNumber: widget.questionNumber + 1,
                    name: widget.name,
                    age: widget.age,
                    answers: newAnswers,
                  ),
                ),
          ),
        );
      } else {
        // Go to the results screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder:
                (context) => Directionality(
                  textDirection: TextDirection.rtl,
                  child: ResultsScreen(
                    name: widget.name,
                    age: widget.age,
                    answers: newAnswers,
                  ),
                ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text('السؤال ${widget.questionNumber} من 3'),
        // Prevent going back
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'السؤال ${widget.questionNumber}',
                  style: TextStyle(
                    fontSize: screenWidth * 0.06,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),
                Text(
                  'فكر في حيوان واكتب اسمه في الأسفل.',
                  style: TextStyle(
                    fontSize: screenWidth * 0.05,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: screenHeight * 0.05),
                TextFormField(
                  controller: _animalController,
                  decoration: InputDecoration(
                    labelText: 'اسم الحيوان',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال اسم حيوان';
                    }
                    return null;
                  },
                ),
                SizedBox(height: screenHeight * 0.05),
                ElevatedButton(
                  onPressed: _submitAnswer,
                  child: Text(
                    widget.questionNumber < 3 ? 'السؤال التالي' : 'عرض النتائج',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 5. Results Screen
class ResultsScreen extends StatelessWidget {
  final String name;
  final int age;
  final List<String> answers;

  const ResultsScreen({
    required this.name,
    required this.age,
    required this.answers,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('نتائجك'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'شكراً لك، $name!',
              style: TextStyle(
                fontSize: screenWidth * 0.065,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            Text(
              'هذه هي شخصيتك بناءً على إجاباتك:',
              style: TextStyle(
                fontSize: screenWidth * 0.045,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            SizedBox(height: screenHeight * 0.04),

            // Result Card 1
            _buildResultCard(
              context,
              icon: Icons.psychology_alt,
              title: 'الحيوان الذي يشبهك هو:',
              animal: answers[0],
              description:
                  'هذا الحيوان يمثل الطريقة التي ترى بها نفسك من الداخل، وطموحاتك الخفية.',
            ),
            SizedBox(height: screenHeight * 0.025),

            // Result Card 2
            _buildResultCard(
              context,
              icon: Icons.visibility,
              title: 'الحيوان الذي يعبر عن شكلك هو:',
              animal: answers[1],
              description:
                  'هذا الحيوان يمثل كيف يراك الآخرون، والانطباع الذي تتركه لديهم.',
            ),
            SizedBox(height: screenHeight * 0.025),

            // Result Card 3
            _buildResultCard(
              context,
              icon: Icons.star,
              title: 'الحيوان الذي يمثل حقيقتك هو:',
              animal: answers[2],
              description:
                  'هذا الحيوان هو أنت حقًا، يجمع بين صفاتك الداخلية والخارجية.',
            ),

            SizedBox(height: screenHeight * 0.05),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Navigate back to the very first screen
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder:
                          (context) => const Directionality(
                            textDirection: TextDirection.rtl,
                            child: WelcomeScreen(),
                          ),
                    ),
                    (Route<dynamic> route) => false,
                  );
                },
                child: const Text('ابدأ من جديد'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget to build result cards for a consistent look
  Widget _buildResultCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String animal,
    required String description,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: Colors.teal, size: 28),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: screenWidth * 0.045,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                animal,
                style: TextStyle(
                  fontSize: screenWidth * 0.07,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: TextStyle(
                fontSize: screenWidth * 0.04,
                color: Colors.grey[600],
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
