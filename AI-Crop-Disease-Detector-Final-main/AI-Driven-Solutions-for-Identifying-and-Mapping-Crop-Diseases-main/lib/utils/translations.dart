import '../models/user_model.dart';

class Translations {
  static const Map<String, Map<String, String>> _translations = {
    'en': {
      'appTitle': 'Crop Disease Detector',
      'appSubtitle': 'Smart Crop Doctor – Detect & Protect',
      'hello': 'Hello',
      'monitorCrops': 'Monitor your crops today',
      'quickActions': 'Quick Actions',
      'uploadDiagnosis': 'Upload & Diagnosis',
      'viewReports': 'View Reports',
      'community': 'Community',
      'profile': 'Profile',
      'login': 'Login',
      'register': 'Register',
      'email': 'Email',
      'password': 'Password',
      'name': 'Name',
      'language': 'Language',
      'darkMode': 'Dark Mode',
      'settings': 'Settings',
      'logout': 'Logout',
      'english': 'English',
      'kiswahili': 'Kiswahili',
      'weatherToday': 'Weather Today',
      'humidity': 'Humidity',
      'rainfall': 'Rain',
      'refresh': 'Refresh',
      'uploadImage': 'Upload Image',
      'diagnoseDisease': 'Diagnose Disease',
      'diagnoseCrop': 'Diagnose Crop',
      'recentReports': 'Recent Reports',
      'communityResources': 'Community & Resources',
      'userProfile': 'User Profile',
      'changePassword': 'Change Password',
      'notifications': 'Notifications',
      'about': 'About',
      'home': 'Home',
      'reports': 'Reports',
      'overview': 'Overview',
      'totalScans': 'Total Scans',
      'healthy': 'Healthy',
      'critical': 'Critical',
      'viewAll': 'View All',
      'noReportsYet': 'No reports yet',
      'tapDiagnoseToStart': 'Tap the Diagnose button below to start.',
      'dailyTips': 'Daily Tips',
      'regularMonitoring': 'Regular Monitoring',
      'checkCropsDaily': 'Check crops daily for early signs.',
      'earlyDetectionTip': '💡 Tip: Early detection can save up to 70% of your crop yield.',
      'profileSettings': 'Profile & Settings',
      'editProfile': 'Edit Profile',
      'fullName': 'Full Name',
      'emailReadOnly': 'Email (Read-only)',
      'guest': 'Guest',
      'noEmail': 'No Email',
      'helpSupport': 'Help & Support',
      'howToUse': 'How to use',
      'howToUseContent': '1. Go to Home.\n2. Tap Diagnose.\n3. Take photo.\n4. Get results.',
      'faqs': 'FAQs',
      'faqsContent': 'Q: Offline mode?\nA: Coming soon.\n\nQ: Accuracy?\nA: 95%+ accuracy.',
      'logOut': 'Log Out',
      'logOutConfirm': 'Are you sure you want to log out?',
      'cancel': 'Cancel',
      'saveChanges': 'Save Changes',
      'profileUpdated': 'Profile updated successfully!',
      'selectLanguage': 'Select Language',
      'close': 'Close',
      'ok': 'OK',
      'noNewNotifications': 'No new notifications',
      'confidence': 'Confidence',
      'severity': 'Severity',
      'date': 'Date',
      'recommendedTreatment': 'Recommended Treatment',
      'shareReport': 'Share Report',
      'delete': 'Delete',
      'reportDeleted': 'Report deleted',
      'weatherUnavailable': 'Weather unavailable',
      'changePasswordMessage':
          'For security reasons, please Log Out and use the "Forgot Password" link on the login screen to reset your password via email.',
      'farmAdviceHeavyRain': 'Heavy rain expected — check drainage.',
      'farmAdviceHighHumidity': 'High humidity — watch for fungal disease.',
      'farmAdviceHotWeather': 'Hot weather — irrigate crops early morning.',
      'farmAdviceGoodConditions': 'Good farming conditions today.',
      'farmAdviceNormalConditions': 'Normal farming conditions.',
      'welcomeBack': 'Welcome Back',
      'loginSubtitle': 'Login to manage your crops',
      'emailAddress': 'Email Address',
      'pleaseEnterEmail': 'Please enter email',
      'enterValidEmail': 'Enter a valid email',
      'pleaseEnterPassword': 'Please enter password',
      'forgotPassword': 'Forgot Password?',
      'featureComingSoon': 'Feature coming soon!',
      'loginFailed': 'Login failed. Check email or password.',
      'noAccount': "Don't have an account?",
      'alreadyHaveAccount': 'Already have an account?',
      'createAccount': 'Create Account',
      'joinCommunity': 'Join our community of smart farmers',
      'pleaseEnterName': 'Please enter your name',
      'iAmA': 'I am a...',
      'confirmPassword': 'Confirm Password',
      'min6Chars': 'Min 6 characters required',
      'passwordsNoMatch': 'Passwords do not match',
      'registrationFailed': 'Registration failed. Email might be in use.',
      'resetPassword': 'Reset Password',
      'forgotPasswordTitle': 'Forgot your password?',
      'forgotPasswordSubtitle': 'Enter your email address and we will send you a link to reset your password.',
      'enterRegisteredEmail': 'Enter your registered email',
      'pleaseEnterYourEmail': 'Please enter your email',
      'sendResetLink': 'Send Reset Link',
      'emailSent': 'Email Sent',
      'resetEmailSent': 'We have sent a password reset link to {email}.\n\nCheck your inbox (and spam folder).',
      'errorSendingReset': 'Error sending reset email',
      'somethingWentWrong': 'Something went wrong. Please try again.',
      'identifyCropDisease': 'Identify Crop Disease',
      'uploadForDiagnosis': 'Upload image for diagnosis',
      'camera': 'Camera',
      'gallery': 'Gallery',
      'analyzeImage': 'Analyze Image',
      'chooseAnother': 'Choose another',
      'diagnosisComplete': '🌿 Diagnosis Complete',
      'diseaseLabel': 'Disease',
      'confidenceLabel': 'Confidence',
      'treatmentLabel': 'Treatment',
      'reportBtn': 'Report',
      'analyzeAnother': 'Analyze Another',
      'uncertainResult': 'Uncertain Result ({confidence}%).\nPlease retake the photo closer to the leaf.',
      'serverError': 'Server Error: {code}',
      'networkError': 'Network Error. Check your server connection.\nDetails: {details}',
      'error': 'Error',
      'reportGenerated': 'Report Generated!',
      'unknownCrop': 'Unknown Crop',
      'diseaseReports': 'Disease Reports',
      'downloadPdf': 'Download PDF',
      'newDiagnosis': 'New Diagnosis',
      'searchDiseases': 'Search diseases or crops...',
      'filterAll': 'All',
      'filterHigh': 'High',
      'filterModerate': 'Moderate',
      'filterLow': 'Low',
      'noReportsToDownload': 'No reports to download.',
      'noReportsFound': 'No reports found',
      'tryAdjustingSearch': 'Try adjusting your search or filter criteria',
      'startByUploading': 'Start by uploading an image to detect crop diseases',
      'uploadFirstImage': 'Upload First Image',
      'clearFilters': 'Clear Filters',
      'farmerCommunity': 'Farmer Community',
      'discussionForum': 'Discussion Forum',
      'resourcesTips': 'Resources & Tips',
      'askQuestion': 'Ask Question',
      'createPost': 'Create Post',
      'category': 'Category',
      'whatsOnMind': "What's on your mind?",
      'postBtn': 'Post',
      'postPublished': 'Post published!',
      'noPostsYet': 'No posts yet. Be the first!',
      'likes': 'Likes',
      'commentsLabel': 'Comments',
      'share': 'Share',
      'agriculturalTips': 'Agricultural Tips',
      'externalResources': 'External Resources',
      'couldNotLaunch': 'Could not launch {url}',
      'catQuestion': 'Question',
      'catSuccessStory': 'Success Story',
      'catMarket': 'Market',
      'catGeneral': 'General',
      'tipSoilHealth': 'Soil Health',
      'tipSoilHealthDesc': 'Test soil pH every 2 years.',
      'tipWatering': 'Watering',
      'tipWateringDesc': 'Drip irrigation saves 40% water.',
      'tipPestControl': 'Pest Control',
      'tipPestControlDesc': 'Use marigolds to repel nematodes.',
      'tipRotation': 'Rotation',
      'tipRotationDesc': 'Rotate Maize with Beans.',
      'linkMinistryAg': 'Ministry of Agriculture',
      'linkKalro': 'KALRO Research',
      'linkMarketPrices': 'Market Prices',
      'justNow': 'Just now',
      'daysAgo': '{n}d ago',
      'hoursAgo': '{n}h ago',
      'minutesAgo': '{n}m ago',
      'commentsTitle': 'Comments',
      'noCommentsYet': 'No comments yet. Be the first!',
      'writeComment': 'Write a comment...',
      'errorPostingComment': 'Error posting comment: {error}',
      'anonymous': 'Anonymous',
      'anonymousFarmer': 'Anonymous Farmer',
      'roleFarmer': 'Farmer',
      'roleExpert': 'Expert',
      'roleAdmin': 'Admin',
      'severityHigh': 'High',
      'severityModerate': 'Moderate',
      'severityLow': 'Low',
      'version': 'Version 1.0.0',
      'today': 'Today',
      'yesterday': 'Yesterday',
      'treatmentHealthy':
          "✅ Your crop looks healthy! Continue with regular monitoring.\n• Ensure adequate watering.\n• Keep weeds under control.\n• Maintain soil nutrition.",
      'treatmentDefault': 'Consult a local agricultural extension officer for specific advice on this condition.',
      'treatmentCashewAnthracnose':
          '1. Prune affected branches to improve airflow.\n2. Apply copper-based fungicides or Bordeaux mixture.\n3. Remove and burn infected plant debris.',
      'treatmentCashewGumosis':
          '1. Improve drainage in the field.\n2. Scrape off the gum and apply Bordeaux paste.\n3. Apply copper oxychloride to the affected area.',
      'treatmentCashewLeafMiner':
          '1. Encourage natural predators like weaver ants.\n2. Use sticky traps for adults.\n3. Apply neem oil or appropriate insecticides if infestation is high.',
      'treatmentCashewRedRust':
          '1. Prune overcrowded branches to reduce humidity.\n2. Apply Bordeaux mixture or copper oxychloride.\n3. Ensure proper spacing between trees.',
      'treatmentCassavaBlight':
          '1. Prune infected stems and burn them.\n2. Use resistant varieties.\n3. Sterilize farm tools to prevent spread.',
      'treatmentCassavaBrownSpot':
          '1. Improve soil fertility (potassium helps).\n2. Apply fungicides if severe.\n3. Ensure wider spacing for better aeration.',
      'treatmentCassavaGreenMite':
          '1. Introduce natural enemies (Typhlodromalus aripo).\n2. Spray water to dislodge mites.\n3. Use resistant varieties.',
      'treatmentCassavaMosaic':
          '1. Uproot (rogue) and burn infected plants immediately.\n2. Use only disease-free stem cuttings for planting.\n3. Control whiteflies (vectors) using traps.',
      'treatmentCornArmyworm':
          '1. Use pheromone traps to monitor.\n2. Apply Push-Pull technology.\n3. Spray neem oil or biological agents like Bt.',
      'treatmentCornGrasshopper':
          '1. Encourage natural predators (birds).\n2. Tilling soil destroys eggs.\n3. Use biological control agents like Metarhizium.',
      'treatmentCornLeafBeetle':
          '1. Remove weeds which serve as hosts.\n2. Handpick beetles in small plots.\n3. Use neem-based sprays.',
      'treatmentCornLeafBlight':
          '1. Plant resistant hybrids.\n2. Rotate with non-cereal crops.\n3. Apply fungicides like mancozeb early.',
      'treatmentCornLeafSpot':
          '1. Crop rotation is essential.\n2. Remove infected crop residues.\n3. Apply fungicides if economic threshold is reached.',
      'treatmentCornStreakVirus':
          '1. Plant resistant varieties (most effective).\n2. Control leafhoppers which spread the virus.\n3. Plant early in the season.',
      'treatmentTomatoLeafBlight':
          '1. Apply copper or mancozeb fungicides.\n2. Avoid overhead irrigation.\n3. Stake plants to keep leaves off the ground.',
      'treatmentTomatoLeafCurl':
          '1. Control whiteflies using yellow sticky traps.\n2. Remove infected plants immediately.\n3. Use virus-resistant varieties.',
      'treatmentTomatoSeptoria':
          '1. Remove lower infected leaves.\n2. Mulch soil to prevent spore splash.\n3. Apply fungicides (chlorothalonil).',
      'treatmentTomatoWilt':
          '1. No chemical cure exists; crop rotation is key (4+ years).\n2. Use resistant varieties (look for V on seed packets).\n3. Soil solarization can help reduce fungus.',
    },
    'sw': {
      'appTitle': 'Kigundua Magonjwa ya Mazao',
      'appSubtitle': 'Daktari wa Mazao – Gundua na Linda',
      'hello': 'Hujambo',
      'monitorCrops': 'Angalia mazao yako leo',
      'quickActions': 'Vitendo vya Haraka',
      'uploadDiagnosis': 'Pakia na Ugunduzi',
      'viewReports': 'Angalia Ripoti',
      'community': 'Jamii',
      'profile': 'Wasifu',
      'login': 'Ingia',
      'register': 'Jisajili',
      'email': 'Barua Pepe',
      'password': 'Nywila',
      'name': 'Jina',
      'language': 'Lugha',
      'darkMode': 'Hali ya Giza',
      'settings': 'Mipangilio',
      'logout': 'Toka',
      'english': 'Kiingereza',
      'kiswahili': 'Kiswahili',
      'weatherToday': 'Hali ya Hewa Leo',
      'humidity': 'Unyevu',
      'rainfall': 'Mvua',
      'refresh': 'Sasisha',
      'uploadImage': 'Pakia Picha',
      'diagnoseDisease': 'Gundua Ugonjwa',
      'diagnoseCrop': 'Gundua Mazao',
      'recentReports': 'Ripoti za Hivi Karibuni',
      'communityResources': 'Jamii na Rasilimali',
      'userProfile': 'Wasifu wa Mtumiaji',
      'changePassword': 'Badilisha Nywila',
      'notifications': 'Arifa',
      'about': 'Kuhusu',
      'home': 'Nyumbani',
      'reports': 'Ripoti',
      'overview': 'Muhtasari',
      'totalScans': 'Jumla ya Uchunguzi',
      'healthy': 'Afya',
      'critical': 'Hatari',
      'viewAll': 'Angalia Zote',
      'noReportsYet': 'Hakuna ripoti bado',
      'tapDiagnoseToStart': 'Bonyeza kitufe cha Gundua hapa chini kuanza.',
      'dailyTips': 'Vidokezo vya Kila Siku',
      'regularMonitoring': 'Ufuatiliaji wa Mara kwa Mara',
      'checkCropsDaily': 'Angalia mazao kila siku kwa dalili za mapema.',
      'earlyDetectionTip': '💡 Kidokezo: Ugunduzi wa mapema unaweza kuokoa hadi 70% ya mavuno yako.',
      'profileSettings': 'Wasifu na Mipangilio',
      'editProfile': 'Hariri Wasifu',
      'fullName': 'Jina Kamili',
      'emailReadOnly': 'Barua Pepe (Haiwezi kubadilishwa)',
      'guest': 'Mgeni',
      'noEmail': 'Hakuna Barua Pepe',
      'helpSupport': 'Msaada',
      'howToUse': 'Jinsi ya kutumia',
      'howToUseContent': '1. Nenda Nyumbani.\n2. Bonyeza Gundua.\n3. Piga picha.\n4. Pata matokeo.',
      'faqs': 'Maswali Yanayoulizwa Mara kwa Mara',
      'faqsContent': 'Sw: Hali ya nje ya mtandao?\nJ: Inakuja hivi karibuni.\n\nSw: Usahihi?\nJ: Usahihi wa zaidi ya 95%.',
      'logOut': 'Toka',
      'logOutConfirm': 'Una uhakika unataka kutoka?',
      'cancel': 'Ghairi',
      'saveChanges': 'Hifadhi Mabadiliko',
      'profileUpdated': 'Wasifu umesasishwa kikamilifu!',
      'selectLanguage': 'Chagua Lugha',
      'close': 'Funga',
      'ok': 'Sawa',
      'noNewNotifications': 'Hakuna arifa mpya',
      'confidence': 'Uhakika',
      'severity': 'Ukali',
      'date': 'Tarehe',
      'recommendedTreatment': 'Matibabu Yanayopendekezwa',
      'shareReport': 'Shiriki Ripoti',
      'delete': 'Futa',
      'reportDeleted': 'Ripoti imefutwa',
      'weatherUnavailable': 'Hali ya hewa haipatikani',
      'changePasswordMessage':
          'Kwa usalama, tafadhali Toka na utumie kiungo cha "Umesahau Nywila" kwenye skrini ya kuingia ili kubadilisha nywila kupitia barua pepe.',
      'farmAdviceHeavyRain': 'Mvua kubwa inatarajiwa — angalia mifereji ya maji.',
      'farmAdviceHighHumidity': 'Unyevu mkubwa — angalia magonjwa ya kuenea kwa kuvu.',
      'farmAdviceHotWeather': 'Hali ya joto — mwagilia mazao asubuhi na mapema.',
      'farmAdviceGoodConditions': 'Hali nzuri za kilimo leo.',
      'farmAdviceNormalConditions': 'Hali za kawaida za kilimo.',
      'welcomeBack': 'Karibu Tena',
      'loginSubtitle': 'Ingia ili kusimamia mazao yako',
      'emailAddress': 'Anwani ya Barua Pepe',
      'pleaseEnterEmail': 'Tafadhali ingiza barua pepe',
      'enterValidEmail': 'Ingiza barua pepe halali',
      'pleaseEnterPassword': 'Tafadhali ingiza nywila',
      'forgotPassword': 'Umesahau Nywila?',
      'featureComingSoon': 'Kipengele kinakuja hivi karibuni!',
      'loginFailed': 'Kuingia kumeshindwa. Angalia barua pepe au nywila.',
      'noAccount': 'Huna akaunti?',
      'alreadyHaveAccount': 'Tayari una akaunti?',
      'createAccount': 'Unda Akaunti',
      'joinCommunity': 'Jiunge na jamii yetu ya wakulima werevu',
      'pleaseEnterName': 'Tafadhali ingiza jina lako',
      'iAmA': 'Mimi ni...',
      'confirmPassword': 'Thibitisha Nywila',
      'min6Chars': 'Herufi 6 za chini zinahitajika',
      'passwordsNoMatch': 'Nywila hazilingani',
      'registrationFailed': 'Usajili umeshindwa. Barua pepe inaweza kuwa tayari inatumika.',
      'resetPassword': 'Weka Upya Nywila',
      'forgotPasswordTitle': 'Umesahau nywila yako?',
      'forgotPasswordSubtitle': 'Ingiza anwani yako ya barua pepe na tutakutumia kiungo cha kuweka upya nywila.',
      'enterRegisteredEmail': 'Ingiza barua pepe uliyosajiliwa nayo',
      'pleaseEnterYourEmail': 'Tafadhali ingiza barua pepe yako',
      'sendResetLink': 'Tuma Kiungo cha Kuweka Upya',
      'emailSent': 'Barua Pepe Imetumwa',
      'resetEmailSent': 'Tumetuma kiungo cha kuweka upya nywila kwa {email}.\n\nAngalia kikasha chako (na folda ya barua taka).',
      'errorSendingReset': 'Hitilafu katika kutuma barua pepe ya kuweka upya',
      'somethingWentWrong': 'Kitu kimekwenda vibaya. Tafadhali jaribu tena.',
      'identifyCropDisease': 'Tambua Ugonjwa wa Mazao',
      'uploadForDiagnosis': 'Pakia picha kwa ajili ya uchunguzi',
      'camera': 'Kamera',
      'gallery': 'Matunzio',
      'analyzeImage': 'Chambua Picha',
      'chooseAnother': 'Chagua nyingine',
      'diagnosisComplete': '🌿 Uchunguzi Umekamilika',
      'diseaseLabel': 'Ugonjwa',
      'confidenceLabel': 'Uhakika',
      'treatmentLabel': 'Matibabu',
      'reportBtn': 'Ripoti',
      'analyzeAnother': 'Chambua Nyingine',
      'uncertainResult': 'Matokeo hayajathibitishwa ({confidence}%).\nTafadhali piga picha tena karibu na jani.',
      'serverError': 'Hitilafu ya Seva: {code}',
      'networkError': 'Hitilafu ya Mtandao. Angalia muunganisho wa seva yako.\nMaelezo: {details}',
      'error': 'Hitilafu',
      'reportGenerated': 'Ripoti Imetengenezwa!',
      'unknownCrop': 'Mazao Yasiyojulikana',
      'diseaseReports': 'Ripoti za Magonjwa',
      'downloadPdf': 'Pakua PDF',
      'newDiagnosis': 'Uchunguzi Mpya',
      'searchDiseases': 'Tafuta magonjwa au mazao...',
      'filterAll': 'Zote',
      'filterHigh': 'Juu',
      'filterModerate': 'Wastani',
      'filterLow': 'Chini',
      'noReportsToDownload': 'Hakuna ripoti za kupakua.',
      'noReportsFound': 'Hakuna ripoti zilizopatikana',
      'tryAdjustingSearch': 'Jaribu kubadilisha utafutaji au vigezo vya kuchuja',
      'startByUploading': 'Anza kwa kupakia picha ili kutambua magonjwa ya mazao',
      'uploadFirstImage': 'Pakia Picha ya Kwanza',
      'clearFilters': 'Futa Vichujio',
      'farmerCommunity': 'Jamii ya Wakulima',
      'discussionForum': 'Jukwaa la Majadiliano',
      'resourcesTips': 'Rasilimali na Vidokezo',
      'askQuestion': 'Uliza Swali',
      'createPost': 'Unda Chapisho',
      'category': 'Kategoria',
      'whatsOnMind': 'Unawaza nini?',
      'postBtn': 'Chapisha',
      'postPublished': 'Chapisho limechapishwa!',
      'noPostsYet': 'Hakuna machapisho bado. Kuwa wa kwanza!',
      'likes': 'Pendeleo',
      'commentsLabel': 'Maoni',
      'share': 'Shiriki',
      'agriculturalTips': 'Vidokezo vya Kilimo',
      'externalResources': 'Rasilimali za Nje',
      'couldNotLaunch': 'Haikuweza kufungua {url}',
      'catQuestion': 'Swali',
      'catSuccessStory': 'Hadithi ya Mafanikio',
      'catMarket': 'Soko',
      'catGeneral': 'Jumla',
      'tipSoilHealth': 'Afya ya Udongo',
      'tipSoilHealthDesc': 'Pima pH ya udongo kila miaka 2.',
      'tipWatering': 'Kumwagilia',
      'tipWateringDesc': 'Umwagiliaji wa matone huokoa 40% ya maji.',
      'tipPestControl': 'Kudhibiti Wadudu',
      'tipPestControlDesc': 'Tumia marigold kuzuia nematode.',
      'tipRotation': 'Mzunguko wa Mazao',
      'tipRotationDesc': 'Zungusha Mahindi na Maharage.',
      'linkMinistryAg': 'Wizara ya Kilimo',
      'linkKalro': 'Utafiti wa KALRO',
      'linkMarketPrices': 'Bei za Soko',
      'justNow': 'Sasa hivi',
      'daysAgo': 'siku {n} zilizopita',
      'hoursAgo': 'saa {n} zilizopita',
      'minutesAgo': 'dakika {n} zilizopita',
      'commentsTitle': 'Maoni',
      'noCommentsYet': 'Hakuna maoni bado. Kuwa wa kwanza!',
      'writeComment': 'Andika maoni...',
      'errorPostingComment': 'Hitilafu katika kuchapisha maoni: {error}',
      'anonymous': 'Asiyejulikana',
      'anonymousFarmer': 'Mkulima Asiyejulikana',
      'roleFarmer': 'Mkulima',
      'roleExpert': 'Mtaalamu',
      'roleAdmin': 'Msimamizi',
      'severityHigh': 'Juu',
      'severityModerate': 'Wastani',
      'severityLow': 'Chini',
      'version': 'Toleo 1.0.0',
      'today': 'Leo',
      'yesterday': 'Jana',
      'treatmentHealthy':
          "✅ Mazao yako yanaonekana yenye afya! Endelea na ufuatiliaji wa kawaida.\n• Hakikisha umwagiliaji wa kutosha.\n• Dhibiti magugu.\n• Dumisha lishe ya udongo.",
      'treatmentDefault': 'Wasiliana na afisa wa kilimo wa eneo lako kwa ushauri maalum kuhusu hali hii.',
      'treatmentCashewAnthracnose':
          '1. Punguza matawi yaliyoathirika ili kuboresha mtiririko wa hewa.\n2. Tumia dawa za kuvu za shaba au mchanganyiko wa Bordeaux.\n3. Ondoa na choma mabaki ya mimea iliyoathirika.',
      'treatmentCashewGumosis':
          '1. Boresha mifereji ya maji shambani.\n2. Kwaruza gamu na paka paste ya Bordeaux.\n3. Tumia copper oxychloride kwenye eneo lililoathirika.',
      'treatmentCashewLeafMiner':
          '1. Hamasisha wadudu wanaokula wadudu wengine kama sisimizi wa kuweka mizizi.\n2. Tumia mitego ya kunata kwa wadudu wazima.\n3. Tumia mafuta ya neem au dawa za wadudu ikiwa uvamizi ni mkubwa.',
      'treatmentCashewRedRust':
          '1. Punguza matawi mengi ili kupunguza unyevu.\n2. Tumia mchanganyiko wa Bordeaux au copper oxychloride.\n3. Hakikisha nafasi ya kutosha kati ya miti.',
      'treatmentCassavaBlight':
          '1. Punguza mashina yaliyoathirika na uyachome.\n2. Tumia aina zenye ustahimilivu.\n3. Safisha zana za shamba ili kuzuia kuenea.',
      'treatmentCassavaBrownSpot':
          '1. Boresha rutuba ya udongo (potasiamu husaidia).\n2. Tumia dawa za kuvu ikiwa ni mbaya.\n3. Hakikisha nafasi pana kwa hewa bora.',
      'treatmentCassavaGreenMite':
          '1. Ingiza adui wa asili (Typhlodromalus aripo).\n2. Nyunyiza maji kuondoa viroo.\n3. Tumia aina zenye ustahimilivu.',
      'treatmentCassavaMosaic':
          '1. Ng\'oa na choma mimea iliyoathirika mara moja.\n2. Tumia makata ya mashina yasiyo na ugonjwa.\n3. Dhibiti nzi weupe (wahusika) kwa mitego.',
      'treatmentCornArmyworm':
          '1. Tumia mitego ya feromoni kufuatilia.\n2. Tumia teknolojia ya Push-Pull.\n3. Nyunyiza mafuta ya neem au wakala wa kibiolojia kama Bt.',
      'treatmentCornGrasshopper':
          '1. Hamasisha wadudu wanaokula wadudu wengine (ndege).\n2. Kulima udongo huharibu mayai.\n3. Tumia wakala wa kudhibiti kibiolojia kama Metarhizium.',
      'treatmentCornLeafBeetle':
          '1. Ondoa magugu yanayohudumia kama mwenyeji.\n2. Chukua wadudu kwa mkono katika mashamba madogo.\n3. Tumia dawa za neem.',
      'treatmentCornLeafBlight':
          '1. Panda aina zenye ustahimilivu.\n2. Zungusha mazao na yasiyo nafaka.\n3. Tumia dawa za kuvu kama mancozeb mapema.',
      'treatmentCornLeafSpot':
          '1. Mzunguko wa mazao ni muhimu.\n2. Ondoa mabaki ya mazao yaliyoathirika.\n3. Tumia dawa za kuvu ikiwa kiwango cha kiuchumi kimefikiwa.',
      'treatmentCornStreakVirus':
          '1. Panda aina zenye ustahimilivu (yenye ufanisi zaidi).\n2. Dhibiti wadudu wanaosambaza virusi.\n3. Panda mapema msimu.',
      'treatmentTomatoLeafBlight':
          '1. Tumia dawa za kuvu za shaba au mancozeb.\n2. Epuka umwagiliaji wa juu.\n3. Tegeme mimea ili majani yasiguse ardhi.',
      'treatmentTomatoLeafCurl':
          '1. Dhibiti nzi weupe kwa mitego ya manjano.\n2. Ondoa mimea iliyoathirika mara moja.\n3. Tumia aina zenye ustahimilivu wa virusi.',
      'treatmentTomatoSeptoria':
          '1. Ondoa majani ya chini yaliyoathirika.\n2. Funika udongo ili kuzuia kuenea kwa spora.\n3. Tumia dawa za kuvu (chlorothalonil).',
      'treatmentTomatoWilt':
          '1. Hakuna tiba ya kemikali; mzunguko wa mazao ni muhimu (miaka 4+).\n2. Tumia aina zenye ustahimilivu (tafuta V kwenye pakiti za mbegu).\n3. Kuota jua udongoni kunaweza kusaidia kupunguza kuvu.',
    },
  };

  static String get(String key, String language) {
    return _translations[language]?[key] ?? _translations['en']?[key] ?? key;
  }

  static String withParams(String key, String language, Map<String, String> params) {
    var text = get(key, language);
    params.forEach((param, value) {
      text = text.replaceAll('{$param}', value);
    });
    return text;
  }

  static List<String> getSupportedLanguages() => _translations.keys.toList();

  static String translateRole(UserRole role, String language) {
    switch (role) {
      case UserRole.farmer:
        return get('roleFarmer', language);
      case UserRole.expert:
        return get('roleExpert', language);
      case UserRole.admin:
        return get('roleAdmin', language);
    }
  }

  static String translateRoleName(String role, String language) {
    switch (role.toLowerCase()) {
      case 'farmer':
        return get('roleFarmer', language);
      case 'expert':
        return get('roleExpert', language);
      case 'admin':
        return get('roleAdmin', language);
      default:
        return get('roleFarmer', language);
    }
  }

  static String translateSeverity(String severity, String language) {
    switch (severity.toLowerCase()) {
      case 'high':
        return get('severityHigh', language);
      case 'moderate':
        return get('severityModerate', language);
      case 'low':
        return get('severityLow', language);
      default:
        return severity;
    }
  }

  static String translateCategory(String category, String language) {
    switch (category) {
      case 'Question':
        return get('catQuestion', language);
      case 'Success Story':
        return get('catSuccessStory', language);
      case 'Market':
        return get('catMarket', language);
      default:
        return get('catGeneral', language);
    }
  }

  static String timeAgo(DateTime timestamp, String language) {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inDays > 0) {
      return withParams('daysAgo', language, {'n': '${diff.inDays}'});
    }
    if (diff.inHours > 0) {
      return withParams('hoursAgo', language, {'n': '${diff.inHours}'});
    }
    if (diff.inMinutes > 0) {
      return withParams('minutesAgo', language, {'n': '${diff.inMinutes}'});
    }
    return get('justNow', language);
  }

  static String getTreatment(String rawDiseaseName, String language) {
    final name = rawDiseaseName.toLowerCase();

    if (name.contains('healthy')) return get('treatmentHealthy', language);

    if (name.contains('cashew')) {
      if (name.contains('anthracnose')) return get('treatmentCashewAnthracnose', language);
      if (name.contains('gumosis')) return get('treatmentCashewGumosis', language);
      if (name.contains('leaf_miner')) return get('treatmentCashewLeafMiner', language);
      if (name.contains('red_rust')) return get('treatmentCashewRedRust', language);
    }

    if (name.contains('cassava')) {
      if (name.contains('bacterial_blight')) return get('treatmentCassavaBlight', language);
      if (name.contains('brown_spot')) return get('treatmentCassavaBrownSpot', language);
      if (name.contains('green_mite')) return get('treatmentCassavaGreenMite', language);
      if (name.contains('mosaic')) return get('treatmentCassavaMosaic', language);
    }

    if (name.contains('corn') || name.contains('maize')) {
      if (name.contains('fall_armyworm')) return get('treatmentCornArmyworm', language);
      if (name.contains('grasshoper')) return get('treatmentCornGrasshopper', language);
      if (name.contains('leaf_beetle')) return get('treatmentCornLeafBeetle', language);
      if (name.contains('leaf_blight')) return get('treatmentCornLeafBlight', language);
      if (name.contains('leaf_spot')) return get('treatmentCornLeafSpot', language);
      if (name.contains('streak_virus')) return get('treatmentCornStreakVirus', language);
    }

    if (name.contains('tomato')) {
      if (name.contains('leaf_blight')) return get('treatmentTomatoLeafBlight', language);
      if (name.contains('leaf_curl')) return get('treatmentTomatoLeafCurl', language);
      if (name.contains('septoria')) return get('treatmentTomatoSeptoria', language);
      if (name.contains('verticulium') || name.contains('wilt')) {
        return get('treatmentTomatoWilt', language);
      }
    }

    return get('treatmentDefault', language);
  }
}
