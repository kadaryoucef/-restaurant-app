import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../widgets/rating_dialog.dart';
import 'chat_screen.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background.withOpacity(0.8),
        elevation: 0,
        centerTitle: true,
        title: Text('track_order'.tr(), style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildLiveMap(),
            const SizedBox(height: 24),
            _buildProgressBar(),
            const SizedBox(height: 32),
            _buildCourierCard(context),
            const SizedBox(height: 24),
            _buildOrderQuickDetails(),
            const SizedBox(height: 24),
            _buildSupportSection(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveMap() {
    return Container(
      height: 400,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 4),
        image: const DecorationImage(
          image: CachedNetworkImageProvider('https://lh3.googleusercontent.com/aida-public/AB6AXuA1EPeLNMXsAWpB2Jmr0m45c6TyY_WUefzXkWUDNI7mgZMmDId9OdTO174LkzRVwhOcvrJ272O91tIHdr6SS7i3k9paxVhIztBz9_nkew8Se12eaC4MWAGsnSqQbz_u4feKy0fI-5yVJo--J2Xcs-IFdmkMBjxytCryKUHqgQd6kv32ehVdCJkFoea7_5KRpdrrgWGZwiTqfOEAs-IuUFfZNLKVPOuq2W3B62vFluSvVgVWraOBNZhkFgOSkwbJFj3JDY5RilX9PrI'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 200,
            left: 100,
            child: _buildPulsingMarker(Icons.delivery_dining),
          ),
          Positioned(
            top: 150,
            right: 80,
            child: _buildStaticMarker(Icons.home, AppColors.secondary),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(12)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.primaryContainer.withOpacity(0.2), borderRadius: BorderRadius.circular(100)),
                    child: Text('on_the_way'.tr(), style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('expected_arrival'.tr(), style: const TextStyle(color: AppColors.secondary, fontSize: 10)),
                      Text('15 - 20 ${'mins'.tr()}', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPulsingMarker(IconData icon) {
    return Stack(
      alignment: Alignment.center,
      children: [
        const CircleAvatar(radius: 20, backgroundColor: Color(0x33B41B00)),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ],
    );
  }

  Widget _buildStaticMarker(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }

  Widget _buildProgressBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildProgressStep('delivered'.tr(), Icons.inventory_2, false),
          _buildProgressLine(true),
          _buildProgressStep('on_the_way'.tr(), Icons.moped, true, isActive: true),
          _buildProgressLine(false),
          _buildProgressStep('preparing'.tr(), Icons.check, true),
        ],
      ),
    );
  }

  Widget _buildProgressStep(String label, IconData icon, bool isCompleted, {bool isActive = false}) {
    return Column(
      children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
            color: isCompleted ? AppColors.primary : AppColors.secondary.withOpacity(0.2),
            shape: BoxShape.circle,
            border: isActive ? Border.all(color: Colors.white, width: 4) : null,
          ),
          child: Icon(icon, color: isCompleted ? Colors.white : AppColors.secondary, size: 18),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(color: isCompleted ? AppColors.primary : AppColors.secondary, fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildProgressLine(bool isCompleted) {
    return Expanded(
      child: Container(
        height: 4,
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(color: isCompleted ? AppColors.primary : AppColors.secondary.withOpacity(0.1), borderRadius: BorderRadius.circular(2)),
      ),
    );
  }

  Widget _buildCourierCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const ShapeDecoration(color: Colors.white, shape: CraveCardShape()),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatScreen(title: 'المطعم'))),
                  icon: const Icon(Icons.store),
                  label: const Text('المطعم'),
                ),
              ),
              const SizedBox(width: 12),
            ],
          ),
          const SizedBox(width: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCqK5Rgy6F1cIgxqNIxJ_inVIpizqEyBL3d83INqK47CZyNkfKLRNpLU_jpa5fPpQjbacPi50N3l02bqfFGzJc61H_yqVF-qR-s0ha4Mraa39omMTNtYLzTKCe0g5GhKAYMfQeTsPEvlYnvDeRXVgMfMRjnRZLAkD9s4JL8UGKMm741N8w46YmTPQ3YPhYq94Uvmz_sC2XtL1xFlsgtQDqqWDITSNNDyPXE4P-woyQfwhFpn6LqbHPfrLJ-4CbtXBzmFMylrOIHCVI', width: 60, height: 60, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }

  Widget _buildCourierAction(IconData icon) {
    return Container(
      width: 48, height: 48,
      decoration: BoxDecoration(color: AppColors.primaryContainer.withOpacity(0.1), shape: BoxShape.circle),
      child: Icon(icon, color: AppColors.primary, size: 24),
    );
  }

  Widget _buildBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(4)),
      child: Text(label, style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildOrderQuickDetails() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16), border: const Border(right: BorderSide(color: AppColors.primary, width: 4))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('رقم الطلب', style: TextStyle(color: AppColors.secondary, fontSize: 10)),
          const Text('#DZ-8842', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          const Text('بيتزا نابوليتان + كوكا', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildSupportSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.05), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.primary.withOpacity(0.2), style: BorderStyle.none)), // Fake dashed border as per request if needed
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(onPressed: () {}, child: Text('support'.tr(), style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, decoration: TextDecoration.underline))),
          Row(
            children: [
              Text('هل تواجه مشكلة؟', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              const Icon(Icons.support_agent, color: AppColors.primary),
            ],
          ),
        ],
      ),
    );
  }
}
