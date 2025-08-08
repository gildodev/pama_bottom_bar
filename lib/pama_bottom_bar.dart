import 'package:flutter/material.dart';

/// Barra de navegação inferior customizada, inspirada no design do WhatsApp.
/// Permite personalizar cores, ícones, textos e comportamento da barra.
///
/// Exige ao menos 2 itens para funcionar corretamente.
///
class PamaBottomBar extends StatelessWidget {
  /// Cria uma barra de navegação inferior.
  ///
  /// [items] Lista de itens que serão exibidos na barra. Deve conter pelo menos 2 elementos.
  /// [backgroundColor] Cor de fundo da barra.
  /// [currentIndex] Índice do item atualmente selecionado.
  /// [onTap] Callback acionado ao tocar em um item, recebe o índice do item.
  /// [selectedItemColor] Cor padrão para o ícone selecionado, se não definido no item.
  /// [unselectedItemColor] Cor padrão para ícone não selecionado, se não definido no item.
  /// [selectedTextColor] Cor do texto para o item selecionado.
  /// [unselectedTextColor] Cor do texto para itens não selecionados.
  /// [selectedColorAlpha] Transparência aplicada ao fundo do item selecionado (0 a 255).
  /// [itemShape] Formato da borda do item (padrão StadiumBorder).
  /// [margin] Espaçamento externo da barra.
  /// [itemPadding] Espaçamento interno de cada item.
  /// [iconSize] Tamanho padrão do ícone.
  /// [textStyle] Estilo de texto padrão para os títulos.
  /// [duration] Duração das animações internas.
  /// [curve] Curva da animação para transições.
  ///
  const PamaBottomBar({
    super.key,
    required this.items,
    this.backgroundColor,
    this.currentIndex = 0,
    this.onTap,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.selectedTextColor,
    this.unselectedTextColor,
    this.selectedColorAlpha = 25,
    this.itemShape = const StadiumBorder(),
    this.margin = const EdgeInsets.all(8),
    this.itemPadding = const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
    this.iconSize = 20,
    this.textStyle,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeOut,
  })  : assert(items.length >= 2, 'A barra precisa de pelo menos 2 itens'),
        assert(currentIndex >= 0 && currentIndex < items.length,
            'currentIndex inválido');

  final List<PamaBottomBarItem> items;
  final int currentIndex;
  final ValueChanged<int>? onTap;
  final Color? backgroundColor;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final Color? selectedTextColor;
  final Color? unselectedTextColor;
  final int selectedColorAlpha;
  final ShapeBorder itemShape;
  final EdgeInsets margin;
  final EdgeInsets itemPadding;
  final double iconSize;
  final TextStyle? textStyle;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = backgroundColor ?? Colors.transparent;

    return ColoredBox(
      color: bgColor,
      child: SafeArea(
        minimum: margin,
        child: Row(
          mainAxisAlignment: items.length <= 2
              ? MainAxisAlignment.spaceEvenly
              : MainAxisAlignment.spaceBetween,
          children: List.generate(items.length, (index) {
            final item = items[index];
            final selected = index == currentIndex;

            // Define as cores a usar, respeitando preferência do item, ou padrão
            final selectedColor =
                item.selectedColor ?? selectedItemColor ?? theme.primaryColor;
            final unselectedColor = item.unselectedColor ??
                unselectedItemColor ??
                theme.iconTheme.color!;
            final selectedTextCol =
                item.selectedTextColor ?? selectedTextColor ?? selectedColor;
            final unselectedTextCol = item.unselectedTextColor ??
                unselectedTextColor ??
                unselectedColor;

            return _PamaBottomBarItemWidget(
              item: item,
              isSelected: selected,
              onTap: () => onTap?.call(index),
              selectedColor: selectedColor,
              unselectedColor: unselectedColor,
              selectedTextColor: selectedTextCol,
              unselectedTextColor: unselectedTextCol,
              selectedColorAlpha: selectedColorAlpha,
              itemShape: itemShape,
              itemPadding: itemPadding,
              iconSize: iconSize,
              textStyle: textStyle,
              duration: duration,
              curve: curve,
            );
          }),
        ),
      ),
    );
  }
}

/// Widget interno que representa um item da barra.
///
/// Controla animações e mudanças visuais baseadas no estado de seleção.
class _PamaBottomBarItemWidget extends StatelessWidget {
  const _PamaBottomBarItemWidget({
    required this.item,
    required this.isSelected,
    required this.onTap,
    required this.selectedColor,
    required this.unselectedColor,
    required this.selectedTextColor,
    required this.unselectedTextColor,
    required this.selectedColorAlpha,
    required this.itemShape,
    required this.itemPadding,
    required this.iconSize,
    required this.textStyle,
    required this.duration,
    required this.curve,
  });

  final PamaBottomBarItem item;
  final bool isSelected;
  final VoidCallback onTap;
  final Color selectedColor;
  final Color unselectedColor;
  final Color selectedTextColor;
  final Color unselectedTextColor;
  final int selectedColorAlpha;
  final ShapeBorder itemShape;
  final EdgeInsets itemPadding;
  final double iconSize;
  final TextStyle? textStyle;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: duration,
      curve: curve,
      // Se quiser ativar fundo com transparência ao item selecionado,
      // descomente a decoração abaixo e ajuste conforme necessário.
      // decoration: ShapeDecoration(
      //   color: Color.lerp(
      //     Colors.transparent,
      //     selectedColor.withAlpha(selectedColorAlpha),
      //     isSelected ? 1 : 0,
      //   ),
      //   shape: itemShape,
      // ),
      padding: itemPadding,
      child: InkWell(
        onTap: onTap,
        customBorder: itemShape,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconTheme(
              data: IconThemeData(
                color: isSelected ? selectedColor : unselectedColor,
                size: iconSize,
              ),
              child: isSelected ? (item.activeIcon ?? item.icon) : item.icon,
            ),
            const SizedBox(height: 4),
            DefaultTextStyle(
              style: textStyle ??
                  TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? selectedTextColor : unselectedTextColor,
                  ),
              child: item.title,
            )
          ],
        ),
      ),
    );
  }
}

/// Representa um item da barra inferior, com ícones e texto personalizáveis.
///
/// Permite definir ícone padrão, ícone ativo (quando selecionado), título,
/// além de cores específicas para estado selecionado e não selecionado.
class PamaBottomBarItem {
  /// Ícone exibido quando o item **não está selecionado**.
  final Widget icon;

  /// Ícone exibido quando o item **está selecionado** (opcional).
  final Widget? activeIcon;

  /// Texto exibido no item.
  final Widget title;

  /// Cor usada para ícone e texto quando o item está **selecionado**.
  final Color? selectedColor;

  /// Cor usada para ícone e texto quando o item está **não selecionado**.
  final Color? unselectedColor;

  /// Cor específica para o texto quando o item está **selecionado**.
  final Color? selectedTextColor;

  /// Cor específica para o texto quando o item está **não selecionado**.
  final Color? unselectedTextColor;

  PamaBottomBarItem({
    required this.icon,
    required this.title,
    this.activeIcon,
    this.selectedColor,
    this.unselectedColor,
    this.selectedTextColor,
    this.unselectedTextColor,
  });
}
