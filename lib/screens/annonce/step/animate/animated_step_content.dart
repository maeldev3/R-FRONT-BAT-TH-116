import 'package:flutter/material.dart';

class AnimatedStepContent extends StatelessWidget {
  final Widget child;
  final bool isVisible;

  const AnimatedStepContent({
    Key? key,
    required this.child,
    required this.isVisible,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 500), // Durée pour fluidité
      curve: Curves.easeInOut, // Courbe naturelle pour l'animation
      opacity: isVisible ? 1.0 : 0.0, // Gère la visibilité par l'opacité
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        transitionBuilder: (Widget child, Animation<double> animation) {
          // Animation combinée avec fade, scale, slide, et fade-out-left améliorés
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.85, end: 1.0).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic, // Effet de rebond sur l'entrée
                ),
              ),
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: isVisible
                      ? const Offset(
                          0.0, 0.2) // Départ légèrement en bas pour l'entrée
                      : const Offset(
                          -1.0, 0.0), // Départ vers la gauche pour la sortie
                  end: Offset.zero, // Atteint la position finale (zéro)
                ).animate(CurvedAnimation(
                  parent: animation,
                  curve: isVisible
                      ? Curves.easeOut
                      : Curves.easeIn, // Transition douce pour l'entrée/sortie
                )),
                child: child,
              ),
            ),
          );
        },
        child: isVisible ? child : const SizedBox.shrink(),
      ),
    );
  }
}
