package textwarrior.common;

import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ColorScheme {
    private static final int BLACK = -16777216;
    private static final int BLUE = -16776961;
    private static final int DARK_RED = -6089451;
    private static final int GREEN = -7820664;
    private static final int GREY = -8355712;
    private static final int INDIGO = -14008065;
    private static final int LIGHT_BLUE = -10452737;
    private static final int LIGHT_BLUE2 = -12537601;
    private static final int LIGHT_GREY = -5592406;
    private static final int MAROON = -8388608;
    private static final int OLIVE_GREEN = -12615841;
    private static final int PINK = -3129123;
    private static final int PURPLE = -2276216;
    private static final int RED = -65536;
    private static final int WHITE = -32;
    protected HashMap<Colorable, Integer> _colors = generateDefaultColors();

    public enum Colorable {
        FOREGROUND,
        BACKGROUND,
        SELECTION_FOREGROUND,
        SELECTION_BACKGROUND,
        CARET_FOREGROUND,
        CARET_BACKGROUND,
        CARET_DISABLED,
        LINE_HIGHLIGHT,
        NON_PRINTING_GLYPH,
        COMMENT,
        KEYWORD,
        NAME,
        NUMBER,
        STRING,
        SECONDARY
    }

    public abstract boolean isDark();

    public void setColor(Colorable colorable, int i) {
        this._colors.put(colorable, Integer.valueOf(i));
    }

    public int getColor(Colorable colorable) {
        Integer num = this._colors.get(colorable);
        if (num == null) {
            TextWarriorException.fail("Color not specified for " + colorable);
            return 0;
        }
        return num.intValue();
    }

    public int getTokenColor(int i) {
        Colorable colorable;
        if (i == 0) {
            colorable = Colorable.FOREGROUND;
        } else if (i == 1) {
            colorable = Colorable.KEYWORD;
        } else if (i == 2) {
            colorable = Colorable.SECONDARY;
        } else if (i == 3) {
            colorable = Colorable.NAME;
        } else if (i == 4) {
            colorable = Colorable.NUMBER;
        } else if (i == 30 || i == 40) {
            colorable = Colorable.COMMENT;
        } else if (i == 50 || i == 51) {
            colorable = Colorable.STRING;
        } else {
            TextWarriorException.fail("Invalid token type");
            colorable = Colorable.FOREGROUND;
        }
        return getColor(colorable);
    }

    private HashMap<Colorable, Integer> generateDefaultColors() {
        HashMap<Colorable, Integer> map = new HashMap<>(Colorable.values().length);
        map.put(Colorable.FOREGROUND, -16777216);
        map.put(Colorable.BACKGROUND, -1);
        map.put(Colorable.SELECTION_FOREGROUND, -2039584);
        map.put(Colorable.SELECTION_BACKGROUND, -13975553);
        map.put(Colorable.CARET_FOREGROUND, Integer.valueOf(WHITE));
        map.put(Colorable.CARET_BACKGROUND, Integer.valueOf(LIGHT_BLUE2));
        Colorable colorable = Colorable.CARET_DISABLED;
        Integer numValueOf = Integer.valueOf(GREY);
        map.put(colorable, numValueOf);
        map.put(Colorable.LINE_HIGHLIGHT, 268435456);
        map.put(Colorable.NON_PRINTING_GLYPH, -4342339);
        map.put(Colorable.COMMENT, Integer.valueOf(OLIVE_GREEN));
        map.put(Colorable.KEYWORD, -16738561);
        map.put(Colorable.NAME, numValueOf);
        map.put(Colorable.NUMBER, -1499549);
        map.put(Colorable.STRING, Integer.valueOf(DARK_RED));
        map.put(Colorable.SECONDARY, -16537100);
        return map;
    }
}
