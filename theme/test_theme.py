import unittest
from apply_theme import transform

class ThemePatchTests(unittest.TestCase):
    def fixture(self):
        return "import 'common.dart';\n" + ('theme: MyTheme.lightTheme,\ndarkTheme: MyTheme.darkTheme,\n' * 2) + 'child = botToastBuilder(context, child);\n        return child;'
    def test_theme_roots_and_session_border(self):
        result = transform(self.fixture())
        self.assertEqual(result.count('lunarTheme(MyTheme.'), 4)
        self.assertIn('LunarEdge(child: child ?? const SizedBox.shrink())', result)
        self.assertIn('DesktopType.fileTransfer', result)
        self.assertIn('DesktopType.remote', result)
    def test_wrong_version_fails(self):
        with self.assertRaises(ValueError):
            transform(self.fixture().replace('MyTheme.lightTheme,', 'other,'))
    def test_no_double_patch(self):
        with self.assertRaises(ValueError):
            transform(transform(self.fixture()))

if __name__ == '__main__':
    unittest.main()
