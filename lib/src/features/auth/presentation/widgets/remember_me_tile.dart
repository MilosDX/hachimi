import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/login_cubit.dart';
import '../../application/login_state.dart';

class RememberMeTile extends StatelessWidget {
  const RememberMeTile({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        return CheckboxListTile(
          title: const Text('Recordarme'),
          value: state.rememberMe,
          onChanged: (v) => context.read<LoginCubit>().toggleRememberMe(v ?? false),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
        );
      },
    );
  }
}