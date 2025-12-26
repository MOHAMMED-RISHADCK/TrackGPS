import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:trackgps/attend.dart';
import 'package:trackgps/gpstr.dart';
import 'package:trackgps/login.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String employeeName = "John Smith";
  final String employeeId = "EMP-00124";
  final String department = "Field Operations";

  final String todayDate = DateFormat('EEEE, MMMM d').format(DateTime.now());
  final String currentTime = DateFormat('hh:mm a').format(DateTime.now());

  bool isOnDuty = true;
  int totalHours = 8;
  int completedHours = 5;
  double attendanceProgress = 0.62;

  final double radius = 18;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),

      // ================= APP BAR =================
      appBar: AppBar(toolbarHeight: 90,
        elevation: 14,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue.shade900,
                Colors.blue.shade700,
                Colors.blue.shade500,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(24),
            ),
          ),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.location_on, color: Colors.white),
            ),
            const SizedBox(width: 16),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "TrackGPS",
                  style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 25),
                ),
                Text(
                  "Employee Dashboard",
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              if (value == 'logout') _showLogoutDialog();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'profile', child: Text("Profile")),
              PopupMenuItem(value: 'settings', child: Text("Settings")),
              PopupMenuDivider(),
              PopupMenuItem(
                value: 'logout',
                child: Text("Logout", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ],
      ),

      // ================= BODY =================
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _welcomeCard(),
                const SizedBox(height: 24),
                _dateAndStatus(),
                const SizedBox(height: 24),
                _attendanceCard(),
                const SizedBox(height: 28),
                const Text(
                  "Quick Actions",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 16),
                _quickActionsGrid(),
                const SizedBox(height: 30),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ================= WIDGETS =================

  Widget _welcomeCard() {
    return _cardWrapper(
      child: Row(
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: const Color.fromARGB(228, 22, 132, 228),
            child: const Icon(Icons.person, size: 36, color: Colors.white),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Good ${_getGreeting()},",
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  employeeName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "$employeeId • $department",
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dateAndStatus() {
    return Row(
      children: [
        Expanded(
          child: _infoCard(
            icon: Icons.calendar_today,
            title: todayDate,
            subtitle: currentTime,
          ),
        ),
        const SizedBox(width: 16),
        _statusBadge(),
      ],
    );
  }

  Widget _attendanceCard() {
    return _cardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Today's Progress",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 67, 66, 67),
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: attendanceProgress,
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Completed: ${completedHours}h",
                  style: TextStyle(color: Colors.green.shade700)),
              Text("Remaining: ${totalHours - completedHours}h",
                  style: TextStyle(color: Colors.orange.shade700)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickActionsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.15,
      children: [
        _featureCard(
          icon: Icons.gps_fixed,
          title: "GPS Tracking",
          subtitle: "Live location tracking",
          color: Colors.green,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const GPSTrackingPage()),
          ),
        ),
        _featureCard(
          icon: Icons.access_time_filled,
          title: "Attendance",
          subtitle: "Check-in / Check-out",
          color: Colors.blue,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AttendancePage()),
          ),
        ),
      ],
    );
  }

  Widget _featureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius),
      child: _cardWrapper(
        shadowColor: color.withOpacity(0.15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color),
            ),
            const Spacer(),
            Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.blueGrey)),
            const SizedBox(height: 4),
            Text(subtitle,
                style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return _cardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.blue),
          const SizedBox(height: 8),
          Text(title),
          const SizedBox(height: 6),
          Text(subtitle,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.blueGrey)),
        ],
      ),
    );
  }

  Widget _statusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      decoration: BoxDecoration(
        color: isOnDuty ? Colors.green.shade50 : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: isOnDuty ? Colors.green.shade200 : Colors.orange.shade200,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isOnDuty ? Colors.green : Colors.orange,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            isOnDuty ? "ON DUTY" : "OFF DUTY",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color:
                  isOnDuty ? Colors.green.shade700 : Colors.orange.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardWrapper({
    required Widget child,
    Color shadowColor = const Color(0x1A000000),
  }) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return "Morning";
    if (hour < 17) return "Afternoon";
    return "Evening";
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
        title: const Text("Logout"),
        content: const Text("Do you want to logout from the application?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (_) => false,
              );
            },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}
