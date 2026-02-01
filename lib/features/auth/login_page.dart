import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/localization/app_localizations.dart';

// Data models (structured so identifiers can later be primary keys in a backend)
class ContractorRegistration {
  final String commercialRegistrationNumber; // primary identifier
  final String activityCode;
  final String name;
  final String email;
  final String phone;

  ContractorRegistration({
    required this.commercialRegistrationNumber,
    required this.activityCode,
    required this.name,
    required this.email,
    required this.phone,
  });

  Map<String, dynamic> toMap() => {
        'commercialRegistrationNumber': commercialRegistrationNumber,
        'activityCode': activityCode,
        'name': name,
        'email': email,
        'phone': phone,
      };
}

class ClientRegistration {
  final String civilId; // primary identifier
  final String name;
  final String email;
  final String phone;

  ClientRegistration({
    required this.civilId,
    required this.name,
    required this.email,
    required this.phone,
  });

  Map<String, dynamic> toMap() => {
        'civilId': civilId,
        'name': name,
        'email': email,
        'phone': phone,
      };
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  // Registration
  bool _isRegister = false;
  bool _isContractor = true;

  // Contractor fields
  final _crnCtrl = TextEditingController();
  final _activityCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _crnCtrl.dispose();
    _activityCtrl.dispose();
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _submitLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      // Placeholder: wire up to your auth backend (Firebase, REST) later
      final now = DateFormat.yMMMd().format(DateTime.now());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('${AppLocalizations.of(context).t('sign_in')} — ${_emailCtrl.text} · $now')));
    }
  }

  void _submitRegistration() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_isContractor) {
        final contractor = ContractorRegistration(
          commercialRegistrationNumber: _crnCtrl.text.trim(),
          activityCode: _activityCtrl.text.trim(),
          name: _nameCtrl.text.trim(),
          email: _emailCtrl.text.trim(),
          phone: _phoneCtrl.text.trim(),
        );
        // TODO: send `contractor.toMap()` to backend / Firestore using CRN as key
        showDialog(
            context: context,
            builder: (_) => AlertDialog(
                  title: Text(AppLocalizations.of(context).t('register')),
                  content: Text('Contractor saved (demo)\n${contractor.toMap()}'),
                  actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
                ));
      } else {
        final client = ClientRegistration(
          civilId: _crnCtrl.text.trim(),
          name: _nameCtrl.text.trim(),
          email: _emailCtrl.text.trim(),
          phone: _phoneCtrl.text.trim(),
        );
        // TODO: send `client.toMap()` to backend / Firestore using civilId as key
        showDialog(
            context: context,
            builder: (_) => AlertDialog(
                  title: Text(AppLocalizations.of(context).t('register')),
                  content: Text('Client saved (demo)\n${client.toMap()}'),
                  actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
                ));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context).t;
    final isRtl = AppLocalizations.of(context).isRtl;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(t(_isRegister ? 'register' : 'login'))),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ToggleButtons(
                            isSelected: [_isRegister == false, _isRegister == true],
                            onPressed: (i) => setState(() => _isRegister = i == 1),
                            children: [Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text(t('sign_in'))), Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text(t('register')))],
                          ),
                          if (_isRegister)
                            Row(children: [
                              Text('${t('role_switch')}: '),
                              const SizedBox(width: 8),
                              DropdownButton<bool>(
                                  value: _isContractor,
                                  items: [
                                    DropdownMenuItem(value: true, child: Text(t('contractor'))),
                                    DropdownMenuItem(value: false, child: Text(t('client'))),
                                  ],
                                  onChanged: (v) => setState(() => _isContractor = v ?? true))
                            ])
                        ],
                      ),

                      const SizedBox(height: 18),

                      if (!_isRegister) ...[
                        TextFormField(
                          controller: _emailCtrl,
                          decoration: InputDecoration(labelText: t('email')),
                          validator: (v) => (v?.contains('@') ?? false) ? null : 'Invalid email',
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _passwordCtrl,
                          decoration: InputDecoration(labelText: t('password')),
                          obscureText: true,
                          validator: (v) => (v != null && v.length >= 6) ? null : 'Min 6 chars',
                        ),
                        const SizedBox(height: 16),
                        Row(children: [
                          Expanded(child: ElevatedButton(onPressed: _submitLogin, child: Text(t('sign_in')))),
                          const SizedBox(width: 12),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.g_mobiledata),
                            label: Text(t('sign_in_with_google')),
                            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Google Sign-In placeholder'))),
                          )
                        ])
                      ] else ...[
                        // Registration form (contractor or client)
                        if (_isContractor) ...[
                          TextFormField(
                            controller: _crnCtrl,
                            decoration: InputDecoration(labelText: t('commercial_registration_number')),
                            validator: (v) => (v != null && v.isNotEmpty) ? null : 'Required',
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _activityCtrl,
                            decoration: InputDecoration(labelText: t('activity_code')),
                            validator: (v) => (v != null && v.isNotEmpty) ? null : 'Required',
                          ),
                        ] else ...[
                          TextFormField(
                            controller: _crnCtrl,
                            decoration: InputDecoration(labelText: t('civil_id')),
                            validator: (v) => (v != null && v.isNotEmpty) ? null : 'Required',
                          ),
                        ],

                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _nameCtrl,
                          decoration: InputDecoration(labelText: t('name')),
                          validator: (v) => (v != null && v.length >= 2) ? null : 'Required',
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _emailCtrl,
                          decoration: InputDecoration(labelText: t('email')),
                          validator: (v) => (v?.contains('@') ?? false) ? null : 'Invalid',
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _phoneCtrl,
                          decoration: InputDecoration(labelText: t('phone')),
                          validator: (v) => (v != null && v.length >= 6) ? null : 'Invalid',
                        ),

                        const SizedBox(height: 16),
                        Row(children: [
                          Expanded(child: ElevatedButton(onPressed: _submitRegistration, child: Text(t('register')))),
                          const SizedBox(width: 12),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.g_mobiledata),
                            label: Text(t('sign_in_with_google')),
                            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Google Sign-In placeholder'))),
                          )
                        ])
                      ]
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
