import 'package:flutter/material.dart';

class DeliveryAddressScreen extends StatefulWidget {
  const DeliveryAddressScreen({super.key});

  @override
  State<DeliveryAddressScreen> createState() => _DeliveryAddressScreenState();
}

class _DeliveryAddressScreenState extends State<DeliveryAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _postalCodeController = TextEditingController();

  final List<Map<String, String>> _savedAddresses = [];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _savedAddresses.add({
          'name': _nameController.text,
          'phone': _phoneController.text,
          'city': _cityController.text,
          'address': _addressController.text,
          'postalCode': _postalCodeController.text,
        });
        _nameController.clear();
        _phoneController.clear();
        _addressController.clear();
        _cityController.clear();
        _postalCodeController.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Адрес сохранён')),
      );
    }
  }

  void _deleteAddress(int index) {
    setState(() {
      _savedAddresses.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkTheme ? const Color(0xFF0F1A1A) : const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text('Адреса доставки'),
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Форма добавления адреса
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Добавить новый адрес',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _nameController,
                    label: 'ФИО получателя',
                    icon: Icons.person_outline,
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _phoneController,
                    label: 'Телефон',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _cityController,
                    label: 'Город',
                    icon: Icons.location_city,
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _addressController,
                    label: 'Улица, дом, квартира',
                    icon: Icons.home_outlined,
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _postalCodeController,
                    label: 'Почтовый индекс',
                    icon: Icons.mail_outline,
                    keyboardType: TextInputType.number,
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saveAddress,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                        foregroundColor: isDarkTheme ? Colors.black : Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('СОХРАНИТЬ АДРЕС'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Список сохранённых адресов
          if (_savedAddresses.isNotEmpty) ...[
            Text(
              'Мои адреса',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkTheme ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            ..._savedAddresses.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, String> addr = entry.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: (isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.location_on,
                      color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                    ),
                  ),
                  title: Text(
                    addr['name']!,
                    style: TextStyle(
                      color: isDarkTheme ? Colors.white : Colors.black87,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${addr['city']}, ${addr['address']}',
                        style: TextStyle(
                          color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
                        ),
                      ),
                      Text(
                        addr['phone']!,
                        style: TextStyle(
                          color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _deleteAddress(index),
                  ),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    required bool isDarkTheme,
  }) {
    return TextFormField(
      controller: controller,
      style: TextStyle(
        color: isDarkTheme ? Colors.white : Colors.black87,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: isDarkTheme ? Colors.grey[400] : Colors.grey[600],
        ),
        prefixIcon: Icon(
          icon,
          color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
        ),
        filled: true,
        fillColor: isDarkTheme ? const Color(0xFF0F1A1A) : Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDarkTheme ? Colors.grey[800]! : Colors.grey[200]!,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
            width: 2,
          ),
        ),
      ),
      validator: (value) => value!.isEmpty ? 'Введите $label' : null,
      keyboardType: keyboardType,
    );
  }
}