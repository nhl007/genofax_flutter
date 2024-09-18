class OnBoardingContent {
  String image;
  String title;
  String description;

  OnBoardingContent(
      {required this.image, required this.title, required this.description});
}

List<OnBoardingContent> contents = [
  OnBoardingContent(
    title: 'Know Your Gut Status',
    image: 'assets/images/image_slider_1.png',
    description: "Using Genome Sciences and Artificial Intelligence",
  ),
  /*OnBoardingContent(
    title: 'Personalised Gut Status Scores',
    image: 'assets/images/image_slider_2.png',
    description: "Using Genome Sciences and Artificial Intelligence",
  ),
  OnBoardingContent(
    title: 'Filling the Gut for Better Health',
    image: 'assets/images/image_slider_3.png',
    description:
        "Recommendations for personalized probiotics and prebiotics based on your unique requirements",
  ),*/
];
