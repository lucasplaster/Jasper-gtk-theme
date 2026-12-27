# Jasper One Dark Pro

Variante do [Jasper](https://github.com/vinceliuice/Jasper-gtk-theme) com a paleta do [Adwaita One Dark](https://github.com/lonr/adwaita-one-dark). O modo escuro usa janelas em `#282c34`, conteúdo em `#21252b`, texto em `#abb2bf` e destaque em `#4d78cc`. O modo claro é uma adaptação própria com fundo em `#e9edf4` e texto em `#282c34`.

## Instalação pelo pacote pronto

Extraia o arquivo em uma pasta temporária. Copie para `~/.themes/` as pastas desejadas, preservando o nome de cada uma. Se houver uma instalação anterior com o mesmo nome, guarde uma cópia antes de substituí-la.

| Pasta | Aparência |
| --- | --- |
| Jasper-Dark-OneDark | Escura |
| Jasper-Light-OneDark | Clara |
| Jasper-OneDark | Conteúdo claro e barra de título escura |

As pastas com sufixos `-hdpi` e `-xhdpi` são complementos do Xfwm. No GNOME, escolha a variante em Ajustes → Aparência, nas opções de aplicativos legados e Shell. Para esta última, ative [User Themes](https://extensions.gnome.org/extension/19/user-themes/). Reabra os aplicativos.

## Instalação pelo código-fonte no Fedora

Na raiz do repositório, instale a dependência e execute o instalador como usuário comum.

```bash
sudo dnf install sassc
./install.sh --tweaks onedark
```

Para instalar somente a variante escura, use `./install.sh -c dark --tweaks onedark`. Para o tamanho compacto, acrescente `-s compact`. A opção `-d` escolhe o diretório de destino. O instalador substitui a pasta da variante de mesmo nome.

Para usar também o CSS escuro nos aplicativos que leem a configuração GTK 4 do usuário, use `./install.sh -c dark --tweaks onedark -l`. Essa opção é global para o usuário e troca links em `~/.config/gtk-4.0/`. Guarde os links atuais antes de trocá-los. Arquivos ou diretórios reais já existentes nesse caminho bloqueiam a troca. Aplicativos Flatpak podem ignorar o tema.

Para retirar os links do One Dark, use `./install.sh --tweaks onedark -u -l`. Para desinstalar as variantes One Dark, selecione outro tema e execute `./install.sh --tweaks onedark -u`. Restaure eventuais links anteriores manualmente.

## Manutenção e distribuição

- Edite a paleta em `src/sass/_color-palette-onedark.scss`. As cores por componente ficam em `src/sass/_colors.scss`, `src/sass/gtk/_onedark.scss` e `src/sass/gnome-shell/_onedark.scss`.
- O arquivo `src/sass/gtk/nautilus-pathbar.css` é anexado sem processamento pelo Sass ao final de cada saída GTK 3 e 4 em todas as variantes. O texto da pasta atual é branco inclusive no modo claro. O contraste pode variar conforme o fundo da barra.
- Execute `./build.sh --tweaks onedark` para gerar CSS em `src/main/`. Use os scripts do projeto para que o bloco final seja incluído.
- Os PNGs já vêm compilados. Para recriar os controles GTK após alterar a paleta, use `./tools/render-onedark.sh` com Inkscape 1.4. Confira também os SVGs em `src/assets/{gnome-shell,cinnamon}/theme-OneDark/` e o GTK 2 em `gtkrc.sh`.
- O azul padrão tem recursos próprios. Outros destaques explícitos reutilizam os recursos Jasper da cor escolhida. As miniaturas e a arte do Xfwm e Metacity vêm do Jasper. O instalador usa os estilos de Shell 48 do projeto para GNOME 48 e posteriores.
- Com Bash, sassc, Python 3, tar e xz, execute `./release/onedark.sh`. O processo verifica as cores, os recursos locais e o bloco final do Nautilus e cria `release/Jasper-OneDark.tar.xz` em ambiente isolado.
- Em GitHub Actions, execute **Jasper One Dark Pro** manualmente para obter um artefato de teste. Pull requests também são validados. Enviar uma tag como `onedark-v1.0.0` publica uma release com o pacote quando o workflow tem permissão de escrita. O fluxo original de distribuição continua em `release/make-release.sh`.

O código original e as alterações do fork seguem a licença do projeto. Consulte `LICENSE` e os avisos nos arquivos-fonte.
