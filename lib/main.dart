import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const HealthTrackerApp());
}

class HealthTrackerApp extends StatelessWidget {
  const HealthTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Health Tracker',
      theme: ThemeData(
        primaryColor: const Color(0xFF0077B6),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xFF00B4D8),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFB),
        fontFamily: 'Roboto',
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 18, color: Colors.black87),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.black54),
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

// --- Responsive Helper Class ---
class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1200;

  static bool isSmallPhone(BuildContext context) =>
      MediaQuery.of(context).size.width < 360;

  static int getGridColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 900) return 4;
    if (width >= 600) return 3;
    return 2;
  }

  static double getResponsiveFontSize(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    final scaleFactor = math.min(width / 375, 1.2); // 375 is base width
    return baseSize * scaleFactor;
  }

  static EdgeInsets getResponsivePadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 600) return const EdgeInsets.all(24);
    if (width >= 360) return const EdgeInsets.all(16);
    return const EdgeInsets.all(12);
  }

  static double getResponsiveSpacing(BuildContext context, double baseSpacing) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) return baseSpacing * 0.8;
    if (width >= 600) return baseSpacing * 1.2;
    return baseSpacing;
  }
}

// --- Data Model ---
class HealthData {
  int steps;
  double calories;
  double water;
  double sleep;

  HealthData({
    required this.steps,
    required this.calories,
    required this.water,
    required this.sleep,
  });
}

// --- Dashboard Screen with State Management ---
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  HealthData healthData = HealthData(
    steps: 8450,
    calories: 1230,
    water: 1.5,
    sleep: 7.2,
  );

  void _updateHealthData(HealthData newData) {
    setState(() {
      healthData = newData;
    });
  }

  void _navigateToAddActivity() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddActivityScreen(currentData: healthData),
      ),
    );

    if (result != null && result is HealthData) {
      _updateHealthData(result);
      _showSuccessSnackbar('Activity added successfully! 🎉');
    }
  }

  void _navigateToViewReport() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ViewReportScreen(healthData: healthData),
      ),
    );
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        margin: ResponsiveHelper.getResponsivePadding(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = ResponsiveHelper.isSmallPhone(context);
    final responsivePadding = ResponsiveHelper.getResponsivePadding(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'Health Tracker',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 22),
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0077B6), Color(0xFF00B4D8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            iconSize: isSmallScreen ? 20 : 24,
            onPressed: () {
              setState(() {
                healthData = HealthData(
                  steps: 8450,
                  calories: 1230,
                  water: 1.5,
                  sleep: 7.2,
                );
              });
              _showSuccessSnackbar('Data refreshed! 🔄');
            },
            tooltip: 'Refresh Data',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Gradient Header Section ---
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0077B6), Color(0xFF00B4D8)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    responsivePadding.left,
                    ResponsiveHelper.getResponsiveSpacing(context, 20),
                    responsivePadding.right,
                    ResponsiveHelper.getResponsiveSpacing(context, 30),
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: isSmallScreen ? 2 : 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: isSmallScreen ? 30 : 38,
                          backgroundColor: Colors.white24,
                          child: Icon(
                            Icons.person,
                            size: isSmallScreen ? 30 : 40,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                      SizedBox(width: isSmallScreen ? 12 : 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hello, Divya 👋",
                              style: TextStyle(
                                fontSize: ResponsiveHelper.getResponsiveFontSize(
                                    context, 24),
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(
                                height: ResponsiveHelper.getResponsiveSpacing(
                                    context, 4)),
                            Text(
                              "Your daily health summary",
                              style: TextStyle(
                                fontSize: ResponsiveHelper.getResponsiveFontSize(
                                    context, 15),
                                color: Colors.white70,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: responsivePadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Section: Health Stats Cards ---
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = ResponsiveHelper.getGridColumns(context);
                        final spacing = ResponsiveHelper.getResponsiveSpacing(
                            context, 16);
                        final aspectRatio = isSmallScreen ? 1.0 : 1.1;

                        return GridView.count(
                          crossAxisCount: columns,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: spacing,
                          mainAxisSpacing: spacing,
                          childAspectRatio: aspectRatio,
                          children: [
                            HealthCard(
                              title: "Steps",
                              value: "${healthData.steps.toStringAsFixed(0)}",
                              icon: Icons.directions_walk,
                              gradientColors: const [
                                Color(0xFF48CAE4),
                                Color(0xFF90E0EF)
                              ],
                            ),
                            HealthCard(
                              title: "Calories",
                              value:
                                  "${healthData.calories.toStringAsFixed(0)} ${isSmallScreen ? '' : 'kcal'}",
                              icon: Icons.local_fire_department,
                              gradientColors: const [
                                Color(0xFFFF6B6B),
                                Color(0xFFFFAA85)
                              ],
                            ),
                            HealthCard(
                              title: "Water",
                              value:
                                  "${healthData.water.toStringAsFixed(1)} L",
                              icon: Icons.water_drop,
                              gradientColors: const [
                                Color(0xFF4ECDC4),
                                Color(0xFF44A08D)
                              ],
                            ),
                            HealthCard(
                              title: "Sleep",
                              value:
                                  "${healthData.sleep.toStringAsFixed(1)} ${isSmallScreen ? 'h' : 'hrs'}",
                              icon: Icons.bed,
                              gradientColors: const [
                                Color(0xFF667EEA),
                                Color(0xFF764BA2)
                              ],
                            ),
                          ],
                        );
                      },
                    ),

                    SizedBox(
                        height: ResponsiveHelper.getResponsiveSpacing(
                            context, 30)),

                    // --- Section: Progress Graph ---
                    Text(
                      "Progress Overview",
                      style: TextStyle(
                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context, 22),
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2C3E50),
                      ),
                    ),
                    SizedBox(
                        height: ResponsiveHelper.getResponsiveSpacing(
                            context, 14)),
                    Container(
                      height: isSmallScreen ? 150 : 190,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFE0F7FA), Color(0xFFB2EBF2)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(
                            ResponsiveHelper.getResponsiveSpacing(context, 20)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.show_chart,
                              size: isSmallScreen ? 40 : 50,
                              color: const Color(0xFF0077B6),
                            ),
                            SizedBox(
                                height: ResponsiveHelper.getResponsiveSpacing(
                                    context, 10)),
                            Text(
                              "📊 Weekly Progress",
                              style: TextStyle(
                                color: const Color(0xFF2C3E50),
                                fontSize: ResponsiveHelper.getResponsiveFontSize(
                                    context, 17),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(
                                height: ResponsiveHelper.getResponsiveSpacing(
                                    context, 8)),
                            Text(
                              "Total: ${healthData.steps} steps this week",
                              style: TextStyle(
                                color: const Color(0xFF2C3E50),
                                fontSize: ResponsiveHelper.getResponsiveFontSize(
                                    context, 14),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(
                        height: ResponsiveHelper.getResponsiveSpacing(
                            context, 28)),

                    // --- Section: Daily Tips ---
                    Text(
                      "Daily Wellness Tip",
                      style: TextStyle(
                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context, 22),
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2C3E50),
                      ),
                    ),
                    SizedBox(
                        height: ResponsiveHelper.getResponsiveSpacing(
                            context, 14)),
                    Container(
                      padding: EdgeInsets.all(
                          ResponsiveHelper.getResponsiveSpacing(context, 20)),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.lightbulb,
                            color: const Color(0xFFF57C00),
                            size: isSmallScreen ? 24 : 28,
                          ),
                          SizedBox(width: isSmallScreen ? 8 : 12),
                          Expanded(
                            child: Text(
                              "Stay hydrated! Drink a glass of water every 2 hours.",
                              style: TextStyle(
                                fontSize: ResponsiveHelper.getResponsiveFontSize(
                                    context, 16),
                                color: const Color(0xFF2C3E50),
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(
                        height: ResponsiveHelper.getResponsiveSpacing(
                            context, 32)),

                    // --- Section: Action Buttons ---
                    LayoutBuilder(
                      builder: (context, constraints) {
                        // Stack buttons vertically on very small screens
                        if (constraints.maxWidth < 340) {
                          return Column(
                            children: [
                              _buildActionButton(
                                context: context,
                                label: "Add Activity",
                                icon: Icons.add_circle_outline,
                                color: const Color(0xFF00B4D8),
                                onPressed: _navigateToAddActivity,
                                isFullWidth: true,
                              ),
                              SizedBox(
                                  height: ResponsiveHelper.getResponsiveSpacing(
                                      context, 12)),
                              _buildActionButton(
                                context: context,
                                label: "View Report",
                                icon: Icons.assessment_outlined,
                                color: const Color(0xFF0077B6),
                                onPressed: _navigateToViewReport,
                                isFullWidth: true,
                              ),
                            ],
                          );
                        }

                        // Side by side on normal screens
                        return Row(
                          children: [
                            Expanded(
                              child: _buildActionButton(
                                context: context,
                                label: "Add Activity",
                                icon: Icons.add_circle_outline,
                                color: const Color(0xFF00B4D8),
                                onPressed: _navigateToAddActivity,
                              ),
                            ),
                            SizedBox(
                                width: ResponsiveHelper.getResponsiveSpacing(
                                    context, 14)),
                            Expanded(
                              child: _buildActionButton(
                                context: context,
                                label: "View Report",
                                icon: Icons.assessment_outlined,
                                color: const Color(0xFF0077B6),
                                onPressed: _navigateToViewReport,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    SizedBox(
                        height: ResponsiveHelper.getResponsiveSpacing(
                            context, 20)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
    bool isFullWidth = false,
  }) {
    final isSmallScreen = ResponsiveHelper.isSmallPhone(context);

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 4,
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(
            vertical: isSmallScreen ? 14 : 16,
            horizontal: isSmallScreen ? 12 : 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          shadowColor: color.withOpacity(0.4),
          minimumSize: const Size(0, 48), // Minimum touch target
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: isSmallScreen ? 20 : 22),
            SizedBox(width: isSmallScreen ? 6 : 8),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Add Activity Screen ---
class AddActivityScreen extends StatefulWidget {
  final HealthData currentData;

  const AddActivityScreen({super.key, required this.currentData});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _stepsController;
  late TextEditingController _caloriesController;
  late TextEditingController _waterController;
  late TextEditingController _sleepController;

  @override
  void initState() {
    super.initState();
    _stepsController =
        TextEditingController(text: widget.currentData.steps.toString());
    _caloriesController =
        TextEditingController(text: widget.currentData.calories.toString());
    _waterController =
        TextEditingController(text: widget.currentData.water.toString());
    _sleepController =
        TextEditingController(text: widget.currentData.sleep.toString());
  }

  @override
  void dispose() {
    _stepsController.dispose();
    _caloriesController.dispose();
    _waterController.dispose();
    _sleepController.dispose();
    super.dispose();
  }

  void _saveActivity() {
    if (_formKey.currentState!.validate()) {
      final newData = HealthData(
        steps: int.parse(_stepsController.text),
        calories: double.parse(_caloriesController.text),
        water: double.parse(_waterController.text),
        sleep: double.parse(_sleepController.text),
      );
      Navigator.pop(context, newData);
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsivePadding = ResponsiveHelper.getResponsivePadding(context);
    final isSmallScreen = ResponsiveHelper.isSmallPhone(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'Add Activity',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 22),
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0077B6), Color(0xFF00B4D8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: responsivePadding,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Update Your Health Data",
                  style: TextStyle(
                    fontSize:
                        ResponsiveHelper.getResponsiveFontSize(context, 24),
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2C3E50),
                  ),
                ),
                SizedBox(
                    height:
                        ResponsiveHelper.getResponsiveSpacing(context, 8)),
                Text(
                  "Enter your daily health metrics below",
                  style: TextStyle(
                    fontSize:
                        ResponsiveHelper.getResponsiveFontSize(context, 16),
                    color: Colors.black54,
                  ),
                ),
                SizedBox(
                    height:
                        ResponsiveHelper.getResponsiveSpacing(context, 30)),

                _buildInputField(
                  controller: _stepsController,
                  label: "Steps",
                  icon: Icons.directions_walk,
                  color: const Color(0xFF48CAE4),
                  suffix: "steps",
                  context: context,
                ),
                SizedBox(
                    height:
                        ResponsiveHelper.getResponsiveSpacing(context, 20)),

                _buildInputField(
                  controller: _caloriesController,
                  label: "Calories Burned",
                  icon: Icons.local_fire_department,
                  color: const Color(0xFFFF6B6B),
                  suffix: "kcal",
                  isDecimal: true,
                  context: context,
                ),
                SizedBox(
                    height:
                        ResponsiveHelper.getResponsiveSpacing(context, 20)),

                _buildInputField(
                  controller: _waterController,
                  label: "Water Intake",
                  icon: Icons.water_drop,
                  color: const Color(0xFF4ECDC4),
                  suffix: "L",
                  isDecimal: true,
                  context: context,
                ),
                SizedBox(
                    height:
                        ResponsiveHelper.getResponsiveSpacing(context, 20)),

                _buildInputField(
                  controller: _sleepController,
                  label: "Sleep Duration",
                  icon: Icons.bed,
                  color: const Color(0xFF667EEA),
                  suffix: "hrs",
                  isDecimal: true,
                  context: context,
                ),
                SizedBox(
                    height:
                        ResponsiveHelper.getResponsiveSpacing(context, 40)),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 4,
                      backgroundColor: const Color(0xFF00B4D8),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        vertical: isSmallScreen ? 16 : 18,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      minimumSize: const Size(0, 48),
                    ),
                    onPressed: _saveActivity,
                    child: Text(
                      "Save Activity",
                      style: TextStyle(
                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context, 18),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color color,
    required String suffix,
    required BuildContext context,
    bool isDecimal = false,
  }) {
    final isSmallScreen = ResponsiveHelper.isSmallPhone(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.numberWithOptions(decimal: isDecimal),
        style: TextStyle(
          fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
          ),
          prefixIcon: Icon(icon, color: color, size: isSmallScreen ? 20 : 24),
          suffixText: suffix,
          suffixStyle: TextStyle(
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.all(
              ResponsiveHelper.getResponsiveSpacing(context, 20)),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a value';
          }
          if (isDecimal) {
            if (double.tryParse(value) == null) {
              return 'Please enter a valid number';
            }
          } else {
            if (int.tryParse(value) == null) {
              return 'Please enter a valid whole number';
            }
          }
          return null;
        },
      ),
    );
  }
}

// --- View Report Screen ---
class ViewReportScreen extends StatelessWidget {
  final HealthData healthData;

  const ViewReportScreen({super.key, required this.healthData});

  @override
  Widget build(BuildContext context) {
    final responsivePadding = ResponsiveHelper.getResponsivePadding(context);
    final isSmallScreen = ResponsiveHelper.isSmallPhone(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'Health Report',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 22),
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0077B6), Color(0xFF00B4D8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            iconSize: isSmallScreen ? 20 : 24,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Share feature coming soon! 📤'),
                  behavior: SnackBarBehavior.floating,
                  margin: responsivePadding,
                ),
              );
            },
            tooltip: 'Share Report',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: responsivePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Your Health Summary",
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 26),
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2C3E50),
                ),
              ),
              SizedBox(
                  height: ResponsiveHelper.getResponsiveSpacing(context, 8)),
              Text(
                "Generated on ${DateTime.now().toString().split(' ')[0]}",
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
                  color: Colors.black54,
                ),
              ),
              SizedBox(
                  height: ResponsiveHelper.getResponsiveSpacing(context, 30)),

              _buildDetailCard(
                context: context,
                title: "Steps Taken",
                value: "${healthData.steps}",
                goal: "10,000",
                icon: Icons.directions_walk,
                color: const Color(0xFF48CAE4),
                progress: healthData.steps / 10000,
              ),
              SizedBox(
                  height: ResponsiveHelper.getResponsiveSpacing(context, 16)),

              _buildDetailCard(
                context: context,
                title: "Calories Burned",
                value: "${healthData.calories.toStringAsFixed(0)} kcal",
                goal: "2,000 kcal",
                icon: Icons.local_fire_department,
                color: const Color(0xFFFF6B6B),
                progress: healthData.calories / 2000,
              ),
              SizedBox(
                  height: ResponsiveHelper.getResponsiveSpacing(context, 16)),

              _buildDetailCard(
                context: context,
                title: "Water Intake",
                value: "${healthData.water.toStringAsFixed(1)} L",
                goal: "2.5 L",
                icon: Icons.water_drop,
                color: const Color(0xFF4ECDC4),
                progress: healthData.water / 2.5,
              ),
              SizedBox(
                  height: ResponsiveHelper.getResponsiveSpacing(context, 16)),

              _buildDetailCard(
                context: context,
                title: "Sleep Duration",
                value: "${healthData.sleep.toStringAsFixed(1)} hrs",
                goal: "8 hrs",
                icon: Icons.bed,
                color: const Color(0xFF667EEA),
                progress: healthData.sleep / 8,
              ),
              SizedBox(
                  height: ResponsiveHelper.getResponsiveSpacing(context, 30)),

              Container(
                padding: EdgeInsets.all(
                    ResponsiveHelper.getResponsiveSpacing(context, 24)),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0077B6), Color(0xFF00B4D8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0077B6).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "Overall Health Score",
                      style: TextStyle(
                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context, 20),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(
                        height: ResponsiveHelper.getResponsiveSpacing(
                            context, 16)),
                    Text(
                      "${_calculateHealthScore()}%",
                      style: TextStyle(
                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context, 48),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(
                        height:
                            ResponsiveHelper.getResponsiveSpacing(context, 8)),
                    Text(
                      _getHealthScoreLabel(),
                      style: TextStyle(
                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context, 16),
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                  height: ResponsiveHelper.getResponsiveSpacing(context, 30)),

              Text(
                "Recommendations",
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 22),
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2C3E50),
                ),
              ),
              SizedBox(
                  height: ResponsiveHelper.getResponsiveSpacing(context, 12)),
              ..._getRecommendations(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCard({
    required BuildContext context,
    required String title,
    required String value,
    required String goal,
    required IconData icon,
    required Color color,
    required double progress,
  }) {
    final percentage = (progress * 100).clamp(0, 100).toInt();
    final isSmallScreen = ResponsiveHelper.isSmallPhone(context);

    return Container(
      padding: EdgeInsets.all(
          ResponsiveHelper.getResponsiveSpacing(context, 20)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(isSmallScreen ? 10 : 12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: isSmallScreen ? 24 : 28,
                ),
              ),
              SizedBox(width: isSmallScreen ? 12 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context, 16),
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2C3E50),
                      ),
                    ),
                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context, 4)),
                    Text(
                      "$value / $goal",
                      style: TextStyle(
                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context, 14),
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "$percentage%",
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 20),
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context, 12)),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              backgroundColor: color.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: isSmallScreen ? 6 : 8,
            ),
          ),
        ],
      ),
    );
  }

  int _calculateHealthScore() {
    final stepsScore = (healthData.steps / 10000 * 25).clamp(0, 25);
    final caloriesScore = (healthData.calories / 2000 * 25).clamp(0, 25);
    final waterScore = (healthData.water / 2.5 * 25).clamp(0, 25);
    final sleepScore = (healthData.sleep / 8 * 25).clamp(0, 25);

    return (stepsScore + caloriesScore + waterScore + sleepScore).toInt();
  }

  String _getHealthScoreLabel() {
    final score = _calculateHealthScore();
    if (score >= 80) return "Excellent! 🌟";
    if (score >= 60) return "Good! 👍";
    if (score >= 40) return "Fair 😊";
    return "Needs Improvement 💪";
  }

  List<Widget> _getRecommendations(BuildContext context) {
    List<Widget> recommendations = [];

    if (healthData.steps < 10000) {
      recommendations.add(_buildRecommendationCard(
        context,
        "📍 Try to reach 10,000 steps daily for better cardiovascular health",
        Colors.blue,
      ));
    }

    if (healthData.water < 2.5) {
      recommendations.add(_buildRecommendationCard(
        context,
        "💧 Increase water intake to 2.5L for optimal hydration",
        Colors.cyan,
      ));
    }

    if (healthData.sleep < 7) {
      recommendations.add(_buildRecommendationCard(
        context,
        "😴 Aim for 7-8 hours of sleep for better recovery",
        Colors.purple,
      ));
    }

    if (healthData.calories < 1500) {
      recommendations.add(_buildRecommendationCard(
        context,
        "🔥 Consider increasing physical activity to burn more calories",
        Colors.orange,
      ));
    }

    if (recommendations.isEmpty) {
      recommendations.add(_buildRecommendationCard(
        context,
        "🎉 Great job! You're meeting all your health goals!",
        Colors.green,
      ));
    }

    return recommendations;
  }

  Widget _buildRecommendationCard(
      BuildContext context, String text, Color color) {
    return Container(
      margin: EdgeInsets.only(
          bottom: ResponsiveHelper.getResponsiveSpacing(context, 12)),
      padding: EdgeInsets.all(
          ResponsiveHelper.getResponsiveSpacing(context, 16)),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: ResponsiveHelper.getResponsiveFontSize(context, 15),
          color: color.withOpacity(0.9),
          height: 1.4,
        ),
      ),
    );
  }
}

// --- Widget: Enhanced HealthCard ---
class HealthCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final List<Color> gradientColors;

  const HealthCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = ResponsiveHelper.isSmallPhone(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(isSmallScreen ? 16 : 20),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withOpacity(0.3),
            blurRadius: isSmallScreen ? 8 : 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(
            ResponsiveHelper.getResponsiveSpacing(context, 16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(isSmallScreen ? 8 : 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: isSmallScreen ? 28 : 36,
                color: Colors.white,
              ),
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context, 12)),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
                color: Colors.white,
                letterSpacing: 0.5,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context, 6)),
            Text(
              value,
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 18),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}