import '../models/portfolio_project.dart';
import '../models/platform_link.dart';
import '../models/skill.dart';
import '../models/experience_item.dart';
import '../utils/images.dart';
import '../utils/external_links.dart';
import 'package:url_launcher/url_launcher.dart';

class DashboardController {
  /// Career start: Oct 2020 → Dec 2026 ≈ 6+ years.
  List<ExperienceItem> getExperience() {
    return const [
      ExperienceItem(
        company: 'WIOT360',
        role: 'Senior Flutter Engineer',
        location: 'Abu Dhabi, UAE',
        period: 'Nov 2023 – Present',
        summary:
            'Transportation & logistics SaaS / IoT platform — fleet safety, live GPS, and connected vehicle ops at scale.',
        companyUrl: 'https://www.wiot360.com/',
        highlights: [
          'Led Flutter work for an IoT ecosystem serving 500K+ users with Clean Architecture and BLoC.',
          'Built low-latency live tracking with MQTT and WebSockets (maps, trips, driver/vehicle monitoring).',
          'Shipped reliable background location under Android/iOS limits with battery-aware optimizations.',
          'Contributed Python/FastAPI services for AI pipelines (incl. Gemini) plus Fastlane release automation and PR standards.',
          'Raised release confidence with widget/unit coverage, CI checks, and production crash monitoring.',
        ],
      ),
      ExperienceItem(
        company: 'Expert System Solution',
        role: 'Flutter Developer',
        location: 'Lahore, Pakistan',
        period: 'May 2022 – Oct 2023',
        summary:
            'Custom software house delivering cross-platform Flutter products for mobile and desktop clients.',
        companyUrl: 'https://www.linkedin.com/company/expertsystemsolution/',
        highlights: [
          'Architected a unified Flutter codebase for Android, iOS, and desktop — supporting ~20% user-acquisition growth.',
          'Integrated secure checkout with Stripe, Google Pay, and Apple Pay.',
          'Cut cold-start and runtime cost ~25% via lazy loading, Hive storage, and tighter resource init.',
          'Owned bug triage in Agile sprints with high first-pass resolution on production issues.',
        ],
      ),
      ExperienceItem(
        company: 'GWN Coin',
        role: 'Flutter Developer',
        location: 'USA (remote)',
        period: 'Nov 2021 – Apr 2022',
        summary:
            'Crypto payments product focused on QR-based peer-to-peer checkout and multi-language adoption.',
        highlights: [
          'Shipped i18n across 6 languages for global merchant and user flows.',
          'Built a secure QR payment flow that drove a documented jump in transaction volume.',
          'Added PDF export and collaborated cross-functionally to deliver multiple new product features.',
        ],
      ),
      ExperienceItem(
        company: 'HexaSoft.io',
        role: 'Flutter / Android Developer',
        location: 'Lahore, Pakistan',
        period: 'Oct 2020 – Oct 2021',
        summary:
            'Software studio building web and mobile products — foundation role spanning Flutter and native Android.',
        companyUrl: 'https://hexasoft.tech/',
        highlights: [
          'Implemented Firebase Auth flows and push notifications that improved retention.',
          'Hardened native Android stability with Kotlin and Retrofit (~25% crash reduction).',
          'Improved API reliability on weak networks and reduced production bugs through cleaner UX-focused code.',
        ],
      ),
    ];
  }

  List<Skill> getSkills() {
    return [
      Skill(skillName: 'Flutter & Dart', iconPath: AppImages.flutterLogo),
      Skill(skillName: 'Python', iconPath: AppImages.python),
      Skill(skillName: 'FastAPI', iconPath: AppImages.fastApi),
      Skill(skillName: 'Kotlin', iconPath: AppImages.kotlin),
      Skill(skillName: 'Firebase', iconPath: AppImages.firebase),
      Skill(skillName: 'PostgreSQL', iconPath: AppImages.postgresql),
      Skill(skillName: 'AI / Gemini', iconPath: AppImages.gemini),
      Skill(skillName: 'CI/CD', iconPath: AppImages.pipeline),
      Skill(
        skillName: 'Git',
        iconPath: AppImages.git,
        tintIcon: true,
      ),
      Skill(
        skillName: 'Testing & Debugging',
        iconPath: AppImages.debug,
        tintIcon: true,
      ),
    ];
  }

  List<PortfolioProject> getProjects() {
    return [
      // InFashi — landmark case study (rendered outside the gallery)
      PortfolioProject(
        imagePath: AppImages.infashi,
        projectName: 'InFashi',
        presentation: ProjectPresentation.landmark,
        tagline:
            'Solo-built AI virtual try-on product — clothes, hairstyles, jewelry, and glasses on web + Android.',
        role:
            'Founder / full-stack owner · AI models, backend, web, Flutter Android, billing & DevOps',
        techStack:
            'Flutter · FastAPI · PostgreSQL · Gemini · Play Billing · Cloudflare',
        screenshotPaths: const [
          AppImages.infashiShot1,
          AppImages.infashiShot2,
        ],
        webBeforePath: AppImages.infashiWebBefore,
        webAfterPath: AppImages.infashiWebAfter,
        description:
            'InFashi is my end-to-end product: users upload a photo (or pick a sample), choose or upload clothes / hair / jewelry / glasses, and get a photorealistic AI try-on they can save, compare before/after, and revisit in a gallery. Free tier (daily generations, watermark) plus Premium (subscriptions managed in the Android app, shared with the same account on the web). I designed and shipped the full stack — from model/inference pipelines and APIs to the marketing site, try-on UX, mobile app, auth, payments, privacy/account deletion, and production infra.',
        highlights: const [
          'Owned the full product: AI try-on pipelines & model integration, backend APIs, auth/accounts, image upload & gallery, and generation orchestration.',
          'Shipped the Flutter Android app end-to-end — try-on flows for outfits/hair/jewelry/glasses, catalog + custom uploads, gallery, and Premium checkout.',
          'Built the web experience (infashi.com) with interactive before/after results, collections, free vs Premium limits, and account-linked access shared with mobile.',
          'Implemented billing & entitlements (weekly/monthly Premium via Play) so subscription status unlocks the same account on web and Android.',
          'Handled DevOps and production ops — hosting, releases, monitoring/diagnostics, privacy-safe image handling, and account deletion flows.',
        ],
        platforms: const [
          PlatformLink(label: 'Web', url: 'https://www.infashi.com/'),
          PlatformLink(
            label: 'Android',
            url: 'https://play.google.com/store/apps/details?id=com.infashiai.ai',
          ),
        ],
        appLinks: const [
          'https://www.infashi.com/',
          'https://play.google.com/store/apps/details?id=com.infashiai.ai',
        ],
      ),

      // WIOT360 school-bus suite — featured enterprise case study
      PortfolioProject(
        imagePath: AppImages.salamaParent,
        projectName: 'WIOT360 School Bus Safety Suite',
        presentation: ProjectPresentation.featured,
        tagline:
            'IoT school-bus safety apps serving 500K+ users — Salama, Hafilaty, and Wathiq.',
        role:
            'Senior Flutter Engineer · white-label / multi-flavor architecture across 5 parent & supervisor apps',
        techStack:
            'Flutter · MQTT · WebSockets · Background GPS · Clean Architecture · BLoC',
        description:
            'One Flutter codebase powering five enterprise apps for live trip tracking, attendance, incident alerts, and parent–supervisor messaging. Built for real-world school routes with battery-safe background location and low-latency telemetry.',
        highlights: const [
          'White-label / multi-flavor architecture: one codebase shipping Salama, Hafilaty, and Wathiq parent + supervisor apps.',
          'Live MQTT/WebSocket telemetry for maps, trips, and on-route safety alerts at 500K+ user scale.',
          'Battery-aware background GPS under Android/iOS platform limits for all-day school-bus sessions.',
        ],
        platforms: const [
          PlatformLink(
            label: 'Salama Parent',
            url:
                'https://play.google.com/store/apps/details?id=ae.gov.itc.salamaparent',
          ),
          PlatformLink(
            label: 'Salama iOS',
            url: 'https://apps.apple.com/us/app/salama-parent-app/id1548251043',
          ),
          PlatformLink(
            label: 'Hafilaty',
            url:
                'https://play.google.com/store/apps/details?id=ae.abudhabi.wathiq.hafilty_parent',
          ),
          PlatformLink(
            label: 'Wathiq',
            url:
                'https://play.google.com/store/apps/details?id=ae.abudhabi.wathiq.parent',
          ),
        ],
      ),

      // Astria Digital Library — featured
      PortfolioProject(
        imagePath: AppImages.astriaDigitalLibrary,
        projectName: 'Astria Digital Library',
        presentation: ProjectPresentation.featured,
        tagline:
            'Multilingual academic e-library used across African universities — 50K+ Play installs.',
        role: 'Flutter engineer · Android, iOS & macOS',
        techStack: 'Flutter · Offline-first · iOS · Android · macOS · Web',
        description:
            'E-books and academic materials in multiple languages with offline reading, bookmarks, highlights, and AI-assisted discovery. Partnered with universities across Zambia, DRC, Malawi, and Botswana. Publicly available on Google Play and the App Store (iPhone + Mac); also accessible via the web library.',
        highlights: const [
          'Optimized reading and navigation so large content stays smooth while scrolling.',
          'Improved offline reliability for bookmarks, highlights, and cached content sync.',
          'Hardened core reader flows with defensive error handling and edge-case fixes.',
        ],
        platforms: const [
          PlatformLink(
            label: 'Android',
            url: 'https://play.google.com/store/apps/details?id=com.astrialibrary',
          ),
          PlatformLink(
            label: 'iOS',
            url:
                'https://apps.apple.com/ae/app/astria-digital-library/id6446678559',
          ),
          PlatformLink(
            label: 'macOS',
            url:
                'https://apps.apple.com/ae/app/astria-digital-library/id6446678559',
          ),
          PlatformLink(
            label: 'Web',
            url: 'https://access.astrialibrary.com/login',
          ),
        ],
        appLinks: const [
          'https://play.google.com/store/apps/details?id=com.astrialibrary',
          'https://apps.apple.com/ae/app/astria-digital-library/id6446678559',
          'https://access.astrialibrary.com/login',
        ],
      ),

      // Selected client apps
      PortfolioProject(
        imagePath: AppImages.acmsStudentApp,
        projectName: 'ACMS - Student App',
        category: 'Selected Client Apps',
        summary:
            'Campus student information system — schedules, courses, and campus resources with hardened production UX.',
        tags: const ['Flutter', 'Education', 'iOS', 'Android'],
        description:
            'Astria Campus Management System (ACMS) student app for academic information, courses, schedules, and campus resources.',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.acmsapp.acms',
          'https://apps.apple.com/ae/app/acms-student-app/id6476657861',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.afrikchat,
        projectName: 'Afrikchat',
        category: 'Selected Client Apps',
        summary:
            'Social platform with real-time messaging, media sharing, and interest-based communities.',
        tags: const ['Flutter', 'Realtime', 'Social'],
        description:
            'Social app connecting communities with messaging, photo/video sharing, and groups.',
        appLinks: [
          'https://play.google.com/store/apps/details?id=affrikchat.app.webview',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.afrikwaveUser,
        projectName: 'Afrikwave E-Commerce',
        category: 'Selected Client Apps',
        summary:
            'User + seller apps with checkout, inventory, analytics, and real-time order notifications.',
        tags: const ['Flutter', 'Payments', 'E-commerce'],
        description:
            'E-commerce suite with separate user and seller applications, payments, and order management.',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.afrikwave.userapp',
          'https://play.google.com/store/apps/details?id=com.afrikwave.sellerapp',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.wellness,
        projectName: 'Ring of Well',
        category: 'Selected Client Apps',
        summary:
            'Health & fitness app with 3D exercise guidance, progress tracking, and workout plans.',
        tags: const ['Flutter', 'Health', '3D'],
        description:
            'Health and fitness application featuring 3D exercise modeling and personalized workout plans.',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.hollysoft.ringofwell1',
        ],
      ),

      PortfolioProject(
        imagePath: AppImages.zelatofx,
        projectName: 'ZelatoFX',
        category: 'Precious Metals Trading Platform',
        summary:
            'Live copper, gold, and precious-metal rates with alerts, charts, and market tools.',
        tags: const ['Flutter', 'Live rates', 'Alerts'],
        description:
            'Financial app for tracking live rates of copper, gold, and other precious metals with price alerts and market analytics.',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.adrobz.zelatofx',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.cityGoldBullion,
        projectName: 'City Gold Bullion',
        category: 'Precious Metals Trading Platform',
        summary:
            'Live bullion rates, news, and customizable price alerts with quick contact options.',
        tags: const ['Flutter', 'iOS', 'Android'],
        description:
            'Bullion rates platform with news insights, price alert alarms, and contact options via call, WhatsApp, email, and location.',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.artifitia.city_gold_app',
          'https://apps.apple.com/us/app/city-gold/id6463396485',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.alSabayek,
        projectName: 'AL-Sabayek Bullion',
        category: 'Precious Metals Trading Platform',
        summary:
            'Bullion trading app with live rates, market updates, news, and price alerts.',
        tags: const ['Flutter', 'iOS', 'Android'],
        description:
            'Bullion trading platform offering live rates, market insights, news updates, and customizable price alerts.',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.artifitia.al_sabayek',
          'https://apps.apple.com/us/app/al-sabayek/id6473886138',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.ceekay,
        projectName: 'Ceekay',
        category: 'Precious Metals Trading Platform',
        summary:
            'Precious-metals tracking with live market data, analytics, and notifications.',
        tags: const ['Flutter', 'Live rates', 'Alerts'],
        description:
            'Financial app for tracking and trading precious metals with real-time market data and customizable notifications.',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.adrobz.ceekay',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.ang,
        projectName: 'ANG',
        category: 'Precious Metals Trading Platform',
        summary:
            'Precious-metals trading with live rates, historical charts, and price alerts.',
        tags: const ['Flutter', 'Live rates', 'Charts'],
        description:
            'Trading platform for precious metals with live rates, market analytics, historical charts, and price alerts.',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.adrobz.ang',
        ],
      ),
    ];
  }

  // Download CV logic - Opens Google Drive link
  Future<void> downloadCV() async {
    final Uri cvUri = Uri.parse(ExternalLinks.cvDriveLink);
    
    if (await canLaunchUrl(cvUri)) {
      await launchUrl(
        cvUri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      throw Exception('Could not open CV link');
    }
  }
}
