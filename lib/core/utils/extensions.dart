extension StringCapitalization on String {
  String capitalizeFirstLetter() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  String toDirectorAmount() {
    return (num.tryParse(this) ?? 0).toDirectorAmount();
  }
}

extension DirectorAmountFormatting on num {
  String toDirectorAmount() {
    final amount = this;
    if (amount >= 100000) {
      return '${_compactValue(amount / 100000)}L';
    }
    if (amount >= 1000) {
      return '${_compactValue(amount / 1000)}K';
    }
    return amount % 1 == 0 ? amount.toInt().toString() : amount.toString();
  }

  String _compactValue(num value) {
    if (value % 1 == 0) return value.toInt().toString();
    return value.toStringAsFixed(2);
  }
}
