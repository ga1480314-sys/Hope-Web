package textwarrior.common;

/* JADX INFO: loaded from: classes3.dex */
public class ColorSchemeDark extends ColorScheme {
    private static final int BEIGE = -2639235;
    private static final int DARK_GREY = -10461088;
    private static final int FLUORESCENT_YELLOW = -1052269;
    private static final int JUNGLE_GREEN = -10450098;
    private static final int LIGHT_GREY = -2894893;
    private static final int MARINE = -11100970;
    private static final int OCEAN_BLUE = -14326891;
    private static final int OFF_BLACK = -16514044;
    private static final int OFF_WHITE = -3091757;
    private static final int PEACH = -2712187;

    @Override // textwarrior.common.ColorScheme
    public boolean isDark() {
        return true;
    }

    public ColorSchemeDark() {
        setColor(ColorScheme.Colorable.FOREGROUND, -1);
        setColor(ColorScheme.Colorable.BACKGROUND, -14606047);
        setColor(ColorScheme.Colorable.SELECTION_FOREGROUND, -2039584);
        setColor(ColorScheme.Colorable.SELECTION_BACKGROUND, -9079435);
        setColor(ColorScheme.Colorable.LINE_HIGHLIGHT, 369098751);
        setColor(ColorScheme.Colorable.NON_PRINTING_GLYPH, -7753503);
        setColor(ColorScheme.Colorable.COMMENT, -4342339);
        setColor(ColorScheme.Colorable.KEYWORD, -689152);
        setColor(ColorScheme.Colorable.NUMBER, -7617718);
        setColor(ColorScheme.Colorable.STRING, -1499549);
        setColor(ColorScheme.Colorable.SECONDARY, -24513);
    }
}
