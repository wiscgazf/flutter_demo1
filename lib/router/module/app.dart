import 'package:flutter/material.dart';
import 'package:flutter_demo1/demo/Demo2.dart';
import 'package:flutter_demo1/demo/Demo4.dart';
import 'package:flutter_demo1/demo/demo1.dart';
import 'package:flutter_demo1/pages/auth/login_page.dart';
import 'package:flutter_demo1/pages/auth/role_selection_page.dart';
import 'package:flutter_demo1/pages/auth/student_register_page.dart';
import 'package:flutter_demo1/pages/auth/teacher_register_page.dart';
import 'package:flutter_demo1/pages/community/error_book_page.dart';
import 'package:flutter_demo1/pages/community/knowledge_base_page.dart';
import 'package:flutter_demo1/pages/community/study_group_page.dart';
import 'package:flutter_demo1/pages/community/weekly_report_page.dart';
import 'package:flutter_demo1/pages/growth/free_trial_page.dart';
import 'package:flutter_demo1/pages/growth/invite_teacher_page.dart';
import 'package:flutter_demo1/pages/match/deposit_success_page.dart';
import 'package:flutter_demo1/pages/match/dispute_page.dart';
import 'package:flutter_demo1/pages/match/matching_algorithm_page.dart';
import 'package:flutter_demo1/pages/match/tail_payment_reminder_page.dart';
import 'package:flutter_demo1/pages/student/answer_view_page.dart';
import 'package:flutter_demo1/pages/student/call_page.dart';
import 'package:flutter_demo1/pages/student/emergency_hall_page.dart';
import 'package:flutter_demo1/pages/student/order_history_page.dart';
import 'package:flutter_demo1/pages/student/payment_review_page.dart';
import 'package:flutter_demo1/pages/student/publish_order_page.dart';
import 'package:flutter_demo1/pages/student/student_profile_page.dart';
import 'package:flutter_demo1/pages/student/waiting_page.dart';
import 'package:flutter_demo1/pages/teacher/answer_question_page.dart';
import 'package:flutter_demo1/pages/teacher/appeal_page.dart';
import 'package:flutter_demo1/pages/teacher/edit_profile_page.dart';
import 'package:flutter_demo1/pages/teacher/rating_board_page.dart';
import 'package:flutter_demo1/pages/teacher/teacher_profile_page.dart';
import 'package:flutter_demo1/pages/teacher/teacher_workspace_page.dart';
import 'package:flutter_demo1/pages/teacher/withdraw_page.dart';
import 'package:go_router/go_router.dart';
import 'package:swipeable_page_route/swipeable_page_route.dart';

class AppRouter {
  static SwipeablePage _swipeablePage(
    Widget child, {
    bool canOnlySwipeFromEdge = true,
  }) {
    return SwipeablePage(
      canOnlySwipeFromEdge: canOnlySwipeFromEdge,
      builder: (_) => child,
    );
  }

  // 不可滑回的页面(作为首页栈底，防止回退到登录页)
  static SwipeablePage _rootPage(Widget child) {
    return SwipeablePage(canOnlySwipeFromEdge: false, builder: (_) => child);
  }

  // 登录页 = 启动入口
  static final GoRoute _login = GoRoute(
    path: '/login',
    name: 'Login',
    pageBuilder: (context, state) => _swipeablePage(const LoginPage()),
  );

  // 首页 = 急诊大厅 (go_router 默认页面，不用 SwipeablePage)
  static final GoRoute _home = GoRoute(
    path: '/home',
    name: 'Home',
    builder: (context, state) => const EmergencyHallPage(),
  );

  // ==================== 一、用户体系 ====================
  static final GoRoute _roleSelection = GoRoute(
    path: '/auth/role-selection',
    name: 'RoleSelection',
    pageBuilder: (context, state) => _swipeablePage(const RoleSelectionPage()),
  );

  static final GoRoute _studentRegister = GoRoute(
    path: '/student/register',
    name: 'StudentRegister',
    pageBuilder: (context, state) =>
        _swipeablePage(const StudentRegisterPage()),
  );

  static final GoRoute _teacherRegister = GoRoute(
    path: '/teacher/register',
    name: 'TeacherRegister',
    pageBuilder: (context, state) =>
        _swipeablePage(const TeacherRegisterPage()),
  );

  static final GoRoute _teacherProfile = GoRoute(
    path: '/teacher/profile',
    name: 'TeacherProfile',
    pageBuilder: (context, state) => _swipeablePage(const TeacherProfilePage()),
  );

  static final GoRoute _studentProfile = GoRoute(
    path: '/student/profile',
    name: 'StudentProfile',
    pageBuilder: (context, state) => _swipeablePage(const StudentProfilePage()),
  );

  // ==================== 二、学生端 ====================
  static final GoRoute _publishOrder = GoRoute(
    path: '/student/publish',
    name: 'PublishOrder',
    pageBuilder: (context, state) => _swipeablePage(const PublishOrderPage()),
  );

  static final GoRoute _waiting = GoRoute(
    path: '/student/waiting',
    name: 'Waiting',
    pageBuilder: (context, state) => _swipeablePage(const WaitingPage()),
  );

  static final GoRoute _answerView = GoRoute(
    path: '/student/answer-view',
    name: 'AnswerView',
    pageBuilder: (context, state) => _swipeablePage(const AnswerViewPage()),
  );

  static final GoRoute _call = GoRoute(
    path: '/student/call',
    name: 'Call',
    pageBuilder: (context, state) =>
        _swipeablePage(const CallPage(), canOnlySwipeFromEdge: false),
  );

  static final GoRoute _paymentReview = GoRoute(
    path: '/student/payment-review',
    name: 'PaymentReview',
    pageBuilder: (context, state) => _swipeablePage(const PaymentReviewPage()),
  );

  static final GoRoute _orderHistory = GoRoute(
    path: '/student/order-history',
    name: 'OrderHistory',
    pageBuilder: (context, state) => _swipeablePage(const OrderHistoryPage()),
  );

  // ==================== 三、老师端 ====================
  // 老师工作台 (go_router 默认页面，不用 SwipeablePage)
  static final GoRoute _teacherWorkspace = GoRoute(
    path: '/teacher/workspace',
    name: 'TeacherWorkspace',
    builder: (context, state) => const TeacherWorkspacePage(),
  );

  static final GoRoute _answerQuestion = GoRoute(
    path: '/teacher/answer',
    name: 'AnswerQuestion',
    pageBuilder: (context, state) => _swipeablePage(const AnswerQuestionPage()),
  );

  static final GoRoute _ratingBoard = GoRoute(
    path: '/teacher/rating-board',
    name: 'RatingBoard',
    pageBuilder: (context, state) => _swipeablePage(const RatingBoardPage()),
  );

  static final GoRoute _withdraw = GoRoute(
    path: '/teacher/withdraw',
    name: 'Withdraw',
    pageBuilder: (context, state) => _swipeablePage(const WithdrawPage()),
  );

  static final GoRoute _appeal = GoRoute(
    path: '/teacher/appeal',
    name: 'Appeal',
    pageBuilder: (context, state) => _swipeablePage(const AppealPage()),
  );

  static final GoRoute _editProfile = GoRoute(
    path: '/teacher/edit-profile',
    name: 'EditProfile',
    pageBuilder: (context, state) => _swipeablePage(const EditProfilePage()),
  );

  // ==================== 四、匹配与交付 ====================
  static final GoRoute _matchingAlgorithm = GoRoute(
    path: '/match/algorithm',
    name: 'MatchingAlgorithm',
    pageBuilder: (context, state) =>
        _swipeablePage(const MatchingAlgorithmPage()),
  );

  static final GoRoute _depositSuccess = GoRoute(
    path: '/match/deposit-success',
    name: 'DepositSuccess',
    pageBuilder: (context, state) => _swipeablePage(const DepositSuccessPage()),
  );

  static final GoRoute _tailReminder = GoRoute(
    path: '/match/tail-reminder',
    name: 'TailReminder',
    pageBuilder: (context, state) =>
        _swipeablePage(const TailPaymentReminderPage()),
  );

  static final GoRoute _dispute = GoRoute(
    path: '/match/dispute',
    name: 'Dispute',
    pageBuilder: (context, state) => _swipeablePage(const DisputePage()),
  );

  // ==================== 五、沉淀与复购 ====================
  static final GoRoute _knowledgeBase = GoRoute(
    path: '/community/knowledge-base',
    name: 'KnowledgeBase',
    pageBuilder: (context, state) => _swipeablePage(const KnowledgeBasePage()),
  );

  static final GoRoute _weeklyReport = GoRoute(
    path: '/community/weekly-report',
    name: 'WeeklyReport',
    pageBuilder: (context, state) => _swipeablePage(const WeeklyReportPage()),
  );

  static final GoRoute _studyGroup = GoRoute(
    path: '/community/study-group',
    name: 'StudyGroup',
    pageBuilder: (context, state) => _swipeablePage(const StudyGroupPage()),
  );

  static final GoRoute _errorBook = GoRoute(
    path: '/community/error-book',
    name: 'ErrorBook',
    pageBuilder: (context, state) => _swipeablePage(const ErrorBookPage()),
  );

  // ==================== 六、冷启动与增长 ====================
  static final GoRoute _inviteTeacher = GoRoute(
    path: '/growth/invite-teacher',
    name: 'InviteTeacher',
    pageBuilder: (context, state) => _swipeablePage(const InviteTeacherPage()),
  );

  static final GoRoute _freeTrial = GoRoute(
    path: '/free-trial',
    name: 'FreeTrial',
    pageBuilder: (context, state) => _swipeablePage(const FreeTrialPage()),
  );

  static final GoRoute _demo = GoRoute(
    path: '/demo',
    name: 'Demo',
    pageBuilder: (context, state) => _swipeablePage(const Demo1Page()),
  );

  static final GoRoute _demo1 = GoRoute(
    path: '/demo1',
    name: 'Demo1',
    pageBuilder: (context, state) => _swipeablePage(const Demo2Page()),
  );
  static final GoRoute _demo4 = GoRoute(
    path: '/demo4',
    name: 'Demo4',
    pageBuilder: (context, state) => _swipeablePage(const Demo4Page()),
  );

  static List<GoRoute> get routes => [
    _login,
    _home,
    _demo,
    _demo1,
    _demo4,
    _roleSelection,
    _studentRegister,
    _teacherRegister,
    _teacherProfile,
    _studentProfile,
    _publishOrder,
    _waiting,
    _answerView,
    _call,
    _paymentReview,
    _orderHistory,
    _teacherWorkspace,
    _answerQuestion,
    _ratingBoard,
    _withdraw,
    _appeal,
    _editProfile,
    _matchingAlgorithm,
    _depositSuccess,
    _tailReminder,
    _dispute,
    _knowledgeBase,
    _weeklyReport,
    _studyGroup,
    _errorBook,
    _inviteTeacher,
    _freeTrial,
  ];
}
