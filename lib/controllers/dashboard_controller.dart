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
        role: 'Flutter Developer',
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

      // Astria Digital Library — featured (public: Android, iOS, macOS, Web)
      PortfolioProject(
        imagePath: AppImages.astriaDigitalLibrary,
        projectName: 'Astria Digital Library',
        presentation: ProjectPresentation.featured,
        tagline:
            'Multilingual academic e-library used across African universities — 50K+ Play installs.',
        role: 'Flutter engineer · Android, iOS & macOS',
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

      // School Bus Safety · WIOT360 (parent + supervisor apps)
      PortfolioProject(
        imagePath: AppImages.salamaParent,
        projectName: 'Salama Parent',
        category: 'Parent & Supervisor Apps',
        description: '''
Official Abu Dhabi ITC parent app for school-bus safety — live trip tracking, arrival notifications, absences, messaging with supervisors, and ADEK-linked registration.

Impact highlights (my contribution):
• Built and maintained Flutter parent flows for live bus tracking, notifications, and messaging.
• Hardened map/tracking UX and background-friendly update behaviour for daily school trips.
• Improved production stability across auth, profiles, and real-time status screens.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=ae.gov.itc.salamaparent',
          'https://apps.apple.com/us/app/salama-parent-app/id1548251043',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.hafilatyParent,
        projectName: 'Hafilaty Parent',
        category: 'Parent & Supervisor Apps',
        description: '''
WIOT Enterprise parent app (حافلتي) for schools using the WIOT platform — child profiles, bus progress, arrival alerts, absences, and supervisor messaging.

Impact highlights (my contribution):
• Delivered shared parent-product features across the WIOT school-transport suite.
• Optimized notification and tracking screens for reliable day-to-day use.
• Strengthened API error handling and session flows for school-provisioned accounts.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=ae.abudhabi.wathiq.hafilty_parent',
          'https://apps.apple.com/ae/app/hafilaty-%D8%AD%D8%A7%D9%81%D9%84%D8%AA%D9%89/id1487966163',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.wathiqParent,
        projectName: 'Wathiq Parent',
        category: 'Parent & Supervisor Apps',
        description: '''
WIOT parent app for tracking school-bus progress, arrival notifications, absences, and communication with supervisors — for schools on the WIOT Enterprise Solution.

Impact highlights (my contribution):
• Maintained and evolved Flutter parent UX for live tracking and family messaging.
• Improved reliability of location/status updates under real-world network conditions.
• Reduced production friction with defensive state handling on core parent screens.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=ae.abudhabi.wathiq.parent',
          'https://apps.apple.com/ae/app/wathiq-parent/id1483391617',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.wathiqSupervisor,
        projectName: 'Wathiq Supervisor',
        category: 'Parent & Supervisor Apps',
        description: '''
Authorized bus supervisor app (WIOT Bus) for student check-in/out, incident reporting, left-behind alerts, driver check-in, and parent/school messaging.

Impact highlights (my contribution):
• Built supervisor operational flows for attendance, incidents, and on-trip safety alerts.
• Tuned performance for map/list-heavy screens used continuously during routes.
• Stabilized background location and notification behaviour within platform limits.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=ae.abudhabi.wathiq.supervisor',
        ],
      ),
      PortfolioProject(
        imagePath: AppImages.salamaSupervisor,
        projectName: 'Salama Supervisor',
        category: 'Parent & Supervisor Apps',
        description: '''
SALAMA School supervisor app for authorised monitors — student boarding/alighting with name & photo, incident reports, left-behind warnings, and school/authority contact flows.

Impact highlights (my contribution):
• Delivered supervisor check-in/out and incident tooling for ITC Salama school transport.
• Hardened real-time attendance and alert UX for on-bus operators.
• Improved runtime stability for long-running route sessions.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=ae.abudhabi.wathiq.supervisor_dot',
        ],
      ),

      // ACMS Student App
      PortfolioProject(
        imagePath: AppImages.acmsStudentApp,
        projectName: 'ACMS - Student App',
        description: '''
Astria Campus Management System (ACMS) is a cutting-edge Student Information System crafted by Astria Learning to elevate the student journey in modern educational ecosystems. ACMS seamlessly integrates students into educational institutions, providing a comprehensive platform for managing academic information, courses, schedules, and campus resources. Designed to enhance the educational experience with modern technology.

Impact highlights (my contribution):
• Improved app responsiveness by refining state handling and reducing unnecessary rebuilds in key screens.
• Enhanced reliability of API-driven screens with consistent loading/error states and retry strategies.
• Hardened the app for production by addressing performance bottlenecks and fixing stability issues.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.acmsapp.acms',
          'https://apps.apple.com/ae/app/acms-student-app/id6476657861',
        ],
      ),

      // Social Chat App
      PortfolioProject(
        imagePath: AppImages.afrikchat,
        projectName: 'Afrikchat - Social Platform',
        description: '''
A dynamic social app designed to connect friends, family, and communities across Africa and around the world. Features include real-time messaging, photo and video sharing, trending topics exploration, and interest-based groups. Users can stay connected in real-time, follow pages, discover fresh content, and build connections within a diverse, vibrant community. Includes secure messaging, customizable profiles, and a lively newsfeed for an engaging social experience.

Impact highlights (my contribution):
• Enhanced real-time UX by tightening chat/feed interactions and improving perceived speed of updates.
• Optimized media-heavy screens (images/video lists) to reduce memory pressure and improve smooth scrolling.
• Improved stability by fixing edge cases in networking, pagination, and session handling.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=affrikchat.app.webview',
        ],
      ),

      // E-commerce Platform
      PortfolioProject(
        imagePath: AppImages.afrikwaveUser,
        projectName: 'Afrikwave E-Commerce Platform',
        description: '''
A comprehensive e-commerce solution with separate user and seller applications. Features include product browsing, shopping cart, secure payments, order management, seller dashboard, inventory management, analytics, and real-time notifications. Built for scalability and high-performance transactions.

Impact highlights (my contribution):
• Implemented and stabilized checkout flows, including payment integration and transaction-safe UI states.
• Improved performance of product/catalog browsing using pagination, caching, and list optimizations.
• Enabled real-time updates via notifications for orders, fulfilment events, and user engagement.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.afrikwave.userapp',
          'https://play.google.com/store/apps/details?id=com.afrikwave.sellerapp',
        ],
      ),

      // Health & Fitness App
      PortfolioProject(
        imagePath: AppImages.wellness,
        projectName: 'Ring of Well - Health & Fitness',
        description: '''
An advanced health and fitness application featuring 3D exercise modeling for interactive workout guidance. Users can follow detailed 3D animated exercise demonstrations, track their fitness progress, create personalized workout plans, and monitor their health metrics. The app provides immersive visual guidance for proper exercise form and technique.

Impact highlights (my contribution):
• Improved responsiveness of workout flows and tracking screens for a smoother daily-use experience.
• Optimized heavy UI/asset screens to reduce jank and improve runtime efficiency on mid-range devices.
• Strengthened app stability by addressing memory/performance issues and refining error handling.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.hollysoft.ringofwell1',
        ],
      ),

      // Precious Metals Trading Platform - Category Group
      PortfolioProject(
        imagePath: AppImages.zelatofx,
        projectName: 'ZelatoFX',
        category: 'Precious Metals Trading Platform',
        description: '''
A comprehensive financial application for tracking live rates of copper, gold, and other precious metals. Features include real-time price updates, market analytics, price alerts, historical charts, and advanced trading tools for professional traders and investors.

Impact highlights (my contribution):
• Improved live-rate refresh behaviour to keep updates fast and consistent under varying network conditions.
• Implemented alert/notification flows for price thresholds with reliable background handling.
• Enhanced performance and stability for frequently updating screens (charts/lists), reducing UI lag.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.adrobz.zelatofx',
        ],
      ),

      PortfolioProject(
        imagePath: AppImages.cityGoldBullion,
        projectName: 'City Gold Bullion',
        category: 'Precious Metals Trading Platform',
        description: '''
An informative platform providing live bullion rates, latest news insights, and market updates. Features include customizable price alert alarms, notifications, and quick contact options via call, WhatsApp, email, and location access. Stay informed and never miss an opportunity in the bullion market.

Impact highlights (my contribution):
• Implemented alert/alarm + notification flows with clean UX for managing thresholds.
• Improved reliability of market updates (refresh, retry, and graceful fallback for API failures).
• Optimized rate screens to reduce jank and keep scrolling smooth during frequent updates.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.artifitia.city_gold_app',
          'https://apps.apple.com/us/app/city-gold/id6463396485',
        ],
      ),

      PortfolioProject(
        imagePath: AppImages.alSabayek,
        projectName: 'AL-Sabayek Bullion',
        category: 'Precious Metals Trading Platform',
        description: '''
A comprehensive bullion trading platform offering live rates, market insights, and real-time updates. Features include customizable price alerts, news updates, and convenient contact options. Designed to keep traders and investors informed about precious metals markets.

Impact highlights (my contribution):
• Strengthened notification reliability and user control for alert settings and market updates.
• Improved performance of live rates + news feeds via better state handling and list optimizations.
• Reduced production issues by fixing edge cases and improving runtime stability.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.artifitia.al_sabayek',
          'https://apps.apple.com/us/app/al-sabayek/id6473886138',
        ],
      ),

      PortfolioProject(
        imagePath: AppImages.ceekay,
        projectName: 'Ceekay',
        category: 'Precious Metals Trading Platform',
        description: '''
A financial application for tracking and trading precious metals with real-time market data, price alerts, and comprehensive trading tools. Features include live rates, market analytics, and customizable notifications.

Impact highlights (my contribution):
• Optimized frequently refreshing screens to keep live updates smooth and responsive.
• Improved alert + notification UX and reliability for price monitoring.
• Enhanced stability with robust API error handling and defensive state management.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.adrobz.ceekay',
        ],
      ),

      PortfolioProject(
        imagePath: AppImages.ang,
        projectName: 'ANG',
        category: 'Precious Metals Trading Platform',
        description: '''
A trading platform for precious metals with live rates, market analytics, and trading capabilities for investors and traders. Features include real-time price updates, historical charts, and price alerts.

Impact highlights (my contribution):
• Improved runtime efficiency of market screens (charts/rates) for a smoother experience.
• Implemented and stabilized price alerts/notifications with clean user controls.
• Reduced production friction by fixing edge cases and strengthening network/state handling.
''',
        appLinks: [
          'https://play.google.com/store/apps/details?id=com.adrobz.ang',
        ],
      ),

      // Request More Projects Card
      PortfolioProject(
        imagePath: AppImages.education,
        projectName: 'See more?',
        description: '''
I have additional projects and work samples available. Please feel free to request more information during our conversation. I'd be happy to share more details about my experience and portfolio.
''',
        appLinks: null,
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
