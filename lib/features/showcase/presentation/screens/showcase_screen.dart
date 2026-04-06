import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import '../../../../ui_config.dart';
import '../../../../core/theme/app_button_style.dart';
import '../../../../core/theme/app_outline_button_style.dart';
import '../../../../core/theme/app_text_button_style.dart';
import '../../../../core/widgets/searchable_dropdown.dart';

class ShowcaseScreen extends StatefulWidget {
  const ShowcaseScreen({super.key});

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class Brands {
  final int id;
  final String name;

  Brands(this.id, this.name);
}

class _ShowcaseScreenState extends State<ShowcaseScreen> {
  String? _dropdownValue = 'Option 1';
  bool _checkboxValue = false;
  int _radioValue = 1;
  bool _switchValue = false;
  double _sliderValue = 50;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? selectedCountry;

  List<Brands> countries = [
    Brands(1, 'Apple'),
    Brands(2, 'Samsung'),
    Brands(3, 'Xiaomi'),
    Brands(4, 'Huawei'),
    Brands(5, 'Sony'),
    Brands(6, 'LG'),
    Brands(7, 'Motorola'),
    Brands(8, 'Nokia'),
    Brands(9, 'Asus'),
    Brands(10, 'Acer'),
    Brands(11, 'Dell'),
    Brands(12, 'HP'),
    Brands(13, 'Lenovo'),
    Brands(14, 'Microsoft'),
    Brands(15, 'Google'),
    Brands(16, 'Amazon'),
    Brands(17, 'Tesla'),
    Brands(18, 'Toyota'),
    Brands(19, 'Ford'),
    Brands(20, 'Chevrolet'),
    Brands(21, 'BMW'),
    Brands(22, 'Mercedes-Benz'),
    Brands(23, 'Audi'),
    Brands(24, 'Volkswagen'),
    Brands(25, 'Pepsi'),
    Brands(26, 'Coca-Cola'),
    Brands(27, 'Nike'),
    Brands(28, 'Adidas'),
    Brands(29, 'Puma'),
    Brands(30, 'Reebok'),
  ];
  Brands? selected;

  String format24(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UI Components Showcase'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => context.push('/profile'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('Input texto'),
                const TextField(
                  decoration: InputDecoration(labelText: 'Normal'),
                ),
                const SizedBox(height: 10),
                const TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: 'Numero'),
                ),
                const SizedBox(height: 10),
                const TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(labelText: 'Email'),
                ),
                const SizedBox(height: 10),
                const TextField(
                  obscureText: true,
                  decoration: InputDecoration(labelText: 'Password'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  decoration: InputDecoration(labelText: 'Body'),
                  maxLines: 4,
                ),

                _buildSectionTitle('Dropdown'),
                DropdownButtonFormField<String>(
                  value: _dropdownValue,
                  decoration:
                      const InputDecoration(labelText: 'Select an option'),
                  items: ['Option 1', 'Option 2', 'Option 3']
                      .map((label) => DropdownMenuItem(
                            value: label,
                            child: Text(label),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _dropdownValue = value;
                    });
                  },
                ),

                //buscar elementos fijos
                SearchableDropdown<String>(
                  items: ['Chile', 'Argentina', 'Perú'],
                  selectedItem: selectedCountry,
                  itemAsString: (item) => item,
                  onChanged: (value) {
                    setState(() {
                      selectedCountry = value;
                    });
                  },
                ),

                //buscar desde objeto
                SearchableDropdown<Brands>(
                  items: countries,
                  selectedItem: selected,
                  itemAsString: (c) => c.name,
                  onChanged: (value) {
                    setState(() {
                      selected = value;
                    });
                  },
                ),

                _buildSectionTitle('Controles'),
                CheckboxListTile(
                  title: const Text('Checkbox'),
                  value: _checkboxValue,
                  onChanged: (val) {
                    setState(() => _checkboxValue = val ?? false);
                  },
                ),
                RadioListTile<int>(
                  title: const Text('Radio Opcion 1'),
                  value: 1,
                  groupValue: _radioValue,
                  onChanged: (val) {
                    setState(() => _radioValue = val ?? 1);
                  },
                ),
                RadioListTile<int>(
                  title: const Text('Radio Opcion 2'),
                  value: 2,
                  groupValue: _radioValue,
                  onChanged: (val) {
                    setState(() => _radioValue = val ?? 1);
                  },
                ),
                SwitchListTile(
                  title: const Text('Switch Control'),
                  value: _switchValue,
                  onChanged: (val) {
                    setState(() => _switchValue = val);
                  },
                ),

                _buildSectionTitle('Selectores'),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (date != null) {
                            setState(() => _selectedDate = date);
                          }
                        },
                        child: Text(_selectedDate == null
                            ? 'Fecha'
                            : DateFormat.yMMMd().format(_selectedDate!)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final time = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                          if (time != null) {
                            setState(() => _selectedTime = time);
                          }
                        },
                        child: Text(_selectedTime == null
                            ? 'Hora'
                            : _selectedTime!.format(context)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final time = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                            builder: (context, child) {
                              return MediaQuery(
                                data: MediaQuery.of(context).copyWith(
                                  alwaysUse24HourFormat: true,
                                ),
                                child: child!,
                              );
                            },
                          );

                          if (time != null) {
                            setState(() => _selectedTime = time);
                          }
                        },
                        child: Text(
                          _selectedTime == null
                              ? 'Hora'
                              : format24(_selectedTime!), // 👈 formato 24h
                        ),
                      ),
                    )
                  ],
                ),

                _buildSectionTitle('Sliders'),
                Slider(
                  value: _sliderValue,
                  min: 0,
                  max: 100,
                  divisions: 10,
                  label: _sliderValue.round().toString(),
                  onChanged: (val) {
                    setState(() => _sliderValue = val);
                  },
                ),

                _buildSectionTitle('Botones'),
                Wrap(
                  spacing: 10,
                  children: [
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: AppButtonStyles.solid(UiConfig.btnPrimary),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Elevated Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: AppButtonStyles.solid(UiConfig.btnSecondary),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Elevated Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: AppButtonStyles.solid(UiConfig.btnSuccess),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Elevated Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: AppButtonStyles.solid(UiConfig.btnError),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Elevated Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: AppButtonStyles.solid(UiConfig.btnWarning),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Elevated Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: AppButtonStyles.solid(UiConfig.btnInfo),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Elevated Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: AppButtonStyles.solid(UiConfig.btnDark),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Elevated Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: AppButtonStyles.solid(UiConfig.btnLight,
                          darkText: true),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Elevated Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextButton(
                      style: AppTextButtonStyles.text(UiConfig.btnPrimary),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Text Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      style: AppTextButtonStyles.text(UiConfig.btnSecondary),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Text Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      style: AppTextButtonStyles.text(UiConfig.btnSuccess),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Text Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      style: AppTextButtonStyles.text(UiConfig.btnError),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Text Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      style: AppTextButtonStyles.text(UiConfig.btnWarning),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Text Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      style: AppTextButtonStyles.text(UiConfig.btnInfo),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Text Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      style: AppTextButtonStyles.text(UiConfig.btnDark),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Text Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    OutlinedButton(
                      style:
                          AppOutlinedButtonStyles.outline(UiConfig.btnPrimary),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Outlined Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style: AppOutlinedButtonStyles.outline(
                          UiConfig.btnSecondary),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Outlined Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style:
                          AppOutlinedButtonStyles.outline(UiConfig.btnSuccess),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Outlined Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style: AppOutlinedButtonStyles.outline(UiConfig.btnError),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Outlined Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style:
                          AppOutlinedButtonStyles.outline(UiConfig.btnWarning),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Outlined Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style: AppOutlinedButtonStyles.outline(UiConfig.btnInfo),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Outlined Button'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style: AppOutlinedButtonStyles.outline(UiConfig.btnDark),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Outlined Button'),
                        ],
                      ),
                    ),
                  ],
                ),

                _buildSectionTitle('Cards'),
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Card Title',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        Text(
                            'This is a modern card displaying some content with Material 3 styling. It uses elevation and rounded corners.'),
                      ],
                    ),
                  ),
                ),

                _buildSectionTitle('List View Example (Dynamic)'),
                SizedBox(
                  height: 150, // Constrain height inside scroll view
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: CircleAvatar(child: Text('${index + 1}')),
                        title: Text('Dynamic Item $index'),
                        subtitle:
                            const Text('A short subtitle describing the item'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {},
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10), // Padding at bottom
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}
