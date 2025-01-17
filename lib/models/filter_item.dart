class FilterItem {
  String? key;
  String? name;
  String? type;

  FilterItem({
    this.key,
    this.name,
    this.type,
  });

  @override
  String toString() {
    return 'FilterItem(key: $key, name: $name, type: $type)';
  }
}
