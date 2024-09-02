import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/light_colors.dart';

import '../theme/dark_colors.dart';

extension CustomColorScheme on ColorScheme {
  Color get colorPrimary {
    if (brightness == Brightness.light) {
      return LightColors.colorPrimary;
    } else {
      return DarkColors.colorPrimary;
    }
  }

  Color get colorSecondary {
    if (brightness == Brightness.light) {
      return LightColors.colorSecondary;
    } else {
      return DarkColors.colorSecondary;
    }
  }

  Color get colorTertiary {
    if (brightness == Brightness.light) {
      return LightColors.colorTertiary;
    } else {
      return DarkColors.colorTertiary;
    }
  }

  Color get colorHighlight {
    if (brightness == Brightness.light) {
      return LightColors.colorHighlight;
    } else {
      return DarkColors.colorHighlight;
    }
  }

  Color get colorHelp {
    if (brightness == Brightness.light) {
      return LightColors.colorHelp;
    } else {
      return DarkColors.colorHelp;
    }
  }

  Color get colorWarning {
    if (brightness == Brightness.light) {
      return LightColors.colorWarning;
    } else {
      return DarkColors.colorWarning;
    }
  }

  Color get colorSuccess {
    if (brightness == Brightness.light) {
      return LightColors.colorSuccess;
    } else {
      return DarkColors.colorSuccess;
    }
  }

  Color get colorFocus {
    if (brightness == Brightness.light) {
      return LightColors.colorFocus;
    } else {
      return DarkColors.colorFocus;
    }
  }

  Color get colorTextBody {
    if (brightness == Brightness.light) {
      return LightColors.colorTextBody;
    } else {
      return DarkColors.colorTextBody;
    }
  }

  Color get colorTextTitle {
    if (brightness == Brightness.light) {
      return LightColors.colorTextTitle;
    } else {
      return DarkColors.colorTextTitle;
    }
  }

  Color get colorTextSubtitle {
    if (brightness == Brightness.light) {
      return LightColors.colorTextSubtitle;
    } else {
      return DarkColors.colorTextSubtitle;
    }
  }

  Color get colorTextDisabled {
    if (brightness == Brightness.light) {
      return LightColors.colorTextDisabled;
    } else {
      return DarkColors.colorTextDisabled;
    }
  }

  Color get colorTextHelp {
    if (brightness == Brightness.light) {
      return LightColors.colorTextHelp;
    } else {
      return DarkColors.colorTextHelp;
    }
  }

  Color get colorTextWarning {
    if (brightness == Brightness.light) {
      return LightColors.colorTextWarning;
    } else {
      return DarkColors.colorTextWarning;
    }
  }

  Color get colorTextSuccess {
    if (brightness == Brightness.light) {
      return LightColors.colorTextSuccess;
    } else {
      return DarkColors.colorTextSuccess;
    }
  }

  Color get colorTextInverse {
    if (brightness == Brightness.light) {
      return LightColors.colorTextInverse;
    } else {
      return DarkColors.colorTextInverse;
    }
  }

  Color get colorTextFocus {
    if (brightness == Brightness.light) {
      return LightColors.colorTextFocus;
    } else {
      return DarkColors.colorTextFocus;
    }
  }

  Color get colorBackgroundPrimary {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundPrimary;
    } else {
      return DarkColors.colorBackgroundPrimary;
    }
  }

  Color get colorBackgroundSecondary {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundSecondary;
    } else {
      return DarkColors.colorBackgroundSecondary;
    }
  }

  Color get colorBackgroundTertiary {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundTertiary;
    } else {
      return DarkColors.colorBackgroundTertiary;
    }
  }

  Color get colorBackgroundDisabled {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundDisabled;
    } else {
      return DarkColors.colorBackgroundDisabled;
    }
  }

  Color get colorBackgroundHelp {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundHelp;
    } else {
      return DarkColors.colorBackgroundHelp;
    }
  }

  Color get colorBackgroundWarning {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundWarning;
    } else {
      return DarkColors.colorBackgroundWarning;
    }
  }

  Color get colorBackgroundSuccess {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundSuccess;
    } else {
      return DarkColors.colorBackgroundSuccess;
    }
  }

  Color get colorBackgroundButton {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundButton;
    } else {
      return DarkColors.colorBackgroundButton;
    }
  }

  Color get colorBackgroundFocus {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundFocus;
    } else {
      return DarkColors.colorBackgroundFocus;
    }
  }

  Color get colorBackgroundBottomNav {
    if (brightness == Brightness.light) {
      return LightColors.colorBackgroundBottomNav;
    } else {
      return DarkColors.colorBackgroundBottomNav;
    }
  }

  Color get colorActiveBottomNav {
    if (brightness == Brightness.light) {
      return LightColors.colorActiveBottomNav;
    } else {
      return DarkColors.colorActiveBottomNav;
    }
  }

  Color get colorInactiveBottomNav {
    if (brightness == Brightness.light) {
      return LightColors.colorInactiveBottomNav;
    } else {
      return DarkColors.colorInactiveBottomNav;
    }
  }
}
