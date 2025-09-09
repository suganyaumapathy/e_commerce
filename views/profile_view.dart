import 'package:flutter/material.dart';

class ProfileView extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String? userPhone;
  final String? userAddress;

  const ProfileView({
    super.key,
    required this.userName,
    required this.userEmail,
    this.userPhone,
    this.userAddress,
  });

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;

  bool _editing = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.userName);
    _emailController = TextEditingController(text: widget.userEmail);
    _phoneController = TextEditingController(text: widget.userPhone ?? "");
    _addressController = TextEditingController(text: widget.userAddress ?? "");
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _toggleEditing() {
    setState(() {
      if (_editing) {
        if (_formKey.currentState!.validate()) {
          _editing = false;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile saved.')),
          );
        }
      } else {
        _editing = true;
      }
    });
  }

  void _cancelEditing() {
    setState(() {
      _editing = false;
      _nameController.text = widget.userName;
      _emailController.text = widget.userEmail;
      _phoneController.text = widget.userPhone ?? "";
      _addressController.text = widget.userAddress ?? "";
    });
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool enabled = false,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: enabled ? const OutlineInputBorder() : InputBorder.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          if (_editing)
            IconButton(
              icon: const Icon(Icons.cancel),
              onPressed: _cancelEditing,
              tooltip: "Cancel",
            ),
          IconButton(
            icon: Icon(_editing ? Icons.save : Icons.edit),
            onPressed: _toggleEditing,
            tooltip: _editing ? "Save" : "Edit",
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                    'https://randomuser.me/api/portraits/men/1.jpg'),
              ),
              const SizedBox(height: 24),
              _buildTextField(
                label: "Name",
                controller: _nameController,
                enabled: _editing,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Name cannot be empty";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              _buildTextField(
                label: "Email",
                controller: _emailController,
                enabled: _editing,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Email cannot be empty";
                  }
                  if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(value)) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              _buildTextField(
                label: "Phone",
                controller: _phoneController,
                enabled: _editing,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (_editing) {
                    if (value == null || value.trim().isEmpty) {
                      return "Phone cannot be empty";
                    }
                    if (!RegExp(r'^\+?\d{7,15}$').hasMatch(value)) {
                      return "Enter a valid phone number";
                    }
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              _buildTextField(
                label: "Address",
                controller: _addressController,
                enabled: _editing,
                keyboardType: TextInputType.streetAddress,
                maxLines: 3,
                validator: (value) {
                  if (_editing && (value == null || value.trim().isEmpty)) {
                    return "Address cannot be empty";
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
