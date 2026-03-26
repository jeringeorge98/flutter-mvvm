import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final VoidCallback callback;
  final bool loading;
  final String title;

  const RoundButton({
    super.key,
    required this.callback,
    this.loading = false,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: callback,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: loading ? Colors.grey : Theme.of(context).primaryColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: loading
              ? const CircularProgressIndicator(color: Colors.white)
              : Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }
}
