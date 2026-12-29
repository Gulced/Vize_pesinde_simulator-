/// Fictional game pressure only; no level predicts a real visa outcome.
enum Difficulty {
  relaxed(
    annualLeave: 12,
    questions: 2,
    startPercent: 100,
    approvedAt: 75,
    retryAt: 50,
    retryDays: 10,
    costPercent: 80,
    expensePercent: 90,
    validityPercent: 150,
    overtimePay: 200,
    eventChance: 22,
    eventGap: 4,
  ),
  balanced(
    annualLeave: 10,
    questions: 3,
    startPercent: 65,
    approvedAt: 90,
    retryAt: 65,
    retryDays: 7,
    costPercent: 100,
    expensePercent: 110,
    validityPercent: 100,
    overtimePay: 150,
    eventChance: 28,
    eventGap: 3,
  ),
  realistic(
    annualLeave: 8,
    questions: 4,
    startPercent: 45,
    approvedAt: 95,
    retryAt: 75,
    retryDays: 5,
    costPercent: 125,
    expensePercent: 140,
    validityPercent: 80,
    overtimePay: 130,
    eventChance: 36,
    eventGap: 2,
  );

  const Difficulty({
    required this.annualLeave,
    required this.questions,
    required this.startPercent,
    required this.approvedAt,
    required this.retryAt,
    required this.retryDays,
    required this.costPercent,
    required this.expensePercent,
    required this.validityPercent,
    required this.overtimePay,
    required this.eventChance,
    required this.eventGap,
  });

  /// File strength needed for approval, and for a second appointment.
  final int approvedAt, retryAt, retryDays;

  /// Scales of the base fees, living costs and document lifetimes.
  final int costPercent, expensePercent, validityPercent;
  final int overtimePay, eventChance, eventGap;

  /// Share of the character's savings a career starts with.
  final int startPercent;

  /// Leave days granted at the start of each new year.
  final int annualLeave;

  /// Length of the interview.
  final int questions;

  int startingBalance(int savings) => savings * startPercent ~/ 100;
}
