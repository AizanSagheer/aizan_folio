import 'package:flutter/material.dart';
import '../../models/service_item.dart';
import '../../utils/colors.dart';
import 'section_title.dart';

class ServicesSection extends StatelessWidget {
  final List<ServiceItem> services;
  final bool isMobile;

  const ServicesSection({
    super.key,
    required this.services,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(
          title: 'Services',
          fontSize: isMobile ? 28 : 40,
          subtitle:
              'End-to-end Flutter delivery — from architecture and UX polish to performance and store-ready releases.',
        ),
        SizedBox(height: isMobile ? 28 : 80),
        if (isMobile)
          Column(
            children: [
              for (var i = 0; i < services.length; i++) ...[
                _ServiceCard(service: services[i], isMobile: true),
                if (i != services.length - 1) const SizedBox(height: 16),
              ],
            ],
          )
        else
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              for (final service in services)
                _ServiceCard(service: service, isMobile: false),
            ],
          ),
      ],
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final ServiceItem service;
  final bool isMobile;

  const _ServiceCard({required this.service, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isMobile ? double.infinity : 360,
      padding: EdgeInsets.all(isMobile ? 24 : 34),
      decoration: BoxDecoration(
        color: AppColors().containerBackgroundColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Icon(
            service.icon,
            size: isMobile ? 44 : 56,
            color: AppColors().secondaryColor,
          ),
          SizedBox(height: isMobile ? 12 : 16),
          Text(
            service.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors().secondaryColor,
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              height: 1.4,
            ),
          ),
          SizedBox(height: isMobile ? 10 : 16),
          Text(
            service.description,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors().textDarker,
              fontSize: isMobile ? 14 : 16,
              fontWeight: FontWeight.w500,
              height: 1.55,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
