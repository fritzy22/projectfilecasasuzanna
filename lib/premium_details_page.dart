import 'package:flutter/material.dart';

import 'package_details_page.dart';

class PremiumDetailsPage extends StatelessWidget {
  const PremiumDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PackageDetailsPage(
      title: "Premium Details",
      heroImage: "assets/images/hero.jpg",
      headline: "Enjoy a Luxury Premium experience",
      description:
          "Escape the busy city life and enjoy comfort, privacy, and luxury at Casa Suzanna.",
      galleryImages: [
        "assets/images/bathroom.jpg",
        "assets/images/partyy.jpg",
        "assets/images/balcony.jpg",
      ],
    );
  }
}
