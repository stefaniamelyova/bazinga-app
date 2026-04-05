enum OnboardingIllustration { paste, analyze, reveal }

class OnboardingPageData {
  final OnboardingIllustration illustration;
  final String title;
  final String body;
  final String buttonLabel;

  const OnboardingPageData({
    required this.illustration,
    required this.title,
    required this.body,
    this.buttonLabel = 'NEXT',
  });
}

const kOnboardingPages = [
  OnboardingPageData(
    illustration: OnboardingIllustration.paste,
    title: 'PASTE YOUR CONVERSATION',
    body: 'COPY ANY MESSAGE OR CHAT AND\nLET BAZINGA TAKE A LOOK.',
  ),
  OnboardingPageData(
    illustration: OnboardingIllustration.analyze,
    title: 'WE ANALYZE THE MEANING',
    body: 'BAZINGA LOOKS AT PHRASING, TONE,\nAND CONTEXT TO DETECT\nPOSSIBLE SARCASM.',
  ),
  OnboardingPageData(
    illustration: OnboardingIllustration.reveal,
    title: "SEE WHAT'S REALLY MEANT",
    body: 'GET A SARCASM PROBABILITY AND A\nCLEAR EXPLANATION SO YOU\nUNDERSTAND THE MESSAGE BETTER.',
    buttonLabel: 'GET STARTED',
  ),
];
