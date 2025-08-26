import 'package:meridian/utils/imports.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meridian',
      theme: AppTheme().themeData(context),
      home: const PrivacyPolicyScreen(),
    );
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeBackGroundWidget(
      formChild: SingleChildScrollView(
        child: Card(
          child: Padding(
            padding: 20.padAll,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Privacy Policy',
                  style: context.style24W700.copyWith(
                    color: AppColors.secondaryColor,
                  ),
                ),
                heading(context, 'Who we are'),
                descriptionText(
                  context,
                  'Our website address is: http://tawakalsolutions.com/',
                ),
                heading(context, 'Comments'),
                descriptionText(
                  context,
                  'When visitors leave comments on the site we collect the data shown in the comments form, and also the visitor’s IP address and browser user agent string to help spam detection.An anonymized string created from your email address (also called a hash) may be provided to the Gravatar service to see if you are using it. The Gravatar service privacy policy is available here: https://automattic.com/privacy/. After approval of your comment, your profile picture is visible to the public in the context of your comment.',
                ),
                heading(context, 'Media'),
                descriptionText(
                  context,
                  'If you upload images to the website, you should avoid uploading images with embedded location data (EXIF GPS) included. Visitors to the website can download and extract any location data from images on the website.',
                ),
                heading(context, 'Cookies'),
                descriptionText(
                  context,
                  'If you leave a comment on our site you may opt-in to saving your name, email address and website in cookies. These are for your convenience so that you do not have to fill in your details again when you leave another comment. These cookies will last for one year.If you visit our login page, we will set a temporary cookie to determine if your browser accepts cookies. This cookie contains no personal data and is discarded when you close your browser.When you log in, we will also set up several cookies to save your login information and your screen display choices. Login cookies last for two days, and screen options cookies last for a year.\nIf you select “Remember Me”, your login will persist for two weeks. If you log out of your account, the login cookies will be removed.If you edit or publish an article, an additional cookie will be saved in your browser. This cookie includes no personal data and simply indicates the post ID of the article you just edited. It expires after 1 day.',
                ),
                heading(context, 'Embedded content from other websites'),
                descriptionText(
                  context,
                  'Articles on this site may include embedded content (e.g. videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.',
                ),
                heading(context, 'Who we share your data with'),
                descriptionText(
                  context,
                  'If you request a password reset, your IP address will be included in the reset email.',
                ),
                heading(context, 'How long we retain your data'),
                descriptionText(
                  context,
                  ' If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.',
                ),
                heading(context, 'What rights you have over your data'),
                descriptionText(
                  context,
                  'If you have an account on this site, or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.',
                ),
                heading(context, 'Where your data is sent'),
                descriptionText(
                  context,
                  'Visitor comments may be checked through an automated spam detection service.',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Text descriptionText(BuildContext context, String txt) {
    return Text(txt, textAlign: TextAlign.justify, style: context.style16W500);
  }

  Padding heading(BuildContext context, String txt) => Padding(
    padding: 12.padY,
    child: Text(txt, style: context.style20W700),
  );
}
