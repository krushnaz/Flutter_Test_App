import '../models/task.dart';

final mockTasks = <Task>[
  // ============================================================
  // KRUSHNA ZAREKAR
  // TODAY
  // Open: 5 | Overdue: 2 | Closed: 3 | Total: 10
  // ============================================================
  Task(
    id: '1',
    title: 'Check weekly property report',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(hours: 2)),
    status: TaskStatus.open,
  ),

  Task(
    id: '2',
    title: 'Review new property listings',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(hours: 4)),
    status: TaskStatus.open,
  ),

  Task(
    id: '3',
    title: 'Prepare property presentation',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(hours: 6)),
    status: TaskStatus.open,
  ),

  Task(
    id: '4',
    title: 'Contact property owner',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(hours: 8)),
    status: TaskStatus.open,
  ),

  Task(
    id: '5',
    title: 'Update property information',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(hours: 10)),
    status: TaskStatus.open,
  ),

  Task(
    id: '6',
    title: 'Follow up with property owner',
    assigneeId: '1',
    dueDate: DateTime.now().subtract(const Duration(days: 2)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '7',
    title: 'Verify rental documents',
    assigneeId: '1',
    dueDate: DateTime.now().subtract(const Duration(days: 1)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '8',
    title: 'Complete onboarding review',
    assigneeId: '1',
    dueDate: DateTime.now().subtract(const Duration(hours: 5)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '9',
    title: 'Approve property listing',
    assigneeId: '1',
    dueDate: DateTime.now().subtract(const Duration(hours: 8)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '10',
    title: 'Review tenant documents',
    assigneeId: '1',
    dueDate: DateTime.now().subtract(const Duration(hours: 12)),
    status: TaskStatus.closed,
  ),

  // ============================================================
  // SNEHA DESHMUKH
  // TODAY
  // Open: 3 | Overdue: 4 | Closed: 5 | Total: 12
  // ============================================================
  Task(
    id: '11',
    title: 'Prepare client presentation',
    assigneeId: '2',
    dueDate: DateTime.now().add(const Duration(hours: 3)),
    status: TaskStatus.open,
  ),

  Task(
    id: '12',
    title: 'Review marketing campaign',
    assigneeId: '2',
    dueDate: DateTime.now().add(const Duration(hours: 5)),
    status: TaskStatus.open,
  ),

  Task(
    id: '13',
    title: 'Prepare client follow-up',
    assigneeId: '2',
    dueDate: DateTime.now().add(const Duration(hours: 9)),
    status: TaskStatus.open,
  ),

  Task(
    id: '14',
    title: 'Contact shortlisted clients',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(days: 2)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '15',
    title: 'Update opportunity details',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(days: 3)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '16',
    title: 'Review client requirements',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(days: 1)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '17',
    title: 'Send property proposal',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(hours: 10)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '18',
    title: 'Submit monthly report',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(hours: 2)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '19',
    title: 'Complete marketing review',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(hours: 4)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '20',
    title: 'Approve campaign changes',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(hours: 6)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '21',
    title: 'Update client database',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(hours: 8)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '22',
    title: 'Close client communication',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(hours: 12)),
    status: TaskStatus.closed,
  ),

  // ============================================================
  // ROHIT JADHAV
  // TODAY
  // Open: 7 | Overdue: 1 | Closed: 2 | Total: 10
  // ============================================================
  Task(
    id: '23',
    title: 'Check property availability',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(hours: 1)),
    status: TaskStatus.open,
  ),

  Task(
    id: '24',
    title: 'Schedule property visit',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(hours: 2)),
    status: TaskStatus.open,
  ),

  Task(
    id: '25',
    title: 'Verify tenant information',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(hours: 4)),
    status: TaskStatus.open,
  ),

  Task(
    id: '26',
    title: 'Prepare property inspection',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(hours: 5)),
    status: TaskStatus.open,
  ),

  Task(
    id: '27',
    title: 'Update property status',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(hours: 7)),
    status: TaskStatus.open,
  ),

  Task(
    id: '28',
    title: 'Review tenant application',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(hours: 9)),
    status: TaskStatus.open,
  ),

  Task(
    id: '29',
    title: 'Check inspection documents',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(hours: 11)),
    status: TaskStatus.open,
  ),

  Task(
    id: '30',
    title: 'Follow up with tenant',
    assigneeId: '3',
    dueDate: DateTime.now().subtract(const Duration(days: 2)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '31',
    title: 'Complete property inspection',
    assigneeId: '3',
    dueDate: DateTime.now().subtract(const Duration(hours: 4)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '32',
    title: 'Approve inspection report',
    assigneeId: '3',
    dueDate: DateTime.now().subtract(const Duration(hours: 8)),
    status: TaskStatus.closed,
  ),

  // ============================================================
  // PRIYANKA KULKARNI
  // TODAY
  // Open: 2 | Overdue: 5 | Closed: 6 | Total: 13
  // ============================================================
  Task(
    id: '33',
    title: 'Prepare lease documentation',
    assigneeId: '4',
    dueDate: DateTime.now().add(const Duration(hours: 2)),
    status: TaskStatus.open,
  ),

  Task(
    id: '34',
    title: 'Review lease opportunity',
    assigneeId: '4',
    dueDate: DateTime.now().add(const Duration(hours: 7)),
    status: TaskStatus.open,
  ),

  Task(
    id: '35',
    title: 'Follow up with landlord',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(days: 2)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '36',
    title: 'Verify agreement details',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(days: 3)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '37',
    title: 'Update lease information',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(days: 1)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '38',
    title: 'Contact property owner',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(hours: 10)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '39',
    title: 'Review pending agreement',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(hours: 15)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '40',
    title: 'Close property onboarding',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(hours: 2)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '41',
    title: 'Complete lease verification',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(hours: 4)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '42',
    title: 'Approve landlord documents',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(hours: 6)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '43',
    title: 'Complete property review',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(hours: 8)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '44',
    title: 'Submit final agreement',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(hours: 10)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '45',
    title: 'Archive completed lease',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(hours: 12)),
    status: TaskStatus.closed,
  ),

  // ============================================================
  // WEEK DATA
  // ============================================================
  Task(
    id: '46',
    title: 'Prepare weekly team summary',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(days: 2)),
    status: TaskStatus.open,
  ),

  Task(
    id: '47',
    title: 'Review upcoming properties',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(days: 4)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '48',
    title: 'Weekly client follow-up',
    assigneeId: '2',
    dueDate: DateTime.now().add(const Duration(days: 3)),
    status: TaskStatus.open,
  ),

  Task(
    id: '49',
    title: 'Prepare marketing summary',
    assigneeId: '2',
    dueDate: DateTime.now().subtract(const Duration(days: 4)),
    status: TaskStatus.overdue,
  ),

  Task(
    id: '50',
    title: 'Update team performance data',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(days: 4)),
    status: TaskStatus.open,
  ),

  Task(
    id: '51',
    title: 'Review property inspections',
    assigneeId: '3',
    dueDate: DateTime.now().subtract(const Duration(days: 3)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '52',
    title: 'Prepare lease summary',
    assigneeId: '4',
    dueDate: DateTime.now().add(const Duration(days: 5)),
    status: TaskStatus.open,
  ),

  Task(
    id: '53',
    title: 'Review pending agreements',
    assigneeId: '4',
    dueDate: DateTime.now().subtract(const Duration(days: 5)),
    status: TaskStatus.overdue,
  ),

  // ============================================================
  // MONTH DATA
  // ============================================================
  Task(
    id: '54',
    title: 'Monthly property audit',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(days: 12)),
    status: TaskStatus.open,
  ),

  Task(
    id: '55',
    title: 'Monthly client review',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(days: 18)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '56',
    title: 'Monthly campaign analysis',
    assigneeId: '2',
    dueDate: DateTime.now().add(const Duration(days: 15)),
    status: TaskStatus.open,
  ),

  Task(
    id: '57',
    title: 'Monthly opportunity report',
    assigneeId: '2',
    dueDate: DateTime.now().add(const Duration(days: 20)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '58',
    title: 'Monthly property inspection',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(days: 10)),
    status: TaskStatus.open,
  ),

  Task(
    id: '59',
    title: 'Monthly inspection report',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(days: 25)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '60',
    title: 'Monthly lease audit',
    assigneeId: '4',
    dueDate: DateTime.now().add(const Duration(days: 14)),
    status: TaskStatus.open,
  ),

  Task(
    id: '61',
    title: 'Monthly agreement review',
    assigneeId: '4',
    dueDate: DateTime.now().add(const Duration(days: 22)),
    status: TaskStatus.closed,
  ),

  // ============================================================
  // QUARTER DATA
  // ============================================================
  Task(
    id: '62',
    title: 'Quarterly property analysis',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(days: 45)),
    status: TaskStatus.open,
  ),

  Task(
    id: '63',
    title: 'Quarterly team review',
    assigneeId: '1',
    dueDate: DateTime.now().add(const Duration(days: 50)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '64',
    title: 'Quarterly marketing plan',
    assigneeId: '2',
    dueDate: DateTime.now().add(const Duration(days: 40)),
    status: TaskStatus.open,
  ),

  Task(
    id: '65',
    title: 'Quarterly client analysis',
    assigneeId: '2',
    dueDate: DateTime.now().add(const Duration(days: 55)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '66',
    title: 'Quarterly property inspection',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(days: 35)),
    status: TaskStatus.open,
  ),

  Task(
    id: '67',
    title: 'Quarterly inspection summary',
    assigneeId: '3',
    dueDate: DateTime.now().add(const Duration(days: 60)),
    status: TaskStatus.closed,
  ),

  Task(
    id: '68',
    title: 'Quarterly lease analysis',
    assigneeId: '4',
    dueDate: DateTime.now().add(const Duration(days: 42)),
    status: TaskStatus.open,
  ),

  Task(
    id: '69',
    title: 'Quarterly agreement review',
    assigneeId: '4',
    dueDate: DateTime.now().add(const Duration(days: 65)),
    status: TaskStatus.closed,
  ),
];
