import 'package:flutter/material.dart';
import 'package:trackgps/attend.dart';

class GPSTrackingPage extends StatefulWidget {
  const GPSTrackingPage({super.key});

  @override
  State<GPSTrackingPage> createState() => _GPSTrackingPageState();
}

class _GPSTrackingPageState extends State<GPSTrackingPage> {
  bool _isTracking = false;
  double _latitude = 11.2587;
  double _longitude = 75.7804;
  int _accuracy = 12;
  int _speed = 0;
  String _address = "Kozhikode, Kerala, India";
  String _lastUpdate = "Just now";
  String _batteryLevel = "87%";
  
  final Color _primaryColor = const Color(0xFF2D5BFF);
  final Color _secondaryColor = const Color(0xFF6C8AFF);
  final double _cardRadius = 20.0;
  final double _buttonRadius = 12.0;

  void _toggleTracking() {
    setState(() {
      _isTracking = !_isTracking;
      if (_isTracking) {
        _startSimulatedTracking();
      }
    });
  }

  void _startSimulatedTracking() {
    // Simulate GPS updates
    Future.delayed(const Duration(seconds: 3), () {
      if (_isTracking && mounted) {
        setState(() {
          _latitude += 0.0001;
          _longitude += 0.0001;
          _accuracy = 8 + (DateTime.now().millisecond % 10);
          _speed = 5 + (DateTime.now().second % 20);
          _lastUpdate = "Updated now";
          _batteryLevel = "${85 + (DateTime.now().second % 10)}%";
        });
        _startSimulatedTracking();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      
      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: _primaryColor,
        centerTitle: true,
        title: const Text(
          "GPS Tracking",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: _primaryColor,
            ),
            onPressed: () {
              if (_isTracking) {
                setState(() {
                  _lastUpdate = "Refreshing...";
                });
              }
            },
          ),
        ],
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            // -------- STATUS CARD --------
            _buildStatusCard(),

            const SizedBox(height: 24),

            // -------- LOCATION DETAILS --------
            _buildLocationDetailsCard(),

            const SizedBox(height: 24),

            // -------- MAP PREVIEW --------
            _buildMapPreview(),

            const SizedBox(height: 32),

            // -------- TRACKING CONTROLS --------
            _buildTrackingControls(),

            const SizedBox(height: 16),

            // -------- ATTENDANCE BUTTON --------
            _buildAttendanceButton(),
          ],
        ),
      ),
    );
  }

  // ================= WIDGET METHODS =================

  Widget _buildStatusCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _isTracking
              ? [Colors.green, Colors.lightGreen]
              : [Colors.orange, Colors.deepOrange.shade300],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(_cardRadius),
        boxShadow: [
          BoxShadow(
            color: (_isTracking ? Colors.green : Colors.orange).withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Status Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isTracking ? Icons.gps_fixed : Icons.gps_off,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              // Status Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isTracking ? "ACTIVE TRACKING" : "TRACKING PAUSED",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _isTracking
                          ? "Your location is being tracked live"
                          : "Tracking is currently paused",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              // Live Badge
              if (_isTracking)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        "LIVE",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          // Last Update Info
          Row(
            children: [
              Icon(
                Icons.access_time,
                size: 16,
                color: Colors.white.withOpacity(0.8),
              ),
              const SizedBox(width: 8),
              Text(
                "Last update: $_lastUpdate",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.battery_full,
                size: 16,
                color: Colors.white.withOpacity(0.8),
              ),
              const SizedBox(width: 4),
              Text(
                _batteryLevel,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLocationDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Location Details",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A237E),
            ),
          ),
          const SizedBox(height: 20),
          
          // Coordinates Row
          Row(
            children: [
              Expanded(
                child: _buildDetailItem(
                  label: "Latitude",
                  value: _latitude.toStringAsFixed(6),
                  icon: Icons.north,
                  color: _primaryColor,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildDetailItem(
                  label: "Longitude",
                  value: _longitude.toStringAsFixed(6),
                  icon: Icons.east,
                  color: _secondaryColor,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // Address
          _buildDetailItem(
            label: "Address",
            value: _address,
            icon: Icons.location_on,
            color: Colors.green,
            isMultiline: true,
          ),
          
          const SizedBox(height: 24),
          
          const Divider(color: Colors.grey),
          
          const SizedBox(height: 20),
          
          const Text(
            "Tracking Metrics",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A237E),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Metrics Row
          Row(
            children: [
              Expanded(
                child: _buildMetricItem(
                  value: "$_accuracy m",
                  label: "Accuracy",
                  color: _accuracy < 10 ? Colors.green : Colors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildMetricItem(
                  value: "$_speed km/h",
                  label: "Speed",
                  color: Colors.purple,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildMetricItem(
                  value: "12:45 PM",
                  label: "Started",
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    bool isMultiline = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: color,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A237E),
                  ),
                  maxLines: isMultiline ? 2 : 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                onPressed: () {
                  // Copy to clipboard functionality
                },
                icon: Icon(
                  Icons.content_copy,
                  size: 18,
                  color: Colors.grey.shade500,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMetricItem({
    required String value,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPreview() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_cardRadius),
        color: Colors.grey.shade100,
        image: const DecorationImage(
          image: NetworkImage(
            "https://maps.googleapis.com/maps/api/staticmap?"
            "center=11.2587,75.7804&zoom=15&size=600x300&maptype=roadmap"
            "&markers=color:red%7Csize:mid%7C11.2587,75.7804"
            "&key=YOUR_API_KEY" // Replace with your API key
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(_cardRadius),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.4),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.map,
                    color: _primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Map Preview",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        shadows: [
                          Shadow(
                            color: Colors.black45,
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "Kozhikode, Kerala",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        shadows: [
                          Shadow(
                            color: Colors.black45,
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingControls() {
    return Column(
      children: [
        // Main Tracking Button
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: _toggleTracking,
            style: ElevatedButton.styleFrom(
              backgroundColor: _isTracking ? Colors.red : _primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(_buttonRadius),
              ),
              elevation: 3,
              shadowColor: (_isTracking ? Colors.red : _primaryColor).withOpacity(0.3),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _isTracking ? Icons.stop : Icons.play_arrow,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  _isTracking ? "STOP TRACKING" : "START TRACKING",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Secondary Actions
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Share location functionality
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(_buttonRadius),
                    ),
                    side: BorderSide(color: _primaryColor.withOpacity(0.5)),
                  ),
                  icon: Icon(
                    Icons.share,
                    color: _primaryColor,
                    size: 20,
                  ),
                  label: Text(
                    "SHARE",
                    style: TextStyle(
                      color: _primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 48,
              height: 48,
              child: OutlinedButton(
                onPressed: () {
                  // View history functionality
                },
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(_buttonRadius),
                  ),
                  side: BorderSide(color: Colors.grey.shade300),
                  padding: EdgeInsets.zero,
                ),
                child: Icon(
                  Icons.history,
                  color: Colors.grey.shade600,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAttendanceButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AttendancePage()),
          );
        },
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_buttonRadius),
          ),
          side: BorderSide(color: Colors.blue.shade400),
          backgroundColor: Colors.blue.shade50,
        ),
        icon: const Icon(
          Icons.access_time_filled,
          color: Colors.blue,
          size: 22,
        ),
        label: const Text(
          "GO TO ATTENDANCE",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.blue,
          ),
        ),
      ),
    );
  }
}