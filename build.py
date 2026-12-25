import base64
from pathlib import Path

R = Path(__file__).resolve().parent
FONTS = (
    ('Jersey 15', '@fontsource/jersey-15/files/jersey-15-latin-400-normal.woff2', '400'),
    ('Figtree Variable', '@fontsource-variable/figtree/files/figtree-latin-wght-normal.woff2', '300 900'),
)


def b64(path):
    return base64.b64encode(path.read_bytes()).decode()


css = ''.join(
    f"@font-face{{font-family:'{name}';src:url(data:font/woff2;base64,{b64(R / 'node_modules' / path)}) format('woff2');font-weight:{weight}}}\n"
    for name, path, weight in FONTS
)
html = (R / 'src/app.html').read_text(encoding='utf-8')
html = html.replace('/*FONTS*/', css).replace('/*BASES*/', 'data:image/png;base64,' + b64(R / 'src/bases.png'))
(R / 'index.html').write_text(html, encoding='utf-8', newline='\n')
print('index.html:', len(html), 'caracteres')
