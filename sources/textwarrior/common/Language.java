package textwarrior.common;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import kotlin.text.Typography;
import org.apache.commons.codec.language.Soundex;
import org.apache.commons.lang3.ClassUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes3.dex */
public abstract class Language {
    public static final char BACKSPACE = '\b';
    private static final char[] BASIC_C_OPERATORS = {'(', ')', '{', '}', ClassUtils.PACKAGE_SEPARATOR_CHAR, ',', ';', '=', '+', Soundex.SILENT_MARKER, FastIgnoreRule.PATH_SEPARATOR, '*', Typography.amp, '!', '|', ':', '[', ']', Typography.less, Typography.greater, '?', '~', '%', '^'};
    public static final char EOF = 65535;
    public static final String GLYPH_NEWLINE = "↵";
    public static final String GLYPH_SPACE = "·";
    public static final String GLYPH_TAB = "»";
    public static final char NEWLINE = '\n';
    public static final char NULL_CHAR = 0;
    public static final char TAB = '\t';
    private String[] _keyword = new String[0];
    private String[] _name = new String[0];
    protected HashMap<String, Integer> _attrs = new HashMap<>(0);
    protected HashMap<String, Integer> _css = new HashMap<>(0);
    protected HashMap<String, Integer> _names = new HashMap<>(0);
    protected HashMap<String, String[]> _bases = new HashMap<>(0);
    protected HashMap<String, String[]> _basesLower = new HashMap<>(0);
    protected HashMap<String, Integer> _htmlElementsMap = new HashMap<>(0);
    protected HashMap<String, Integer> _keywordsMap = new HashMap<>(0);
    protected HashMap<String, Integer> _myNames = new HashMap<>(0);
    protected HashMap<String, Integer> _myKeywordsMap = new HashMap<>(0);
    protected HashMap<Character, Integer> _operatorsMap = generateOperators(BASIC_C_OPERATORS);
    private ArrayList<String> _userCache = new ArrayList<>();

    public enum Type {
        HTML,
        CSS,
        JS,
        PHP,
        JSON,
        XML,
        TEXT
    }

    public boolean isDelimiterA(char c) {
        return c == '\"';
    }

    public boolean isDelimiterB(char c) {
        return c == '\'';
    }

    public boolean isEscapeChar(char c) {
        return c == '\\';
    }

    public boolean isLineAStart(char c) {
        return c == '#';
    }

    public boolean isLineBStart(char c) {
        return false;
    }

    public boolean isLineStart(char c, char c2) {
        return c == '/' && c2 == '/';
    }

    public boolean isMultilineEndDelimiter(char c, char c2) {
        return c == '*' && c2 == '/';
    }

    public boolean isMultilineStartDelimiter(char c, char c2) {
        return c == '/' && c2 == '*';
    }

    public boolean isProgLang() {
        return true;
    }

    public boolean isSentenceTerminator(char c) {
        return c == '.';
    }

    public boolean isWhitespace(char c) {
        return c == ' ' || c == '\n' || c == '\t' || c == '\r' || c == '\f' || c == 65535;
    }

    public boolean isWordStart(char c) {
        return false;
    }

    public String[] getBasePackage(String str) {
        return this._basesLower.get(str);
    }

    public void addBasePackage(String str, String[] strArr) {
        this._bases.put(str, strArr);
        this._basesLower.put(str, strArr);
    }

    public void removeBasePackage(String str) {
        this._bases.remove(str);
    }

    public void removeBasePackage() {
        this._bases = new HashMap<>(0);
    }

    public final boolean isBasePackage(String str) {
        return this._basesLower.containsKey(str);
    }

    public final boolean isBaseWord(String str, String str2) {
        for (String str3 : this._bases.get(str)) {
            if (str3.equals(str2)) {
                return true;
            }
        }
        return false;
    }

    protected void setOperators(char[] cArr) {
        this._operatorsMap = generateOperators(cArr);
    }

    private HashMap<Character, Integer> generateOperators(char[] cArr) {
        HashMap<Character, Integer> map = new HashMap<>(cArr.length);
        for (char c : cArr) {
            map.put(Character.valueOf(c), 2);
        }
        return map;
    }

    public final boolean isOperator(char c) {
        return this._operatorsMap.containsKey(Character.valueOf(c));
    }

    public String[] getKeywords() {
        return this._keyword;
    }

    public final boolean isKeyword(String str) {
        return this._keywordsMap.containsKey(str);
    }

    public final boolean isHtmlElement(String str) {
        return this._htmlElementsMap.containsKey(str);
    }

    public final boolean isName(String str) {
        return this._names.containsKey(str);
    }

    public final boolean isMyName(String str) {
        return this._myNames.containsKey(str);
    }

    public final boolean isMyKeyword(String str) {
        return this._myKeywordsMap.containsKey(str);
    }

    public final boolean isCss(String str) {
        return this._css.containsKey(str);
    }

    public final boolean isAttr(String str) {
        return this._attrs.containsKey(str);
    }

    public void setKeywords(String[] strArr) {
        this._keyword = new String[strArr.length];
        for (int i = 0; i < strArr.length; i++) {
            this._keyword[i] = strArr[i];
        }
        this._keywordsMap = new HashMap<>(strArr.length);
        for (String str : strArr) {
            this._keywordsMap.put(str, 1);
        }
    }

    public void setMyKeywords(Map map) {
        this._myKeywordsMap = (HashMap) map;
    }

    public void setMyNames(Map map) {
        this._myNames = (HashMap) map;
    }

    public void setHtmlElements(Map map) {
        this._htmlElementsMap = (HashMap) map;
    }

    public String[] getNames() {
        return this._name;
    }

    public HashMap<String, Integer> getNamesMap() {
        return this._names;
    }

    public HashMap<String, Integer> getCssMap() {
        return this._css;
    }

    public HashMap<String, Integer> getMyKeywordsMap() {
        return this._myKeywordsMap;
    }

    public HashMap<String, Integer> getMyNamesMap() {
        return this._myNames;
    }

    public void setNames(String[] strArr) {
        this._name = strArr;
        ArrayList arrayList = new ArrayList();
        this._names = new HashMap<>(strArr.length);
        for (int i = 0; i < strArr.length; i++) {
            if (!arrayList.contains(strArr[i])) {
                arrayList.add(strArr[i]);
            }
            this._names.put(strArr[i], 3);
        }
        String[] strArr2 = new String[arrayList.size()];
        this._name = strArr2;
        arrayList.toArray(strArr2);
    }

    public void setCss(Map map) {
        this._css = (HashMap) map;
    }

    public void setAttrs(Map map) {
        this._attrs = (HashMap) map;
    }

    private boolean contains(String[] strArr, String str) {
        for (String str2 : strArr) {
            if (str2.equals(str)) {
                return true;
            }
        }
        return false;
    }

    private boolean contains(ArrayList<String> arrayList, String str) {
        Iterator<String> it = arrayList.iterator();
        while (it.hasNext()) {
            if (it.next().equals(str)) {
                return true;
            }
        }
        return false;
    }
}
