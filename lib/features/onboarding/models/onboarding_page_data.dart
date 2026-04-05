class OnboardingPageData {
  final String illustrationAsset;
  final String title;
  final String body;
  final String buttonLabel;

  const OnboardingPageData({
    required this.illustrationAsset,
    required this.title,
    required this.body,
    this.buttonLabel = 'NEXT',
  });
}

const kOnboardingPages = [
  OnboardingPageData(
    illustrationAsset: 'assets/images/intro1.png',
    title: 'PASTE YOUR CONVERSATION',
    body: 'COPY ANY MESSAGE OR CHAT AND\nLET BAZINGA TAKE A LOOK.',
  ),
  OnboardingPageData(
    illustrationAsset: 'assets/images/intro2.png',
    title: 'WE ANALYZE THE MEANING',
    body: 'BAZINGA LOOKS AT PHRASING, TONE,\nAND CONTEXT TO DETECT\nPOSSIBLE SARCASM.',
  ),
  OnboardingPageData(
    illustrationAsset: 'assets/images/intro3.png',
    title: "SEE WHAT'S REALLY MEANT",
    body: 'GET A SARCASM PROBABILITY AND A\nCLEAR EXPLANATION SO YOU\nUNDERSTAND THE MESSAGE BETTER.',
    buttonLabel: 'GET STARTED',
  ),
];
