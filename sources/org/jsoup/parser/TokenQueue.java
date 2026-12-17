package org.jsoup.parser;

import org.jsoup.helper.Validate;
import org.jsoup.internal.StringUtil;

/* JADX INFO: loaded from: classes3.dex */
public class TokenQueue {
    private static final char ESC = '\\';
    private int pos = 0;
    private String queue;
    private static final String[] ElementSelectorChars = {"*|", "|", "_", "-"};
    private static final String[] CssIdentifierChars = {"-", "_"};

    public TokenQueue(String str) {
        Validate.notNull(str);
        this.queue = str;
    }

    public boolean isEmpty() {
        return remainingLength() == 0;
    }

    private int remainingLength() {
        return this.queue.length() - this.pos;
    }

    public void addFirst(String str) {
        this.queue = str + this.queue.substring(this.pos);
        this.pos = 0;
    }

    public boolean matches(String str) {
        return this.queue.regionMatches(true, this.pos, str, 0, str.length());
    }

    public boolean matchesAny(String... strArr) {
        for (String str : strArr) {
            if (matches(str)) {
                return true;
            }
        }
        return false;
    }

    public boolean matchesAny(char... cArr) {
        if (isEmpty()) {
            return false;
        }
        for (char c : cArr) {
            if (this.queue.charAt(this.pos) == c) {
                return true;
            }
        }
        return false;
    }

    public boolean matchChomp(String str) {
        if (!matches(str)) {
            return false;
        }
        this.pos += str.length();
        return true;
    }

    public boolean matchesWhitespace() {
        return !isEmpty() && StringUtil.isWhitespace(this.queue.charAt(this.pos));
    }

    public boolean matchesWord() {
        return !isEmpty() && Character.isLetterOrDigit(this.queue.charAt(this.pos));
    }

    public void advance() {
        if (isEmpty()) {
            return;
        }
        this.pos++;
    }

    public char consume() {
        String str = this.queue;
        int i = this.pos;
        this.pos = i + 1;
        return str.charAt(i);
    }

    public void consume(String str) {
        if (!matches(str)) {
            throw new IllegalStateException("Queue did not match expected sequence");
        }
        int length = str.length();
        if (length > remainingLength()) {
            throw new IllegalStateException("Queue not long enough to consume sequence");
        }
        this.pos += length;
    }

    public String consumeTo(String str) {
        int iIndexOf = this.queue.indexOf(str, this.pos);
        if (iIndexOf != -1) {
            String strSubstring = this.queue.substring(this.pos, iIndexOf);
            this.pos += strSubstring.length();
            return strSubstring;
        }
        return remainder();
    }

    public String consumeToIgnoreCase(String str) {
        int i = this.pos;
        String strSubstring = str.substring(0, 1);
        boolean zEquals = strSubstring.toLowerCase().equals(strSubstring.toUpperCase());
        while (!isEmpty() && !matches(str)) {
            if (zEquals) {
                int iIndexOf = this.queue.indexOf(strSubstring, this.pos);
                int i2 = this.pos;
                int i3 = iIndexOf - i2;
                if (i3 == 0) {
                    this.pos = i2 + 1;
                } else if (i3 < 0) {
                    this.pos = this.queue.length();
                } else {
                    this.pos = i2 + i3;
                }
            } else {
                this.pos++;
            }
        }
        return this.queue.substring(i, this.pos);
    }

    public String consumeToAny(String... strArr) {
        int i = this.pos;
        while (!isEmpty() && !matchesAny(strArr)) {
            this.pos++;
        }
        return this.queue.substring(i, this.pos);
    }

    public String chompTo(String str) {
        String strConsumeTo = consumeTo(str);
        matchChomp(str);
        return strConsumeTo;
    }

    public String chompToIgnoreCase(String str) {
        String strConsumeToIgnoreCase = consumeToIgnoreCase(str);
        matchChomp(str);
        return strConsumeToIgnoreCase;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x007b A[LOOP:0: B:3:0x0009->B:44:0x007b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:46:0x0055 A[EDGE_INSN: B:46:0x0055->B:38:0x0055 BREAK  A[LOOP:0: B:3:0x0009->B:44:0x007b], SYNTHETIC] */
    public String chompBalanced(char c, char c2) {
        int i = -1;
        int i2 = -1;
        char c3 = 0;
        boolean z = false;
        boolean z2 = false;
        int i3 = 0;
        boolean z3 = false;
        while (!isEmpty()) {
            char cConsume = consume();
            if (c3 != '\\') {
                if (cConsume == '\'' && cConsume != c && !z) {
                    z2 = !z2;
                } else if (cConsume == '\"' && cConsume != c && !z2) {
                    z = !z;
                }
                if (!z2 && !z && !z3) {
                    if (cConsume == c) {
                        i3++;
                        if (i == -1) {
                            i = this.pos;
                        }
                    } else if (cConsume == c2) {
                        i3--;
                    }
                }
                if (i3 <= 0) {
                    break;
                }
                c3 = cConsume;
            } else if (cConsume == 'Q') {
                z3 = true;
            } else if (cConsume == 'E') {
                z3 = false;
            }
            if (i3 > 0 && c3 != 0) {
                i2 = this.pos;
            }
            if (i3 <= 0) {
                break;
                break;
            }
            c3 = cConsume;
        }
        String strSubstring = i2 >= 0 ? this.queue.substring(i, i2) : "";
        if (i3 > 0) {
            Validate.fail("Did not find balanced marker at '" + strSubstring + "'");
        }
        return strSubstring;
    }

    public static String unescape(String str) {
        StringBuilder sbBorrowBuilder = StringUtil.borrowBuilder();
        char c = 0;
        for (char c2 : str.toCharArray()) {
            if (c2 == '\\') {
                if (c == '\\') {
                    sbBorrowBuilder.append(c2);
                    c = 0;
                }
            } else {
                sbBorrowBuilder.append(c2);
            }
            c = c2;
        }
        return StringUtil.releaseBuilder(sbBorrowBuilder);
    }

    public static String escapeCssIdentifier(String str) {
        StringBuilder sbBorrowBuilder = StringUtil.borrowBuilder();
        TokenQueue tokenQueue = new TokenQueue(str);
        while (!tokenQueue.isEmpty()) {
            if (tokenQueue.matchesCssIdentifier(ElementSelectorChars)) {
                sbBorrowBuilder.append(tokenQueue.consume());
            } else {
                sbBorrowBuilder.append(ESC).append(tokenQueue.consume());
            }
        }
        return StringUtil.releaseBuilder(sbBorrowBuilder);
    }

    public boolean consumeWhitespace() {
        boolean z = false;
        while (matchesWhitespace()) {
            this.pos++;
            z = true;
        }
        return z;
    }

    public String consumeWord() {
        int i = this.pos;
        while (matchesWord()) {
            this.pos++;
        }
        return this.queue.substring(i, this.pos);
    }

    public String consumeElementSelector() {
        return consumeEscapedCssIdentifier(ElementSelectorChars);
    }

    public String consumeCssIdentifier() {
        return consumeEscapedCssIdentifier(CssIdentifierChars);
    }

    private String consumeEscapedCssIdentifier(String... strArr) {
        int i = this.pos;
        boolean z = false;
        while (!isEmpty()) {
            if (this.queue.charAt(this.pos) == '\\' && remainingLength() > 1) {
                this.pos += 2;
                z = true;
            } else {
                if (!matchesCssIdentifier(strArr)) {
                    break;
                }
                this.pos++;
            }
        }
        String strSubstring = this.queue.substring(i, this.pos);
        return z ? unescape(strSubstring) : strSubstring;
    }

    private boolean matchesCssIdentifier(String... strArr) {
        return matchesWord() || matchesAny(strArr);
    }

    public String remainder() {
        String strSubstring = this.queue.substring(this.pos);
        this.pos = this.queue.length();
        return strSubstring;
    }

    public String toString() {
        return this.queue.substring(this.pos);
    }
}
