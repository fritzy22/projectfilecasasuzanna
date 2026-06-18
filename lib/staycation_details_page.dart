import 'package:flutter/material.dart';

import 'package_details_page.dart';

class StaycationDetailsPage extends StatelessWidget {
  const StaycationDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PackageDetailsPage(
      title: "Staycation Details",
      heroImage: "assets/images/stay.jpg",
      headline: "Enjoy a relaxing staycation experience",
      description:
          "Escape the busy city life and enjoy comfort, privacy, and luxury at Casa Suzanna.",
      galleryImages: [
        "assets/images/bathroom.jpg",
        "assets/images/balconnyy.jpg",
        "assets/images/balcony.jpg",
      ],
    );
  }
}
