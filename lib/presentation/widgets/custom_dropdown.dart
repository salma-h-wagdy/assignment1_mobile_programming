import 'package:flutter/material.dart';

class CustomDropdownFilter extends StatefulWidget {
  const CustomDropdownFilter({super.key, required this.items, required this.hint , required this.onChanged});
  final List<String> items;
  final String hint;
  final Function(String) onChanged;

  @override
  State<CustomDropdownFilter> createState() => _CustomDropdownFilterState();
}

class _CustomDropdownFilterState extends State<CustomDropdownFilter> {
  late String? selectedValue ;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.items.last;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton(
      style:  TextStyle(
        color: Theme.of(context).colorScheme.primary,
        fontSize: 16,
      ),
      hint: Text(widget.hint),
      value: selectedValue,
      // value: null,
      icon: const Icon(Icons.filter_list, size: 16),
      items: widget.items.map((item) {
        return DropdownMenuItem(value: item, child: Text(item));
      }).toList(),
      onChanged: (value) {
        if (value != null) {
        
          setState(() {
            selectedValue = value;
          });
          widget.onChanged(value);
        }
      },
    );
  }
}

