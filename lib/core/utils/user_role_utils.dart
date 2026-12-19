/// Helper utilities for checking user role types.
///
/// Field work: Manager(3), RSM(8), ASM(9), Sales Officer(10), Employee(11), DSA(20)
/// Office: Technection(12), Trainee(14), Supervisor(15), DP QC(16), Final QC(17), Dispatch(18)
class UserRoleUtils {
  static const Set<String> _fieldWorkRoles = {'3', '8', '9', '10', '11', '20'};

  static const Set<String> _officeWorkerRoles = {
    '12',
    '14',
    '15',
    '16',
    '17',
    '18',
  };

  static const Set<String> _officeLeaderBoardRoles = {
    '12',
    '14',
    '15',
    // '16',
    // '17',
    // '18',
  };

  /// Returns true for field work employees (3, 8, 9, 10, 11, 20).
  static bool isFieldWorkEmployee(String userRole) {
    return _fieldWorkRoles.contains(userRole);
  }

  /// Returns true for office leader board (12, 14, 15).
  static bool isOfficeLeaderBoard(String userRole) {
    return _officeLeaderBoardRoles.contains(userRole);
  }

  /// Returns true for office workers (12, 14, 15, 16, 17, 18).
  static bool isOfficeWorker(String userRole) {
    return _officeWorkerRoles.contains(userRole);
  }
}
