import 'package:flutter/material.dart';

import 'custom_container.dart';

class ChoicesSelector<T> extends StatelessWidget {
  const ChoicesSelector({
    super.key,
    required this.onChoiceChange,
    required this.choices,
    required this.currentChoice,
    required this.getTitle,
  });

  final ValueChanged<T> onChoiceChange;
  final List<T> choices;
  final T? currentChoice;
  final String Function(T choice) getTitle;

  @override
  Widget build(BuildContext context) {
    const spacing = 8.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth =
            (constraints.maxWidth - spacing * (choices.length - 1)) /
            choices.length;

        return Wrap(
          spacing: spacing,
          children: choices.map((choice) {
            return SizedBox(
              width: itemWidth,
              child: GestureDetector(
                onTap: () => onChoiceChange(choice),
                child: CustomContainer(
                  isSelected: currentChoice == choice,
                  title: getTitle(choice),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
