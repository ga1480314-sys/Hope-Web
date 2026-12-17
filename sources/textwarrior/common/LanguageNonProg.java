package textwarrior.common;

/* JADX INFO: loaded from: classes3.dex */
public class LanguageNonProg extends Language {
    public static Language _theOne;
    private static final String[] keywords = new String[0];
    private static final char[] operators = new char[0];

    @Override // textwarrior.common.Language
    public boolean isDelimiterA(char c) {
        return false;
    }

    @Override // textwarrior.common.Language
    public boolean isDelimiterB(char c) {
        return false;
    }

    @Override // textwarrior.common.Language
    public boolean isEscapeChar(char c) {
        return false;
    }

    @Override // textwarrior.common.Language
    public boolean isLineAStart(char c) {
        return false;
    }

    @Override // textwarrior.common.Language
    public boolean isLineStart(char c, char c2) {
        return false;
    }

    @Override // textwarrior.common.Language
    public boolean isMultilineEndDelimiter(char c, char c2) {
        return false;
    }

    @Override // textwarrior.common.Language
    public boolean isMultilineStartDelimiter(char c, char c2) {
        return false;
    }

    @Override // textwarrior.common.Language
    public boolean isProgLang() {
        return false;
    }

    public static Language getInstance() {
        if (_theOne == null) {
            _theOne = new LanguageNonProg();
        }
        return _theOne;
    }

    private LanguageNonProg() {
        super.setKeywords(keywords);
        super.setOperators(operators);
    }
}
