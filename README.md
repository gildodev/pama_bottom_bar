# pama_bottom_bar

Barra de navegação inferior customizável para Flutter, inspirada no estilo do WhatsApp.  
Permite personalizar cores, ícones, textos e animações para uma navegação fluida, simples e moderna.

---

## Funcionalidades

- Personalização total de cores dos ícones e textos (ativo/inativo)  
- Ícones customizáveis para estados ativo e inativo  
- Animações suaves na transição dos itens selecionados  
- Layout responsivo para diferentes números de abas  
- Fácil integração e customização

---

## Instalação

No seu `pubspec.yaml`, adicione:

```yaml
dependencies:
  pama_bottom_bar: ^0.0.1

E rode:
flutter pub get

Exemplo Básico de Uso
import 'package:flutter/material.dart';
import 'package:pama_bottom_bar/pama_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  final pages = [
    const Center(child: Text('Home')),
    const Center(child: Text('Favoritos')),
    const Center(child: Text('Configurações')),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: pages[currentIndex],
        bottomNavigationBar: PamaBottomBar(
          currentIndex: currentIndex,
          onTap: (index) => setState(() => currentIndex = index),
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          selectedTextColor: Colors.green.shade700,
          unselectedTextColor: Colors.grey.shade600,
          items: [
            PamaBottomBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: const Icon(Icons.home),
              title: const Text('Início'),
            ),
            PamaBottomBarItem(
              icon: const Icon(Icons.favorite_border),
              activeIcon: const Icon(Icons.favorite),
              title: const Text('Favoritos'),
            ),
            PamaBottomBarItem(
              icon: const Icon(Icons.settings_outlined),
              activeIcon: const Icon(Icons.settings),
              title: const Text('Configurações'),
            ),
          ],
        ),
      ),
    );
  }
}


Parâmetros Principais
| Parâmetro             | Descrição                                 | Tipo                          | Padrão                |
| --------------------- | ----------------------------------------- | ----------------------------- | --------------------- |
| `items`               | Lista de itens da barra (ícones e textos) | `List<PamaBottomBarItem>` | obrigatório           |
| `currentIndex`        | Índice do item selecionado                | `int`                         | `0`                   |
| `onTap`               | Callback ao clicar em um item             | `ValueChanged<int>?`          | `null`                |
| `selectedItemColor`   | Cor do ícone selecionado                  | `Color?`                      | Tema primário         |
| `unselectedItemColor` | Cor do ícone não selecionado              | `Color?`                      | Tema ícone padrão     |
| `selectedTextColor`   | Cor do texto selecionado                  | `Color?`                      | `selectedItemColor`   |
| `unselectedTextColor` | Cor do texto não selecionado              | `Color?`                      | `unselectedItemColor` |
| `iconSize`            | Tamanho do ícone                          | `double`                      | `20`                  |
| `duration`            | Duração da animação de transição          | `Duration`                    | `300ms`               |
| `curve`               | Curva da animação                         | `Curve`                       | `Curves.easeOut`      |



Contribuições
Contribuições são bem-vindas! Abra issues ou pull requests no repositório.

Licença
MIT — consulte o arquivo LICENSE para detalhes.

Contato
Gildo Eugénio Nhamirre — gildoeugenio5@gmail.com


---

# 2. Exemplo Completo

Crie uma pasta chamada `example` no seu projeto, e dentro um arquivo `main.dart` com o código do exemplo acima.  

Estrutura:

pama_bottom_bar/
├── lib/
│ └── pama_bottom_bar.dart
├── example/
│ └── main.dart
├── README.md
├── LICENSE
├── pubspec.yaml


---

# 3. Dicas para Documentação (docs/)

Se quiser criar uma pasta `docs` com arquivos Markdown:

- `docs/usage.md` — Guia detalhado de uso e customização  
- `docs/faq.md` — Perguntas frequentes  
- `docs/changelog.md` — Histórico de versões  
- `docs/contributing.md` — Guia para contribuições

Você pode linkar esses arquivos no README e no GitHub.

---

Quer que eu gere os arquivos prontos pra você baixar? Ou quer que eu te ajude a subir isso no GitHub?
