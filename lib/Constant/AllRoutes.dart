// ignore_for_file: prefer_const_constructors

import 'package:clubapp/Pages/Books/Screens/BooksPage.dart';
import 'package:clubapp/Pages/DesignationAndMeetings/widgets/NewMeetingPage.dart';
import 'package:clubapp/Pages/Donations/Screens/DonationsPage.dart';
import 'package:clubapp/Pages/Event/Screens/NewEventPage.dart';
import 'package:clubapp/Pages/Meetings/Screens/MeetingsPage.dart';
import 'package:clubapp/Pages/Members/screen/Members.dart';
import 'package:clubapp/Pages/NewFundRaising/New%20Fund%20Screen/TabFundRaising.dart';
import 'package:clubapp/Pages/PostingPages/PendingApprovals/screen/NewPendingApporval.dart';
import 'package:clubapp/Pages/PostingPages/ProjectCreation/Screen/ProjectCreation.dart';
import 'package:clubapp/Pages/Projects/Screens/ProjectScreen.dart';
import 'package:clubapp/Pages/Projects/Screens/ProjectsDetails.dart';
import 'package:clubapp/Pages/Receipt/Screens/TabReceipt.dart';
import 'package:clubapp/Pages/Rules/Screens/CreateRules.dart';
import 'package:clubapp/Pages/Rules/Screens/RulesPage.dart';
import 'package:clubapp/Pages/SocialMedia/Screen/SocialMedia.dart';
import 'package:clubapp/Pages/Splash/Screens/SlpashPage.dart';
import 'package:clubapp/Pages/Subscription/Screens/SubscriptionPage.dart';
import 'package:clubapp/Pages/SubscriptionSetup/Screen/TabSubs.dart';
import 'package:clubapp/Pages/Voucher/Screens/VoucherScreen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import '../Pages/Admin/Screen/AdminPage.dart';
import '../Pages/Dashboard/Screens/NewDash.dart';
import '../Pages/DesignationAndMeetings/widgets/NewDesignationPage.dart';
import '../Pages/DesignationAndMeetings/Screen/TabDesigAMeetingPage.dart';
import '../Pages/Login/Screens/LoginPage.dart';
import '../Pages/MeetingTypeByDesignation/Screens/MeetingTBDesig.dart';
import '../Pages/MemberEditPageSA/Screen/NewMemberEditPage.dart';
import '../Pages/NewRegistration/screens/NewRegisterScreen.dart';
import '../Pages/Notifications/Screen/NotificationsScreen.dart';
import '../Pages/PanSetUp/Screen/PanSetup.dart';
import '../Pages/PostingPages/BookCreation/Screen/BookCreation.dart';
import '../Pages/PostingPages/EventCreation/Screen/EventCreation.dart';
import '../Pages/PostingPages/FundCreation/Screen/FundCreation.dart';
import '../Pages/PostingPages/MeetingCreation/Screen/MeetingCreation.dart';
import '../Pages/Projects/Screens/comments_page.dart';
import 'RoutesNames.dart';

class Routes {
  static List<GetPage> allRoutes = [
    GetPage<dynamic>(
        name: RoutesName.login,
        page: () => LoginPage(),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),
    GetPage<dynamic>(
        name: RoutesName.splash,
        page: () => SplashPage(),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.dashboard,
        page: () => NewDash(),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.projects,
        page: () => ProjectsPage2(),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.comments,
        page: () => CommentsPage(),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

  GetPage<dynamic>(
        name: RoutesName.projectsDetails,
        page: () => ProjectDetailsPage(),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.newRegisterPage,
        page: () => NewRegisterPage(
              titles: 'New Registration',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.members,
        page: () => Members(
              titles: 'Members',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.books,
        page: () => BookPage(
              titles: 'Books',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.events,
        page: () => TabEvent// EventsPage
        (
              titles: 'Events',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.meetings,
        page: () => MeetingsPage(
              titles: 'Meetings',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.fundRaising,
        page: () => TabfundPage(titles: 'Fund Raising'),
        // NewFundRList(
        //       titles: 'Fund Raising',
        //     ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.voucher,
        page: () => VoucherPage(
              titles: 'Voucher',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.receipt,
        page: () => //ReceiptPage
        TabReceiptScreen
        (
              titles: 'Receipt',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.subscription,
        page: () => SubscriptionPage(
              titles: 'Subscription',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.admin,
        page: () => AdminPage(
              titles: 'Admin',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.bookcreation,
        page: () => Bookcreations(
              titles: 'New Book', 
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.eventcreation,
        page: () => Eventcreations(
              titles: 'New Upcoming Event',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.projectcreation,
        page: () => Projectcreations(
              titles: 'New Project',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.meetingcreation,
        page: () => Meetingcreations(
              titles: 'New Meeting',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.fundRaisingcreation,
        page: () => Fundcreations(
              titles: 'New Fundraising Project',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.pendingApproval,
        page: () => PendingRecjAproval(titles: 'Pending approvals'),
        //PendingApprovals(titles: 'Pending approvals',),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    //      PendingApprovals

    // ? member edit page

    GetPage<dynamic>(
        name: RoutesName.memberEditPage,
        page: () => NewMemberEditPageSA(
        //MemberEditPage(
              titles: 'Member Designation Mapping',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.paymentPage,
        page: () => TabSubsScreen(titles: "Subscription Set up"),
        // SubscriptionSetup(
        //       titles: 'Subscription Setup',
        //     ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    //
    //
    GetPage<dynamic>(
        name: RoutesName.notifications,
        page: () => NotificationsScreen(
              title: 'Notifications',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.designationSetup,
        page: () => TabDesignMeetingPage(
        //DesignationsPage(
             titles: 'Designations',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.addDesignation,
        page: () => NewDesignationPage(
              title: 'Designations',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.addMeetings,
        page: () => NewMeetingsPage(
              title: 'Meetings',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),    

    GetPage<dynamic>(
        name: RoutesName.meetingtypeSetup,
        page: () => MeetingTBPage(
              title: 'Meeting type',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    GetPage<dynamic>(
        name: RoutesName.panSetup,
        page: () => PanSetupPage(
              title: 'Pan Set up',
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

    // GetPage<dynamic>(
    //     name: RoutesName.payment,
    //     page: () => PaymentScreen(
    //           titles: 'Payment',
    //         ),
    //     transition: Transition.leftToRight,
    //     transitionDuration: Duration(milliseconds: 300)),    

     GetPage<dynamic>(
        name: RoutesName.donations,
        page: () => DonationsPage(),
        parameters: {"data":"", "dara":""},
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),

     GetPage<dynamic>(
        name: RoutesName.rulescreation,
        page: () => RulesCreation(
              titles: 'New Rules', 
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)), 

        GetPage<dynamic>(
        name: RoutesName.rules,
        page: () => RulesPage(
              titles: 'Rules', 
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),


// socialmedia


      GetPage<dynamic>(
        name: RoutesName.socialmedia,
        page: () => SocialMediaPage(
              title: 'socialmedia'
            ),
        transition: Transition.leftToRight,
        transitionDuration: Duration(milliseconds: 300)),
  ];
}
//pda opda