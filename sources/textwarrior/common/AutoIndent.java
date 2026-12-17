package textwarrior.common;

import java.io.IOException;
import java.io.StringReader;

/* JADX INFO: loaded from: classes3.dex */
public class AutoIndent {
    public static int createAutoIndent(CharSequence charSequence) {
        CLexer cLexer = new CLexer(new StringReader(charSequence.toString()));
        int iIndent = 0;
        while (true) {
            try {
                CType cTypeYylex = cLexer.yylex();
                if (cTypeYylex == null) {
                    break;
                }
                iIndent = cLexer.yytext().equals("switch") ? iIndent + 1 : iIndent + indent(cTypeYylex);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
        return iIndent;
    }

    /* JADX INFO: renamed from: textwarrior.common.AutoIndent$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$textwarrior$common$CType;

        static {
            int[] iArr = new int[CType.values().length];
            $SwitchMap$textwarrior$common$CType = iArr;
            try {
                iArr[CType.LBRACK.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$textwarrior$common$CType[CType.LPAREN.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$textwarrior$common$CType[CType.LBRACE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private static int indent(CType cType) {
        int i = AnonymousClass1.$SwitchMap$textwarrior$common$CType[cType.ordinal()];
        return (i == 1 || i == 2 || i == 3) ? 2 : 0;
    }

    private static char[] createIndent(int i) {
        if (i < 0) {
            return new char[0];
        }
        char[] cArr = new char[i];
        for (int i2 = 0; i2 < i; i2++) {
            cArr[i2] = ' ';
        }
        return cArr;
    }
}
