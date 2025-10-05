import 'package:flutter/material.dart';

class JobDetailScreen extends StatefulWidget {
  final String title;
  final String company;
  final String salary;
  final String logoPath;

  const JobDetailScreen({
    super.key,
    required this.title,
    required this.company,
    required this.salary,
    required this.logoPath,
  });

  @override
  State<JobDetailScreen> createState() => _JobDetailScreenState();
}

class _JobDetailScreenState extends State<JobDetailScreen> {
  bool _isExpanded = false;

  final String _jobDescription =
      "Can you bring creative human-centered ideas to life and make great things happen beyond what meets the eye? "
      "We believe in teamwork, fun, complex projects, diverse perspectives, and simple solutions. "
      "How about you? We're looking for a like-minded.";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: logo on top, text below (like the mock)
            Image.asset(widget.logoPath, width: 56, height: 56),
            const SizedBox(height: 12),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                fontFamily: "Poppins",
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.company,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: "Poppins",
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              "Posted on 3 March",
              style: TextStyle(
                fontSize: 12,
                fontFamily: "Poppins",
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 20),
            Divider(color: const Color(0xFFBFE0D2), thickness: 2),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _infoBlock("APPLY BEFORE", "03 June, 2022"),
                _infoBlock("JOB NATURE", "Full-time", isBadge: true),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _infoBlock("SALARY RANGE", widget.salary),
                _infoBlock("JOB LOCATION", "Work from anywhere"),
              ],
            ),

            const SizedBox(height: 20),
            Divider(color: const Color(0xFFBFE0D2), thickness: 2),
            const SizedBox(height: 20),

            const Text(
              "JOB DESCRIPTION",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: "Poppins",
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),

            Text(
              _jobDescription,
              maxLines: _isExpanded ? null : 3,
              overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                fontFamily: "Poppins",
                color: Colors.black87,
              ),
            ),

            TextButton(
              onPressed: () {
                setState(() => _isExpanded = !_isExpanded);
              },
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _isExpanded ? "See less" : "See more",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF12AA73),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(_isExpanded ? Icons.expand_less : Icons.expand_more,
                      size: 18, color: const Color(0xFF12AA73)),
                ],
              ),
            ),

            const SizedBox(height: 20),
            Divider(color: const Color(0xFFBFE0D2), thickness: 2),
            const SizedBox(height: 20),

            const Text(
              "ROLES AND RESPONSIBILITIES",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: "Poppins",
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _bullet("Drive the design process with cross-functional partners and design leads."),
                _bullet("Design new experiences and patterns in a complex ecosystem and across platforms."),
                _bullet("Partner with UX Research and Content Strategists through the design process."),
                _bullet("Work closely with Product and Engineering to deliver high-quality experiences."),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget _infoBlock(String label, String value, {bool isBadge = false}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          fontFamily: "Poppins",
          color: Colors.black54,
        ),
      ),
      const SizedBox(height: 6),
      isBadge
          ? Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFE5F4EF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            fontFamily: "Poppins",
            color: Color(0xFF135B46),
          ),
        ),
      )
          : Text(
        value,
        style: const TextStyle(
          fontSize: 13,
          fontFamily: "Poppins",
          color: Colors.black87,
        ),
      ),
    ],
  );
}

class _bullet extends StatelessWidget {
  final String text;
  const _bullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              )),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                fontFamily: "Poppins",
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}