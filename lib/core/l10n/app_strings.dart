import 'package:flutter/material.dart';
import 'package:birrly_domain/birrly_domain.dart';

class AppLocaleScope extends InheritedWidget {
  const AppLocaleScope({
    super.key,
    required this.strings,
    required super.child,
  });

  final AppStrings strings;

  static AppStrings of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppLocaleScope>();
    return scope?.strings ?? const AppStrings('en');
  }

  @override
  bool updateShouldNotify(AppLocaleScope oldWidget) =>
      oldWidget.strings.lang != strings.lang;
}

extension BirrlyL10n on BuildContext {
  AppStrings get tr => AppLocaleScope.of(this);
}

class AppStrings {
  const AppStrings(this.lang);

  final String lang; // 'en' | 'am'
  bool get isAm => lang == 'am';

  // Currency & Numbers
  String get currency => isAm ? 'ብር' : 'ETB';
  String money(double v, [int decimals = 2]) =>
      isAm ? '${fmt(v, decimals)} $currency' : '$currency ${fmt(v, decimals)}';
  String moneyMasked(double v, bool hidden, [int decimals = 2]) =>
      hidden ? (isAm ? '**** $currency' : '$currency ****') : money(v, decimals);

  // Month names & date formatting (Ethiopian Calendar for Amharic)
  String monthName(DateTime d) {
    if (!isAm) return kMonths[d.month - 1];
    final et = EtDate.fromGregorian(d);
    return kEtMonthsAm[et.month - 1];
  }

  String formatDayMonth(DateTime d) {
    if (!isAm) return '${d.day} ${kMonths[d.month - 1]}';
    final et = EtDate.fromGregorian(d);
    return '${kEtMonthsAm[et.month - 1]} ${et.day}';
  }

  String formatMonthYear(DateTime d) {
    if (!isAm) return '${kMonths[d.month - 1]} ${d.year}';
    final et = EtDate.fromGregorian(d);
    return '${kEtMonthsAm[et.month - 1]} ${et.year}';
  }

  String formatDate(String iso) {
    final d = DateTime.parse(iso).toLocal();
    if (!isAm) return '${d.day} ${kMonths[d.month - 1]} ${d.year}';
    final et = EtDate.fromGregorian(d);
    return '${kEtMonthsAm[et.month - 1]} ${et.day} ${et.year}';
  }

  // Category labels
  String catLabel(String key) {
    if (!isAm) {
      switch (key) {
        case 'income': return 'Income';
        case 'transfer': return 'Transfer';
        case 'transfer_own': return 'Own Transfer';
        case 'telecom': return 'Telecom';
        case 'food': return 'Food';
        case 'transport': return 'Transport';
        case 'shopping': return 'Shopping';
        case 'bills': return 'Bills';
        case 'health': return 'Health';
        default: return 'Other';
      }
    }
    switch (key) {
      case 'income': return 'ገቢ';
      case 'transfer': return 'ዝውውር';
      case 'transfer_own': return 'የራስ ዝውውር';
      case 'telecom': return 'ቴሌኮም';
      case 'food': return 'ምግብ';
      case 'transport': return 'ትራንስፖርት';
      case 'shopping': return 'ግብይት';
      case 'bills': return 'ክፍያዎች';
      case 'health': return 'ጤና';
      default: return 'ሌላ';
    }
  }

  // Bottom Navigation Bar
  String get navHome => isAm ? 'መነሻ' : 'Home';
  String get navActivity => isAm ? 'ግብይት' : 'Activity';
  String get navGoals => isAm ? 'ግቦች' : 'Goals';
  String get navInsights => isAm ? 'ትንታኔ' : 'Insights';

  // Common Buttons & Dialogs
  String get back => isAm ? 'ተመለስ' : 'Back';
  String get settings => isAm ? 'ቅንብሮች' : 'Settings';
  String get cancel => isAm ? 'ተወው' : 'Cancel';
  String get save => isAm ? 'አስቀምጥ' : 'Save';
  String get delete => isAm ? 'አጥፋ' : 'Delete';
  String get edit => isAm ? 'አስተካክል' : 'Edit';
  String get close => isAm ? 'ዝጋ' : 'Close';
  String get add => isAm ? 'ጨምር' : 'Add';
  String get done => isAm ? 'ተጠናቋል' : 'Done';
  String get next => isAm ? 'ቀጥል' : 'Continue';
  String get saveChanges => isAm ? 'ለውጦችን አስቀምጥ' : 'Save Changes';
  String get accountLabel => isAm ? 'አካውንት' : 'Account';
  String get themeLightLabel => isAm ? 'ብርሃን' : 'Light';
  String get themeSystemLabel => isAm ? 'ሲስተም' : 'System';
  String get themeDarkLabel => isAm ? 'ጨለማ' : 'Dark';
  String get appearanceLabel => isAm ? 'ገጽታ' : 'Appearance';
  String get retryLabel => isAm ? 'እንደገና ሞክር' : 'Retry';

  // Onboarding Flow (Step 1 Language -> Step 2 SMS -> Step 3 Instruction)
  String stepProgress(int step, int total) => isAm ? 'ደረጃ $step ከ $total' : 'Step $step of $total';
  String get onboardingChooseLangTitle => isAm ? 'ቋንቋዎን ይምረጡ' : 'Choose your language';
  String get onboardingChooseLangSub => isAm
      ? 'መተግበሪያው እና መመሪያው በመረጡት ቋንቋ ይታያሉ። ከ Settings መቀየር ይችላሉ።'
      : 'Birrly and its guide will use your chosen language. You can change it later in Settings.';
  String get onboardingSmsTitle => isAm ? 'የባንክ SMS ፍቃድ' : 'Allow Bank SMS Access';
  String get onboardingSmsBody => isAm
      ? 'Birrly የባንክ እና የቴሌብር የገንዘብ መልዕክቶችን ከስልክዎ ላይ ከመስመር ውጭ ያነባል። የ OTP እና የማስታወቂያ መልዕክቶችን ችላ ይላል። ምንም መረጃ ከስልክዎ አይወጣም።'
      : 'Birrly reads bank and Telebirr alerts strictly offline on your phone to track balances automatically. OTPs and promo texts are ignored, and nothing leaves your device.';
  String get onboardingSmsGranted => isAm ? 'የ SMS ፍቃድ ተሰጥቷል' : 'SMS access is enabled';
  String get onboardingSmsContinue => isAm ? 'ቀጥል' : 'Continue';
  String get onboardingSmsSkip => isAm ? 'ለአሁን ዝለል' : 'Skip for now';

  // Home Screen
  String get allowSmsTitle => isAm ? 'SMS መዳረሻ ፍቀድ' : 'Allow SMS access';
  String get allowSmsDesc => isAm
      ? 'Birrly የባንክ ማሳወቂያዎችዎን በራሱ እንዲያነብ SMS መዳረሻ ያስፈልገዋል።'
      : 'Birrly needs SMS access to automatically read your bank alerts.';
  String get allowSmsBtn => isAm ? 'SMS ፍቀድ' : 'Allow SMS';
  String get smsBlockedTitle => isAm ? 'ለ Birrly SMS ዝግ ነው' : 'SMS access is off for Birrly';
  String get smsBlockedDesc => isAm
      ? 'የ SMS ፍቃድ ተዘግቷል ወይም ተገድቧል። ለማብራት የስልኩን ቅንብር ይክፈቱ።'
      : 'SMS permission is blocked or restricted. Open app settings to enable it.';
  String get setupGuideBtn => isAm ? 'የማስተካከያ መመሪያ' : 'Setup Guide';
  String get totalBalanceOverline => isAm ? 'አጠቃላይ ሂሳብ' : 'TOTAL BALANCE';
  String get hideBalanceTooltip => isAm ? 'ሂሳብ ደብቅ' : 'Hide balance';
  String get showBalanceTooltip => isAm ? 'ሂሳብ አሳይ' : 'Show balance';
  String freePill(String amountText) => isAm ? 'ነጻ፡ $amountText' : 'Free: $amountText';
  String goalsPill(String amountText) => isAm ? 'ግቦች፡ $amountText' : 'Goals: $amountText';
  String get plusCashChip => isAm ? '＋ ጥሬ ገንዘብ' : '＋ Cash';
  String get safeToSpendOverline => isAm ? 'ለመውጣት ዝግጁ' : 'SAFE TO SPEND';
  String reservedForEqub(String amountText) =>
      isAm ? 'ለእቁብ የተያዘ፡ $amountText' : 'Reserved for equb: $amountText';
  String startedWithMasked() => isAm ? 'የጀመረበት **** ብር' : 'Started with ETB ****';
  String startedWithFull(double start, double extra) {
    final s = money(start);
    if (extra >= 0) {
      return isAm ? 'የጀመረበት $s · +${money(extra)} ተጨምሯል' : 'Started with $s · +${fmt(extra)} added';
    }
    return isAm ? 'የጀመረበት $s · −${money(-extra)} ተቀምጧል' : 'Started with $s · −${fmt(-extra)} set aside';
  }

  String dayOfTotal(int day, int total, bool ended) {
    if (isAm) {
      return 'ቀን $day ከ $total${ended ? " · ዙሩ አልቋል" : ""}';
    }
    return 'Day $day of $total${ended ? " · Cycle ended" : ""}';
  }

  String usedOfMaxMasked() => isAm ? 'የወጣ **** ከ **** ብር' : 'Used ETB **** of ****';
  String usedOfMaxFull(double used, double max) =>
      isAm ? 'የወጣ ${money(used)} ከ ${money(max)}' : 'Used ETB ${fmt(used)} of ${fmt(max)}';
  String get cycleEndedTapReset => isAm ? 'ገቢ አግኝተዋል? ዙሩን ለማደስ ይንኩ' : 'Got your income? Tap to reset cycle';
  String reserveStripLabel(bool isCycle) => isAm
      ? (isCycle ? 'ቀጣዩ ገቢ እስኪገባ ለእቁብ የተያዘ' : 'በዚህ ሳምንት ለእቁብ የተያዘ')
      : 'Reserved due ${isCycle ? "before next income" : "this week"}';
  String reserveStripPeriodLabel(String period) {
    if (period == 'monthly') {
      return isAm ? 'በዚህ ወር ለእቁብ የተያዘ' : 'Reserved due this month';
    }
    return isAm ? 'በዚህ ሳምንት ለእቁብ የተያዘ' : 'Reserved due this week';
  }
  String get etCalendarTitle => isAm ? 'የኢትዮጵያ ቀን መቁጠሪያ' : 'Ethiopian Calendar';
  String get selectDateBtn => isAm ? 'ምረጥ' : 'Select';

  String get week => isAm ? 'ሳምንት' : 'Week';
  String get month => isAm ? 'ወር' : 'Month';
  String get thisWeek => isAm ? 'ይህ ሳምንት' : 'This week';
  String get lastWeek => isAm ? 'ያለፈው ሳምንት' : 'Last week';
  String get thisMonth => isAm ? 'ይህ ወር' : 'This month';
  String get lastMonth => isAm ? 'ያለፈው ወር' : 'Last month';
  String get statIn => isAm ? 'ገቢ' : 'IN';
  String get statOut => isAm ? 'ወጪ' : 'OUT';
  String get statNet => isAm ? 'ቀሪ' : 'NET';
  String txCountPeriod(int count) =>
      isAm ? 'በዚህ ጊዜ $count ግብይቶች' : '$count transactions in this period';
  String get recentOverline => isAm ? 'የቅርብ ግብይቶች' : 'RECENT';
  String get noTransactionsYet =>
      isAm ? 'ገና ግብይት የለም። ለማምጣት ወደ ታች ይጎትቱ።' : 'No transactions yet. Pull down to sync.';
  String budgetAlertText(bool isOver, String label, double spent, double limit) => isAm
      ? '${isOver ? "ከበጀት በላይ በ" : "ለበጀት የቀረበ በ"} $label: ${money(spent)} / ${money(limit)}'
      : '${isOver ? "Over budget on" : "Near budget on"} $label: ETB ${fmt(spent)} / ${fmt(limit)}';

  // Activity Screen & Row
  String get activityTitle => isAm ? 'ግብይት' : 'Activity';
  String get searchHint => isAm ? 'ሰው፣ ቦታ ወይም መጠን ይፈልጉ...' : 'Search people, places, or amount...';
  String get allAccounts => isAm ? 'ሁሉም አካውንቶች' : 'All Accounts';
  String get filterAll => isAm ? 'ሁሉም' : 'All';
  String get filterIncome => isAm ? 'ገቢ' : 'Income';
  String get filterExpense => isAm ? 'ወጪ' : 'Expense';
  String txCountTotal(int count) => isAm ? '$count ግብይቶች' : '$count transactions';
  String get noMatchingTx => isAm ? 'ተመሳሳይ ግብይት አልተገኘም' : 'No matching transactions';
  String get cashFab => isAm ? 'ጥሬ ገንዘብ' : 'Cash';
  String feeText(double f) => isAm ? 'ክፍያ ${money(f)}' : 'Fee ETB ${fmt(f)}';
  String get notCounted => isAm ? 'ያልተቆጠረ' : 'Not counted';
  String get paybackBadge => isAm ? 'ተመላሽ' : 'Payback';
  String paybackBadgeCount(int count) => count > 1
      ? (isAm ? 'ተመላሽ ($count)' : 'Payback ($count)')
      : paybackBadge;
  String get goalFallback => isAm ? 'ግብ' : 'Goal';

  // Goals & Equb Screen
  String get goalsTab => isAm ? 'ግቦች' : 'Goals';
  String get equbTab => isAm ? 'እቁብ' : 'Equb';
  String get newGoal => isAm ? 'አዲስ ግብ' : 'New Goal';
  String get newEqub => isAm ? 'አዲስ እቁብ' : 'New Equb';
  String get inGoals => isAm ? 'በግቦች ውስጥ' : 'In Goals';
  String get freeToAdd => isAm ? 'መጨመር የሚቻል' : 'Free to Add';
  String get noActiveGoals => isAm ? 'ገና ንቁ ግቦች የሉም' : 'No active goals yet';
  String get noActiveGoalsSub =>
      isAm ? 'ለስልክ፣ ለጉዞ ወይም ለቁጠባ ገንዘብ ያስቀምጡ።' : 'Set aside money for a phone, trip, or savings.';
  String get createAGoal => isAm ? 'ግብ ፍጠር' : 'Create a Goal';
  String get completedGoalsHeader => isAm ? 'የተጠናቀቁ ግቦች' : 'COMPLETED GOALS';
  String goalWithdrawnLine(double withdrawn, double target) => isAm
      ? 'የወጣ ${money(withdrawn)} · ኢላማ ${money(target)}'
      : 'Withdrawn ETB ${fmt(withdrawn)} · Target ETB ${fmt(target)}';
  String get deleteCompletedGoalTooltip => isAm ? 'የተጠናቀቀ ግብ አጥፋ' : 'Delete completed goal';
  String get unlink => isAm ? 'አላቅቅ' : 'Unlink';
  String get assignTransaction => isAm ? 'ግብይት አገናኝ' : 'Assign transaction';
  String get assignAnotherTransaction => isAm ? 'ሌላ ግብይት አገናኝ' : 'Assign another transaction';
  String deleteGoalTitle(String name) => isAm ? '"$name" ይጥፋ?' : 'Delete "$name"?';
  String get deleteGoalConfirm => isAm
      ? 'ይህ የተጠናቀቀ ግብ እስከመጨረሻው ይጠፋል።'
      : 'This completed goal will be permanently removed.';
  String assignTxTitle(String name) =>
      isAm ? 'ግብይትን ከ "$name" ጋር አገናኝ' : 'Assign transaction to $name';
  String get noUnassignedSpend => isAm
      ? 'ያልተገናኘ የወጪ ግብይት አልተገኘም።'
      : 'No unassigned spend transactions found.';
  String goalProgressText(double alloc, double target) =>
      isAm ? '${money(alloc)} ከ ${money(target)}' : 'ETB ${fmt(alloc)} of ${fmt(target)}';
  String overdueWeeks(int w) => isAm ? 'በ $w ሳምንት አልፏል' : 'Overdue by $w weeks';
  String weeksLeftNeeded(int w, double perWk) =>
      isAm ? '$w ሳምንት ቀረው · ${money(perWk)} / ሳምንት' : '$w weeks left · ETB ${fmt(perWk)} / wk';
  String get goalAddBtn => isAm ? 'ጨምር' : 'Add';
  String get goalReturnBtn => isAm ? 'መልስ' : 'Return';
  String get goalWithdrawBtn => isAm ? 'አውጣ' : 'Withdraw';
  String get equbReservePeriod => isAm ? 'በዚህ ጊዜ ለእቁብ የተያዘ' : 'Reserved due this period';
  String get noEqubsYet => isAm ? 'ምንም እቁብ የለም' : 'No Equb circles joined';
  String get noEqubsSub =>
      isAm ? 'ዙሮችን፣ ተራዎችን እና የተያዘ ገንዘብን ይከታተሉ።' : 'Track rounds, turns, and reserved contributions.';
  String get joinOrAddEqub => isAm ? 'እቁብ ጨምር' : 'Join or Add Equb';
  String get potWonBadge => isAm ? 'ዕጣ ደርሶኛል' : 'Pot won';
  String equbContribPill(double amt, String freq) {
    final f = isAm
        ? (freq == 'weekly' ? 'ሳም' : (freq == 'biweekly' ? '2ሳም' : 'ወር'))
        : (freq == 'weekly' ? 'wk' : (freq == 'biweekly' ? '2wk' : 'mo'));
    return '${money(amt)} / $f';
  }
  String equbSummaryLine(double pot, int paid, int members, double contrib, int? payoutCycle) {
    if (isAm) {
      return 'ዕጣ፡ ${money(pot)} · የተከፈለ $paid/$members (${money(contrib)})${payoutCycle != null ? " · ተራ #${payoutCycle + 1}" : ""}';
    }
    return 'Pot: ETB ${fmt(pot)} · Paid $paid/$members (ETB ${fmt(contrib)})${payoutCycle != null ? " · Turn #${payoutCycle + 1}" : ""}';
  }
  String get overdueLabel => isAm ? 'ጊዜው ያለፈ' : 'Overdue';
  String duePrefix(String dateText) => isAm ? 'መክፈያ $dateText' : 'Due $dateText';
  String get undoLastRoundTooltip => isAm ? 'የመጨረሻ ዙር መልስ' : 'Undo last round';
  String get markPaidBtn => isAm ? 'ተከፍሏል' : 'Mark paid';

  // Insights Screen
  String get insightsTitle => isAm ? 'ትንታኔ' : 'Insights';
  String get weekly => isAm ? 'ሳምንታዊ' : 'Weekly';
  String get monthly => isAm ? 'ወርሃዊ' : 'Monthly';
  String get periodMonthly => isAm ? 'ወርሃዊ' : 'Monthly';
  String get periodWeekly => isAm ? 'ሳምንታዊ' : 'Weekly';
  String spentComparison(double pctAbs, bool isLess, String mode) {
    if (isAm) {
      final dir = isLess ? 'ያነሰ' : 'የበለጠ';
      final unit = mode == 'week' ? 'ሳምንት' : 'ወር';
      return 'ካለፈው $unit በ ${pctAbs.toStringAsFixed(0)}% $dir ወጪ';
    }
    return 'Spent ${pctAbs.toStringAsFixed(0)}% ${isLess ? "less" : "more"} than last ${mode == "week" ? "week" : "month"}';
  }
  String get inflowLabel => isAm ? 'የገባ ገቢ' : 'INFLOW';
  String get outflowLabel => isAm ? 'የወጣ ወጪ' : 'OUTFLOW';
  String get netLabel => isAm ? 'ቀሪ' : 'NET';
  String peakLine(double net, String desc) =>
      isAm ? 'ከፍተኛ ወጪ፡ ${money(net)} ($desc)' : 'Peak: ETB ${fmt(net)} ($desc)';
  String bankFeesLine(double total, int count) =>
      isAm ? 'ጠቅላላ የባንክ ክፍያ፡ ${money(total)} ($count ጊዜ)' : 'Total bank fees: ETB ${fmt(total)} ($count fees)';
  String get shareBtn => isAm ? 'አጋራ' : 'Share';
  String shareSummaryText(String range, double inc, double exp, double net) => isAm
      ? 'የ Birrly ማጠቃለያ ($range)፡ ገቢ ${money(inc)}፣ ወጪ ${money(exp)}፣ ቀሪ ${money(net)}'
      : 'Birrly Summary ($range): Inflow ETB ${fmt(inc)}, Outflow ETB ${fmt(exp)}, Net ETB ${fmt(net)}';
  String get categoryBudgetsHeader => isAm ? 'የምድብ በጀቶች' : 'CATEGORY BUDGETS';
  String get addEditBudget => isAm ? '＋ ጨምር / አስተካክል' : '＋ Add / Edit';
  String get noBudgetsSet => isAm
      ? 'ምንም በጀት አልተቀመጠም። የምድብ ገደብ ለማስቀመጥ ＋ ጨምር ይንኩ።'
      : 'No budgets set. Tap ＋ Add to track category limits.';
  String get spendingByCatHeader => isAm ? 'ወጪ በምድብ' : 'SPENDING BY CATEGORY';
  String get noSpendingPeriod => isAm ? 'በዚህ ጊዜ ምንም ወጪ የለም።' : 'No spending in this period.';
  String get accountSplitHeader => isAm ? 'የአካውንት ሂሳብ ክፍፍል' : 'ACCOUNT BALANCE SPLIT';
  String get incomeCycleHeader => isAm ? 'የገቢ ዙር' : 'INCOME CYCLE';
  String cycleStartedLeft(String dayStr, double amt, int daysLeft) => isAm
      ? 'የጀመረው $dayStr · ${money(amt)} · $daysLeft ቀን ቀረው'
      : 'Started $dayStr · ETB ${fmt(amt)} · $daysLeft days left';
  String cycleStartedEnded(String dayStr, double amt) => isAm
      ? 'የጀመረው $dayStr · ${money(amt)} · ዙሩ አልቋል (ለማደስ ይንኩ)'
      : 'Started $dayStr · ETB ${fmt(amt)} · Cycle ended (tap to reset)';
  String cycleNoneRunning(String freq) => isAm
      ? 'ምንም ዙር እየሄደ አይደለም · ${freq == 'weekly' ? 'ሳምንታዊ' : 'ወርሃዊ'} ቀን መቁጠሪያ በመጠቀም ላይ'
      : 'No cycle running · Using calendar $freq';
  String get iGotMyIncomeBtn => isAm ? 'ገቢዬን አግኝቻለሁ' : 'I got my income';
  String get undoCycleTooltip => isAm ? 'የመጨረሻውን የገቢ ዙር መልስ' : 'Undo last income cycle';

  // Settings Screen
  String get switchToLight => isAm ? 'ወደ ብርሃን ገጽታ ቀይር' : 'Switch to Light';
  String get switchToDark => isAm ? 'ወደ ጨለማ ገጽታ ቀይር' : 'Switch to Dark';
  String get languageLabel => isAm ? 'ቋንቋ' : 'Language';
  String get howToUseTitle => isAm ? 'Birrly እንዴት እንደሚጠቀሙ' : 'How to use Birrly';
  String get howToUseSub => isAm ? 'የአጠቃቀም መመሪያ በአማርኛ' : 'User guide in English';
  String accountsVisible(int count) =>
      isAm ? 'አካውንቶች ($count የሚታዩ)' : 'Accounts ($count visible)';
  String smsAccessStatus(String st) {
    if (isAm) {
      final s = st == 'granted' ? 'ተፈቅዷል' : (st == 'blocked' ? 'ተዘግቷል' : 'አልተፈቀደም');
      return 'የ SMS መዳረሻ፡ $s';
    }
    final s = st == 'granted' ? 'Granted' : (st == 'blocked' ? 'Blocked' : 'Denied');
    return 'SMS Access: $s';
  }
  String get syncNowBtn => isAm ? 'አሁን አስምር' : 'Sync now';
  String get rebuildBtn => isAm ? 'እንደገና ገንባ' : 'Rebuild';
  String get pinAndSecretWord => isAm ? 'PIN እና ሚስጥራዊ ቃል' : 'PIN & Secret Word';
  String get editArrow => isAm ? 'አስተካክል ›' : 'Edit ›';
  String get backupFileBtn => isAm ? 'መረጃ አስቀምጥ' : 'Backup file';
  String get restoreBtn => isAm ? 'መልስ' : 'Restore';
  String invalidBackupMsg(Object e) => isAm ? 'የተሳሳተ ባክአፕ ፋይል፡ $e' : 'Invalid backup: $e';
  String get resetAllDataBtn => isAm ? 'ሁሉንም መረጃ አጥፋ' : 'Reset all data';
  String get set4DigitPinTitle => isAm ? 'ባለ 4 አሃዝ PIN ያዘጋጁ' : 'Set 4-Digit PIN';
  String get pin4DigitLabel => isAm ? 'ባለ 4 አሃዝ PIN' : '4-digit PIN';
  String get secretWordMinLabel =>
      isAm ? 'ሚስጥራዊ ቃል / ሐረግ (ቢያንስ 4 ፊደል)' : 'Secret Word / Phrase (≥ 4 letters)';
  String get errPin4Digits => isAm ? 'PIN በትክክል 4 አሃዝ መሆን አለበት' : 'PIN must be exactly 4 digits';
  String get errWord4Letters =>
      isAm ? 'ሚስጥራዊ ቃል ቢያንስ 4 ፊደል መሆን አለበት' : 'Secret word must be at least 4 letters';
  String get setPinBtn => isAm ? 'PIN አስቀምጥ' : 'Set PIN';
  String get disablePinTitle => isAm ? 'PIN አጥፋ' : 'Disable PIN';
  String get currentPinLabel => isAm ? 'አሁን ያለው ባለ 4 አሃዝ PIN' : 'Current 4-digit PIN';
  String get incorrectPin => isAm ? 'የተሳሳተ PIN' : 'Incorrect PIN';
  String get turnOffBtn => isAm ? 'አጥፋ' : 'Turn Off';
  String get resetAllDialogTitle => isAm ? 'ሁሉም መረጃ ይጥፋ?' : 'Reset All Data?';
  String get resetAllDialogBody => isAm
      ? 'ይህ ሁሉንም ግብይቶች፣ አካውንቶች፣ ግቦች፣ እቁቦች እና በጀቶች ከዚህ ስልክ ላይ እስከመጨረሻው ያጠፋል።'
      : 'This will permanently delete all transactions, accounts, goals, equbs, and budgets from this phone.';
  String get resetEverythingBtn => isAm ? 'ሁሉንም አጥፋ' : 'Reset Everything';

  // Lock & Reset PIN Screens
  String get enterPinTitle => isAm ? 'PIN ያስገቡ' : 'Enter PIN';
  String get birrlyLockedSub =>
      isAm ? 'Birrly ለእርስዎ ግላዊነት ተቆልፏል' : 'Birrly is locked for your privacy';
  String get forgotPinBtn => isAm ? 'PIN ረሱ?' : 'Forgot PIN?';
  String tooManyAttemptsTry(int sec) =>
      isAm ? 'ብዙ ሙከራዎች። ከ $sec ሰ በኋላ እንደገና ይሞክሩ' : 'Too many attempts. Try again in ${sec}s';
  String incorrectPinTriesLeft(int tries) =>
      isAm ? 'የተሳሳተ PIN። $tries ሙከራ ቀርቷል' : 'Incorrect PIN. $tries tries left';
  String get resetWithSecretTitle => isAm ? 'በሚስጥራዊ ቃል አድስ' : 'Reset with Secret Word';
  String get resetWithSecretSub => isAm
      ? 'ሲያዘጋጁ የመረጡትን ሚስጥራዊ ቃል ያስገቡ። ምንም መረጃ አይጠፋም።'
      : 'Enter the secret word or phrase you chose during setup. Nothing is erased.';
  String get secretWordOrPhrase => isAm ? 'ሚስጥራዊ ቃል ወይም ሐረግ' : 'Secret Word or Phrase';
  String get new4DigitPin => isAm ? 'አዲስ ባለ 4 አሃዝ PIN' : 'New 4-digit PIN';
  String get confirmNewPin => isAm ? 'አዲሱን PIN ያረጋግጡ' : 'Confirm New PIN';
  String get resetPinUnlockBtn => isAm ? 'PIN አድስና ክፈት' : 'Reset PIN and Unlock';
  String get errEnterSecretWord => isAm ? 'ሚስጥራዊ ቃልዎን ያስገቡ' : 'Enter your secret word';
  String get errNewPin4Digits => isAm ? 'አዲሱ PIN 4 አሃዝ መሆን አለበት' : 'New PIN must be exactly 4 digits';
  String get errPinsDoNotMatch => isAm ? 'PINዎቹ አይመሳሰሉም' : 'PINs do not match';
  String tooManyAttemptsWait(int sec) => isAm ? 'ብዙ ሙከራ። $secሰ ይጠብቁ' : 'Too many attempts. Wait ${sec}s';
  String incorrectWordTriesLeft(int tries) =>
      isAm ? 'የተሳሳተ ሚስጥራዊ ቃል። $tries ሙከራ ቀርቷል' : 'Incorrect secret word. $tries tries left';

  // Edit Transaction Sheet
  String get excludeFromTotals => isAm ? 'ከድምር አስቀር' : 'Exclude from totals';
  String get excludedSubtitle => isAm
      ? 'በገቢ፣ በወጪ ወይም በበጀት ውስጥ አይቆጠርም'
      : 'Not counted in income, spending or budgets';
  String get countedSubtitle => isAm
      ? 'በገቢ፣ በወጪ እና በበጀት ውስጥ ይቆጠራል'
      : 'Counted in income, spending & budgets';
  String get tabCategory => isAm ? 'ምድብ' : 'Category';
  String get tabNote => isAm ? 'ማስታወሻ' : 'Note';
  String get tabPayback => isAm ? '↩ ተመላሽ' : '↩ Payback';
  String get tabGoal => isAm ? 'ግብ' : 'Goal';
  String get deleteCashEntry => isAm ? 'የጥሬ ገንዘብ ግብይት አጥፋ' : 'Delete cash entry';
  String get addNoteHint => isAm ? 'የግል ማስታወሻ ይጻፉ...' : 'Add a personal note...';
  String get saveNoteBtn => isAm ? 'ማስታወሻ አስቀምጥ' : 'Save Note';
  String linkedAsPaybackFor(String desc, double amt) => isAm
      ? 'ተመላሽ ተደርጎ የተገናኘው፡ $desc (${money(amt)})'
      : 'Linked as payback for: $desc (ETB ${fmt(amt)})';
  String linkedAsPaybackMultiple(int count, double totalAmt) => isAm
      ? 'ለ $count ወጪዎች ተመላሽ ተደርጎ ተገናኝቷል (ድምር ${money(totalAmt)})'
      : 'Linked as payback for $count expenses (Total: ETB ${fmt(totalAmt)})';
  String get unlinkPaybackBtn => isAm ? 'ተመላሽ አላቅቅ' : 'Unlink Payback';
  String get noMatchingPaybackSpend => isAm
      ? 'ከ 45 ቀን በፊት እስከ 14 ቀን በኋላ ተመሳሳይ ወጪ አልተገኘም።'
      : 'No matching spend found within 45 days before or 14 days after.';
  String get selectPaybackPrompt => isAm
      ? 'ይህ ገንዘብ የመለሰውን ወጪ (አንድ ወይም ከዚያ በላይ) ይምረጡ፡'
      : 'Select the payment(s) this money paid back:';
  String assignedToGoal(String name) =>
      isAm ? 'የተመደበለት ግብ፡ $name' : 'Assigned to goal: $name';
  String get unlinkGoalBtn => isAm ? 'ከግብ አላቅቅ' : 'Unlink Goal';
  String get noCompletedGoalsForTx => isAm
      ? 'ገና የተጠናቀቀ ግብ የለም። ይህን ግብይት ለማገናኘት መጀመሪያ ግብ ያውጡ።'
      : 'No completed goals yet. Withdraw a goal to assign this transaction.';
  String goalWithdrawnSubtitle(double amt) =>
      isAm ? 'የወጣ ${money(amt)}' : 'Withdrawn ETB ${fmt(amt)}';

  // Cash Entry Sheet
  String get cashEntryTitle => isAm ? 'የጥሬ ገንዘብ ግብይት' : 'Cash Entry';
  String get cashSpent => isAm ? 'ወጪ' : 'Spent';
  String get cashReceived => isAm ? 'ገቢ' : 'Received';
  String get cashFromAtm => isAm ? 'ከ ATM / ባንክ' : 'From ATM';
  String get currentCashBalOpt =>
      isAm ? 'አሁን በእጅ ያለ ጥሬ ገንዘብ (አማራጭ)' : 'Current Cash Balance (optional)';
  String get descSpentHint => isAm ? 'መግለጫ (ለምሳሌ ምሳ)' : 'Description (e.g. Lunch with team)';
  String get descReceivedHint => isAm ? 'መግለጫ (ለምሳሌ የስጦታ ገንዘብ)' : 'Description (e.g. Cash gift)';
  String get descAtmHint => isAm ? 'የ ATM / ባንክ ስም (ለምሳሌ CBE ATM)' : 'ATM / Bank name (e.g. CBE ATM)';
  String get saveCashEntryBtn => isAm ? 'የጥሬ ገንዘብ ግብይት አስቀምጥ' : 'Save Cash Entry';

  // Budget Form Sheet
  String get addBudgetTitle => isAm ? 'በጀት ጨምር' : 'Add Budget';
  String get editBudgetTitle => isAm ? 'በጀት አስተካክል' : 'Edit Budget';
  String get spendingLimitLabel => isAm ? 'የወጪ ገደብ' : 'Spending Limit';
  String get rolloverTitle => isAm ? 'ያልወጣ ገንዘብ ይተላለፍ' : 'Rollover unspent money';
  String get rolloverSubtitle => isAm ? 'ቀሪው ወደሚቀጥለው ጊዜ ገደብ ይታከላል' : 'Leftovers add to next period\'s limit';
  String get createBudgetBtn => isAm ? 'በጀት ፍጠር' : 'Create Budget';
  String get deleteBudgetBtn => isAm ? 'በጀት አጥፋ' : 'Delete Budget';

  // Goal Money Sheet
  String get editGoalTitle => isAm ? 'ግብ አስተካክል' : 'Edit Goal';
  String get goalNameLabel => isAm ? 'የግብ ስም' : 'Goal Name';
  String get goalNameHint => isAm ? 'ለምሳሌ አዲስ ላፕቶፕ' : 'e.g. New Laptop';
  String goalTargetLabel() => isAm ? 'ኢላማ መጠን (ብር)' : 'Target Amount (ETB)';
  String targetDateSet(String dateText) => isAm ? 'የመጨረሻ ቀን፡ $dateText' : 'Target Date: $dateText';
  String get targetDateOpt => isAm ? 'የመጨረሻ ቀን (አማራጭ)' : 'Target Date (Optional)';
  String get enterGoalNameErr => isAm ? 'የግብ ስም ያስገቡ' : 'Enter a goal name';
  String get enterTargetAboveZeroErr =>
      isAm ? 'ከ 0 በላይ ኢላማ መጠን ያስገቡ' : 'Enter a target amount above 0';
  String get deleteGoalBtn => isAm ? 'ግብ አጥፋ' : 'Delete Goal';
  String goalAllocAddSub(double alloc, double target, double free) => isAm
      ? 'የተመደበ፡ ${money(alloc)} / ${money(target)} · ነጻ፡ ${money(free)}'
      : 'Allocated: ETB ${fmt(alloc)} / ${fmt(target)} · Free to add: ETB ${fmt(free)}';
  String goalHoldingSub(double alloc) =>
      isAm ? 'በአሁኑ ጊዜ ያለው፡ ${money(alloc)}' : 'Currently holding: ETB ${fmt(alloc)}';
  String goalWithdrawSub(double alloc) => isAm
      ? 'ማውጣት ግቡን ያጠናቅቃል። ያለው፡ ${money(alloc)}'
      : 'Withdraw will mark this goal completed. Holding: ETB ${fmt(alloc)}';
  String get assignTxOptLabel => isAm ? 'ግብይት አገናኝ (አማራጭ)' : 'Assign transaction (optional)';
  String get addToGoalBtn => isAm ? 'ወደ ግብ ጨምር' : 'Add to Goal';
  String get returnToFreeBtn => isAm ? 'ወደ ነጻ መልስ' : 'Return to Free';
  String get withdrawCompleteBtn => isAm ? 'አውጣና አጠናቅቅ' : 'Withdraw & Complete';
  String get enterValidAmountErr => isAm ? 'ትክክለኛ መጠን ያስገቡ' : 'Enter a valid amount';

  // Equb Form Sheet
  String get editEqubTitle => isAm ? 'እቁብ አስተካክል' : 'Edit Equb';
  String get equbNameLabel => isAm ? 'የእቁብ ስም' : 'Equb Name';
  String get equbNameHint => isAm ? 'ለምሳሌ የቢሮ እቁብ' : 'e.g. Office Equb';
  String get contribPerRoundLabel => isAm ? 'በዙር መዋጮ (ብር)' : 'Contribution per Round (ETB)';
  String get biweekly => isAm ? 'በ2 ሳምንት' : 'Biweekly';
  String get totalMembersLabel => isAm ? 'ጠቅላላ አባላት' : 'Total Members';
  String get yourTurnLabel => isAm ? 'የእርስዎ ተራ #' : 'Your Turn #';
  String get yourTurnHint => isAm ? 'ለምሳሌ 5 (አማራጭ)' : 'e.g. 5 (optional)';
  String startDateSet(String dateText) => isAm ? 'መጀመሪያ ቀን፡ $dateText' : 'Start Date: $dateText';
  String get iReceivedPot => isAm ? 'ዕጣውን ተቀብያለሁ' : 'I received the pot';
  String get createEqubBtn => isAm ? 'እቁብ ፍጠር' : 'Create Equb';
  String get deleteEqubBtn => isAm ? 'እቁብ አጥፋ' : 'Delete Equb';

  // Log Income Sheet
  String logIncomeDesc(String freq) => isAm
      ? 'ይህ የእርስዎን ${freq == 'weekly' ? 'የ7 ቀን' : 'ወርሃዊ'} የገቢ ዙር ይጀምራል እና የወጪ መቁጠሪያውን ያድሳል።'
      : 'This starts your ${freq == 'weekly' ? '7-day' : 'monthly'} income cycle and resets your safe-to-spend pace.';
  String get syncSmsStartBtn => isAm ? 'SMS አስምርና ጀምር' : 'Sync SMS & Start';

  // Manage Accounts Sheet
  String get manageAccountsTitle => isAm ? 'አካውንቶችን ያቀናብሩ' : 'Manage Accounts';
  String get manageAccountsDesc => isAm
      ? 'የተደበቁ አካውንቶች ከድምር፣ ከዝርዝር እና ከትንታኔ ውስጥ ይቀራሉ።'
      : 'Hidden accounts are excluded from totals, lists, and statistics.';
  String get noAccountsYet =>
      isAm ? 'ገና አካውንት የለም። SMS ያስምሩ ወይም ጥሬ ገንዘብ ይጨምሩ።' : 'No accounts yet. Sync SMS or add Cash.';
  String get renameAccountTitle => isAm ? 'የአካውንት ስም ቀይር' : 'Rename Account';
  String get accountNameLabel => isAm ? 'የአካውንት ስም' : 'Account Name';

  // PIN Privacy Sheet
  String get pinPrivacyTitle => isAm ? 'PIN እና የግላዊነት ቅንብር' : 'PIN & Privacy Settings';
  String get autoLockDelay => isAm ? 'ራስ-ሰር መቆለፊያ ጊዜ' : 'Auto-lock delay';
  String get delayImmediate => isAm ? 'ወዲያውኑ' : 'Immediate';
  String get delay1Min => isAm ? '1 ደቂቃ' : '1 min';
  String get delay5Min => isAm ? '5 ደቂቃ' : '5 min';
  String get changePinBtn => isAm ? 'ባለ 4 አሃዝ PIN ቀይር' : 'Change 4-Digit PIN';
  String get updateSecretWord => isAm ? 'ሚስጥራዊ ቃል አድስ' : 'Update Secret Word';
  String get setSecretWord => isAm ? 'ሚስጥራዊ ቃል አስቀምጥ' : 'Set Secret Word';
  String get lockAppNow => isAm ? 'መተግበሪያውን አሁን ቆልፍ' : 'Lock App Now';
  String get pinSecurityNote => isAm
      ? 'የደህንነት ማስታወሻ፡ Birrly ለ PIN እና ለሚስጥራዊ ቃልዎ 3,000 ጊዜ የተፈጨ salted SHA-256 ይጠቀማል። መረጃዎ በስልክዎ ላይ ከመስመር ውጭ ይቀመጣል።'
      : 'Security note: Birrly uses salted SHA-256 hashed 3,000 times for your PIN and secret word. Backups and data are saved offline on this phone.';
  String get changePinTitle => isAm ? 'PIN ቀይር' : 'Change PIN';
  String get changeBtn => isAm ? 'ቀይር' : 'Change';
  String waitSecErr(int sec) => isAm ? '$secሰ ይጠብቁ' : 'Wait ${sec}s';
  String get incorrectCurrentPin => isAm ? 'አሁን ያለው PIN የተሳሳተ ነው' : 'Incorrect current PIN';
  String get pinChangedSuccess => isAm ? 'PIN በተሳካ ሁኔታ ተቀይሯል!' : 'PIN changed successfully!';
  String get secretWordTitle => isAm ? 'ሚስጥራዊ ቃል' : 'Secret Word';
  String get confirmSecretWord => isAm ? 'ሚስጥራዊ ቃል ያረጋግጡ' : 'Confirm Secret Word';
  String get errValid4Pin => isAm ? 'ትክክለኛ ባለ 4 አሃዝ PIN ያስገቡ' : 'Enter valid 4-digit PIN';
  String get errSecretMin4 =>
      isAm ? 'ሚስጥራዊ ቃል ቢያንስ 4 ፊደል መሆን አለበት' : 'Secret word must be at least 4 characters';
  String get errWordsNoMatch => isAm ? 'ቃላቶቹ አይመሳሰሉም' : 'Words do not match';
  String get secretWordUpdated => isAm ? 'ሚስጥራዊ ቃል ታድሷል!' : 'Secret word updated!';

  // Restore Backup Sheet
  String get restoreBackupTitle => isAm ? 'መረጃ መልስ' : 'Restore Backup';
  String get unknownDate => isAm ? 'ያልታወቀ ቀን' : 'Unknown date';
  String snapshotFrom(String dateStr) =>
      isAm ? 'ከ $dateStr የተቀመጠ መረጃ፡' : 'Snapshot preview from $dateStr:';
  String get accountsWord => isAm ? 'አካውንቶች' : 'Accounts';
  String get transactionsWord => isAm ? 'ግብይቶች' : 'Transactions';
  String get goalsWord => isAm ? 'ግቦች' : 'Goals';
  String get equbsWord => isAm ? 'እቁቦች' : 'Equbs';
  String get budgetsWord => isAm ? 'በጀቶች' : 'Budgets';
  String get restoreWarning => isAm
      ? 'መመለስ በዚህ ስልክ ላይ ያለውን ሁሉንም የአሁን መረጃ በዚህ ፋይል ይተካዋል።'
      : 'Restoring replaces all current data on this phone with this file.';
  String get restoreReplaceBtn => isAm ? 'መልስና ሁሉንም ተካ' : 'Restore and Replace Everything';
  String get dataRestoredSuccess => isAm ? 'መረጃው በተሳካ ሁኔታ ተመልሷል!' : 'Data restored successfully!';

  // SMS Pre-Prompt & Restricted Setup Sheets
  String get smsPrePromptTitle => isAm ? 'በዚህ ስልክ ላይ ያሉ የባንክ መልዕክቶች' : 'Bank alerts on this phone';
  String get smsPrePromptBody => isAm
      ? 'Birrly የባንክ መልዕክቶችዎን (CBE፣ Telebirr እና ሌሎችን) ለማግኘት በዚህ ስልክ ላይ ያሉ SMS መልዕክቶችን ያነባል። የባንክ መልዕክቶች ብቻ ይያዛሉ። ምንም ነገር ከስልክዎ አይወጣም።'
      : 'Birrly reads the messages on this phone to find your bank alerts (CBE, Telebirr, and others). Only bank messages are kept. Nothing ever leaves your phone.';
  String get smsPrePromptAllowBtn => isAm ? 'SMS መዳረሻ ፍቀድ' : 'Allow SMS access';
  String get notNowBtn => isAm ? 'አሁን አይደለም' : 'Not now';
  String get allowRestrictedTitle => isAm ? 'የተገደቡ ቅንብሮችን ፍቀድ' : 'Allow restricted settings';
  String get allowRestrictedBody => isAm
      ? 'በ Android 13+ ላይ መተግበሪያው ከ Google Play ውጭ ሲጫን፣ የተገደቡ ቅንብሮችን እስኪፈቅዱ ድረስ የ SMS ፍቃድ ደብዝዞ ሊታይ ይችላል፡'
      : 'On Android 13+, when an app is installed outside Google Play, SMS permission may be greyed out until you enable restricted settings:';
  List<String> get restrictedSteps => isAm
      ? const [
          'የ Birrly App info ለመክፈት ከታች "የመተግበሪያ ቅንብር ክፈት" ይንኩ።',
          'ከላይ በቀኝ ጥግ ያሉትን ሶስት ነጥቦች (⋮) ይንኩ።',
          '"Allow restricted settings" የሚለውን ነክተው በስክሪን መቆለፊያዎ ያረጋግጡ።',
          'ወደዚህ ይመለሱ ወይም Permissions → SMS → Allow ይምረጡ።',
        ]
      : const [
          'Tap "Open app settings" below to open Birrly\'s App info.',
          'Tap the three dots (⋮) in the top-right corner.',
          'Tap "Allow restricted settings" and confirm with your screen lock.',
          'Return here or to Permissions → SMS → Allow.',
        ];
  String get openAppSettingsBtn => isAm ? 'የመተግበሪያ ቅንብር ክፈት' : 'Open app settings';

  // User Guide (renders strictly in selected language!)
  String guideTitle(bool isOnboarding) => isAm
      ? (isOnboarding ? 'እንኳን ወደ Birrly በደህና መጡ' : 'Birrly እንዴት እንደሚጠቀሙ')
      : (isOnboarding ? 'Welcome to Birrly' : 'How to use Birrly');
  String get guideSub => isAm ? 'ዋና ዋና 5 ነጥቦች በአጭሩ' : '5 key things to know';
  String get getStartedBtn => isAm ? 'መጠቀም ጀምር' : 'Get Started';
  String get guideFooterHint => isAm
      ? 'ይህን መመሪያ በፈለጉት ጊዜ ቅንብሮች ውስጥ ማግኘት ይችላሉ'
      : 'You can open this guide anytime in Settings';

  // Translate FinanceController error strings returned from logic helpers
  String localizeError(String err) {
    if (!isAm) return err;
    if (err == 'Enter a goal name') return enterGoalNameErr;
    if (err == 'A goal with this name already exists') return 'በዚህ ስም ሌላ ግብ አለ';
    if (err == 'Enter an amount above 0') return 'ከ 0 በላይ መጠን ያስገቡ';
    if (err == 'Goal not found') return 'ግቡ አልተገኘም';
    if (err.startsWith('Only ') && err.endsWith(' ETB is free')) {
      final numPart = err.substring(5, err.length - 12);
      return 'ነጻ ያለው $numPart ብር ብቻ ነው';
    }
    if (err.startsWith('Goal only holds ') && err.endsWith(' ETB')) {
      final numPart = err.substring(16, err.length - 4);
      return 'ግቡ የያዘው $numPart ብር ብቻ ነው';
    }
    return err;
  }
}
