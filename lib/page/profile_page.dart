import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final String summary;
  final List<Map<String, String>> experiences;

  ProfilePage({
    super.key,
    this.summary = '',
    this.experiences = const [],
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== HEADER =====
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://images.unsplash.com/photo-1504805572947-34fad45aed93?w=800',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.5),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -50,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1725644881230-ca220e788b52?w=400',
                      ),
                      radius: 55,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 65),

            // ===== NAME & INFO =====
            Text(
              "Sigit Putro Pangestu",
              style: TextStyle(
                fontSize: 26,
                color: Color(0xFF2D3436),
                letterSpacing: 1.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on, size: 14, color: Colors.blueAccent),
                SizedBox(width: 4),
                Text(
                  "Tangerang, Indonesia",
                  style: TextStyle(fontSize: 13, color: Colors.black45),
                ),
              ],
            ),
            SizedBox(height: 6),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Penggemar Otomotif,Transportasi,dan Traveller",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            SizedBox(height: 20),

            // ===== STATS =====
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatItem("16", "Projects"),
                      Container(height: 40, width: 1, color: Colors.grey.shade200),
                      _buildStatItem("2308", "Followers"),
                      Container(height: 40, width: 1, color: Colors.grey.shade200),
                      _buildStatItem("180", "Following"),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 24),

            // ===== SUMMARY =====
            widget.summary.isNotEmpty
                ? _buildSectionCard(
                    icon: Icons.person_outline,
                    title: "Summary",
                    child: Text(
                      widget.summary,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  )
                : _buildEmptyState(
                    icon: Icons.person_outline,
                    title: "Summary",
                    message: "Belum ada summary.\nIsi di halaman Beranda!",
                  ),

            SizedBox(height: 16),

            // ===== EXPERIENCE =====
            widget.experiences.isNotEmpty
                ? _buildSectionCard(
                    icon: Icons.work_outline,
                    title: "Experience",
                    child: Column(
                      children: widget.experiences.asMap().entries.map((entry) {
                        int index = entry.key;
                        Map<String, String> exp = entry.value;
                        return Column(
                          children: [
                            if (index > 0)
                              Divider(height: 24, color: Colors.grey.shade200),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(top: 4),
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: Colors.blueAccent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        exp['role'] ?? '',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF2D3436),
                                        ),
                                      ),
                                      Text(
                                        exp['company'] ?? '',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.blueAccent,
                                        ),
                                      ),
                                      Text(
                                        exp['period'] ?? '',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.black38,
                                        ),
                                      ),
                                      if ((exp['description'] ?? '').isNotEmpty) ...[
                                        SizedBox(height: 6),
                                        Text(
                                          exp['description'] ?? '',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.black54,
                                            height: 1.5,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  )
                : _buildEmptyState(
                    icon: Icons.work_outline,
                    title: "Experience",
                    message: "Belum ada experience.\nIsi di halaman Beranda!",
                  ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2D3436),
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.blueAccent,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionCard({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: Colors.blueAccent, size: 20),
                  SizedBox(width: 8),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2D3436),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14),
              child,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.blueAccent, size: 20),
                SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2D3436),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Icon(Icons.inbox_outlined, color: Colors.black26, size: 40),
            SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(fontSize: 13, color: Colors.black38),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}