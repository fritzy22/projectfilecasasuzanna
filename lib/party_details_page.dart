import 'package:flutter/material.dart';

import 'package_details_page.dart';

class PartyDetailsPage extends StatelessWidget {
  const PartyDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PackageDetailsPage(
      title: "Party Venue Details",
      heroImage: "assets/images/partyy.jpg",
      headline: "Enjoy a Party Venue experience",
      description:
          "Escape the busy city life and enjoy comfort, privacy, and luxury at Casa Suzanna.",
      galleryImages: [
        "assets/images/pool.jpg",
        "assets/images/partyyy.jpg",
        "assets/images/bathroom.jpg",
      ],
    );
  }
}
