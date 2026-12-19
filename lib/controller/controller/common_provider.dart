import 'package:flutter/material.dart';

class CommonProvider with ChangeNotifier {
  //! connectivity
  bool _isCheckingConnectivity = false;
  bool get isCheckingConnectivity => _isCheckingConnectivity;

  void setIsCheckingConnectivity(bool isChecking) {
    _isCheckingConnectivity = isChecking;
    notifyListeners();
  }

  //!dropdown
  bool _isOpen = false;
  bool get isOpen => _isOpen;

  void setOpen(bool isOpen) {
    _isOpen = isOpen;
    notifyListeners();
  }

  void toggleDropdown() {
    _isOpen = !_isOpen;
    notifyListeners();
  }

  List<DropdownMenuItem<String>> _filteredItems = [];
  List<DropdownMenuItem<String>> get filteredItems => _filteredItems;

  void setFilteredItems(List<DropdownMenuItem<String>> items) {
    _filteredItems = items;
    notifyListeners();
  }

  String _searchDropdownText = '';
  String get searchDropdownText => _searchDropdownText;

  void setSearchText(String text) {
    _searchDropdownText = text;
    notifyListeners();
  }

  //! clear search icon
  String _searchText = '';

  String get searchText => _searchText;

  void updateText(String text) {
    _searchText = text;
    notifyListeners();
  }

  void clearText() {
    _searchText = '';
    notifyListeners();
  }

  //! multi-select state (replaces setState in CustomDropdownWidget)
  List<String> _selectedValues = [];
  List<String> _tempSelectedValues = [];
  bool _hasUnconfirmedSelection = false;

  List<String> get selectedValues => _selectedValues;
  List<String> get tempSelectedValues => _tempSelectedValues;
  bool get hasUnconfirmedSelection => _hasUnconfirmedSelection;

  void initMultipleSelection(List<String> values) {
    _selectedValues = List.from(values);
    _tempSelectedValues = List.from(values);
    _hasUnconfirmedSelection = false;
    // No notifyListeners here — called during widget init, not a state change
  }

  void resetTempSelection(List<String> currentConfirmed) {
    _tempSelectedValues = List.from(currentConfirmed);
    _hasUnconfirmedSelection = false;
    // No notify needed — called right before opening overlay
  }

  void toggleTempSelection(
    String value,
    bool Function(List<String>, List<String>) listEquals,
  ) {
    if (_tempSelectedValues.contains(value)) {
      _tempSelectedValues.remove(value);
    } else {
      _tempSelectedValues.add(value);
    }
    _hasUnconfirmedSelection = !listEquals(
      _tempSelectedValues,
      _selectedValues,
    );
    notifyListeners();
  }

  void confirmMultipleSelection() {
    _selectedValues = List.from(_tempSelectedValues);
    _hasUnconfirmedSelection = false;
    notifyListeners();
  }

  void clearMultipleSelection() {
    _selectedValues.clear();
    _tempSelectedValues.clear();
    _hasUnconfirmedSelection = false;
    notifyListeners();
  }

  void syncMultipleSelectionFromWidget(List<String> values) {
    _selectedValues = List.from(values);
    _tempSelectedValues = List.from(values);
    _hasUnconfirmedSelection = false;
    // No notify — only syncing internal state from widget's didUpdateWidget
  }
}
