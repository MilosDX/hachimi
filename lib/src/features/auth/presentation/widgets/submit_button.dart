import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  final bool enabled;
  final bool loading;
  final VoidCallback onPressed;
  const SubmitButton({
    super.key,
    required this.enabled,
    required this.loading,
    required this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: enabled && !loading ? onPressed : null,
        child: loading
            ? const SizedBox(
                height: 20, width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Text('Login'),
      ),
    );
  }
}
