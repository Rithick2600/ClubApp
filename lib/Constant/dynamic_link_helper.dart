import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../Pages/NewFundRaising/New Fund Screen/TabFundRaising.dart';

class DynamicLinkHelper {
  FirebaseDynamicLinks dynamicLinks = FirebaseDynamicLinks.instance;
  Future<void> initDynamicLinks(
      Function(PendingDynamicLinkData openLink) dataObj) async {
    dynamicLinks.onLink.listen((dynamicLinkData) {
      dataObj(dynamicLinkData);
    }).onError((error) {
      print('onLink error');
      print(error.message);
    });
  }

  Future<String> createDYLinkFundTrnsPage(String fundId) async {
    final DynamicLinkParameters parameters = DynamicLinkParameters(
      uriPrefix: 'https://innerwheel.page.link',
      link: Uri.parse("https://innerwheel.page.link/donation?fundId=$fundId"),
      androidParameters: const AndroidParameters(
        packageName: 'com.InnerWheel.clubapp',
        minimumVersion: 1,
      ),
      iosParameters: const IOSParameters(
        bundleId: 'com.InnerWheel.clubapp',
        minimumVersion: '1',
      ),
    );

    Uri url;

    final ShortDynamicLink shortLink =
        await dynamicLinks.buildShortLink(parameters);
    url = shortLink.shortUrl;

    return url.toString();
    // Share.share(url.toString());
  }

  void iniNavigateLink() async {
    final PendingDynamicLinkData? initialLink2 =
        await FirebaseDynamicLinks.instance.getInitialLink();

    // final instanceLink = await FirebaseDynamicLinks.instance.getInitialLink();
    print("refLink2:" + initialLink2.toString());

    if (initialLink2 != null) {
      final Uri refeLink = initialLink2.link;
      print("refLink:" + initialLink2.link.toString());
    }
  }

  static Future<void> receiveFundIdLink(BuildContext context) async {
    String fundId = '';
    FirebaseDynamicLinks.instance.onLink.listen((event) async {
      Get.toNamed(RoutesName.dashboard);

      print("event::" + event.toString());
      if (event.link.toString().contains('donation')) {
        print("event2::" + event.link.toString());
        print("event3::" + event.link.queryParameters['fundId'].toString());

        fundId = event.link.queryParameters['fundId'].toString();
        TabfundPageState.linkFundid = fundId;
        // await context.read   <FunRsPCont>().restetAll();
        // if (fundId != '') {

        //   await Future.delayed(Duration(seconds: 2));
        //   FundByPidm? post =
        //       await context.read<FunRsPCont>().getListDetails(fundId);
        //   if (post != null) {
        //     context
        //         .read<FunRsPCont>()
        //         .gotoFPDetailsPage(post, post.isActive)
        //         ;
        //   }
        // }
        Get.toNamed(RoutesName.fundRaising);
      }
    });
  }
}
