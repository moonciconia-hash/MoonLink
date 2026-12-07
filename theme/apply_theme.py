"""Apply the MoonLink visual-only theme to pinned RustDesk 1.5.4."""
from pathlib import Path
import argparse

def exactly(text, old, new, n=1):
    if text.count(old) != n:
        raise ValueError(f'Unexpected source structure: {old!r}; expected {n}')
    return text.replace(old, new)

def transform(main):
    if "import 'lunar_theme.dart';" in main:
        raise ValueError('Theme already applied')
    main = exactly(main, "import 'common.dart';", "import 'common.dart';\nimport 'lunar_theme.dart';")
    for mode in ('light', 'dark'):
        anchor = f'MyTheme.{mode}Theme,'
        main = exactly(main, anchor, f'lunarTheme(MyTheme.{mode}Theme),', 2)
    main = exactly(main, 'child = botToastBuilder(context, child);\n        return child;',
        'child = botToastBuilder(context, child);\n        if (isWindows && (desktopType == DesktopType.remote || desktopType == DesktopType.fileTransfer)) {\n          return LunarEdge(child: child ?? const SizedBox.shrink());\n        }\n        return child;')
    return main

def apply(root):
    target = root / 'flutter/lib/main.dart'
    theme = target.with_name('lunar_theme.dart')
    if theme.exists():
        raise ValueError('Theme exists; use a clean upstream checkout')
    original = target.read_text(encoding='utf-8')
    modified = transform(original)
    theme.write_bytes(Path(__file__).with_name('lunar_theme.dart').read_bytes())
    target.write_text(modified, encoding='utf-8')
    print('MoonLink visual theme applied. Native engine and permissions unchanged.')

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', type=Path)
    apply(parser.parse_args().source)
