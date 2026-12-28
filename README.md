# CAD Elétrico

**Aplicação simples de desenho vetorial de Planta Elétrica básica para projetos residenciais**

Autor: Vagner Fonseca · Contato: <vagner@vagner.net.br>

Editor visual de planta elétrica residencial e de quadro (QDC), que roda no navegador. Abre em branco e traz dois modelos de uso no menu **Arquivo**: *casa esquemática* e *Casa Tinguá*.

## Usar
- **Arquivo único:** abra `cad-eletrico.html` em qualquer navegador; funciona sozinho, sem os outros arquivos.
- **Sem instalar:** baixe o repositório (Code > Download ZIP), extraia e abra `1 - ABRIR AQUI.html`.
- **Atalho no Windows:** `2 - Instalar no Windows.bat`.
- **Linux:** `sh sistema/instalar-linux.sh`. **macOS:** `sh sistema/iniciar-mac.command`. Ambos usam Python 3.

## Recursos
Cômodos em vários formatos, paredes, portas, janelas, móveis, pontos elétricos, eletrodutos e conduítes, circuitos numerados, montagem do QDC, exportação em PNG/JPG/SVG (A4) e projetos em `.json`. Veja [a documentação](docs/documentacao.pdf).

## Publicar no GitHub Pages
1. Crie um repositório e envie estes arquivos para o branch `main`.
2. Em **Settings > Pages > Source**, escolha **GitHub Actions**.
3. Em **Actions**, rode "Publicar no GitHub Pages" (ou faça um novo push). O endereço aparece no resultado.

## Estrutura
| Pasta | Conteúdo |
|---|---|
| `cad-eletrico.html` | o programa em um único arquivo |
| `app/` | o programa (PWA) |
| `sistema/` | atalhos e instaladores |
| `exemplos/` | os dois modelos em `.json` |
| `docs/` | documentação |

## Aviso
Os alertas são simplificados e **não garantem conformidade com a NBR 5410**. Um profissional habilitado deve conferir o projeto. Os modelos têm medidas aproximadas.

## Licença
Copyright (C) 2026 Vagner Fonseca.

Software livre sob a [GNU AGPL versão 3 ou posterior](LICENSE), distribuído sem qualquer garantia.
