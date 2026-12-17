package textwarrior.common;

import android.graphics.Rect;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class Lexer {
    public static final int DOUBLE_SYMBOL_DELIMITED_MULTILINE = 40;
    public static final int DOUBLE_SYMBOL_LINE = 30;
    public static final int KEYWORD = 1;
    public static final int NAME = 3;
    public static final int NORMAL = 0;
    public static final int NUMBER = 4;
    public static final int OPERATOR = 2;
    public static final int SINGLE_SYMBOL_DELIMITED_A = 50;
    public static final int SINGLE_SYMBOL_DELIMITED_B = 51;
    public static final int SINGLE_SYMBOL_LINE_A = 20;
    public static final int SINGLE_SYMBOL_LINE_B = 21;
    public static final int SINGLE_SYMBOL_WORD = 10;
    public static final int UNKNOWN = -1;
    public static Language _globalLanguage = LanguageNonProg.getInstance();
    private static ArrayList<Rect> mLines = new ArrayList<>();
    LexCallback _callback;
    private DocumentProvider _hDoc;
    private LexThread _workerThread = null;

    public interface LexCallback {
        void lexDone(List<Pair> list);
    }

    public static synchronized void setLanguage(Language language) {
        _globalLanguage = language;
    }

    public static synchronized Language getLanguage() {
        return _globalLanguage;
    }

    public Lexer(LexCallback lexCallback) {
        this._callback = lexCallback;
    }

    public void tokenize(DocumentProvider documentProvider, Language.Type type) {
        if (getLanguage().isProgLang()) {
            setDocument(new DocumentProvider(documentProvider));
            LexThread lexThread = this._workerThread;
            if (lexThread == null) {
                LexThread lexThread2 = new LexThread(this);
                this._workerThread = lexThread2;
                lexThread2.start();
                return;
            }
            lexThread.restart();
        }
    }

    void tokenizeDone(List<Pair> list) {
        LexCallback lexCallback = this._callback;
        if (lexCallback != null) {
            lexCallback.lexDone(list);
        }
        this._workerThread = null;
    }

    public void cancelTokenize() {
        LexThread lexThread = this._workerThread;
        if (lexThread != null) {
            lexThread.abort();
            this._workerThread = null;
        }
    }

    public synchronized void setDocument(DocumentProvider documentProvider) {
        this._hDoc = documentProvider;
    }

    public synchronized DocumentProvider getDocument() {
        return this._hDoc;
    }

    private class LexThread extends Thread {
        private final Lexer _lexManager;
        private List<Pair> _tokens;
        private boolean rescan = false;
        private final Flag _abort = new Flag();

        public LexThread(Lexer lexer) {
            this._lexManager = lexer;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            do {
                this.rescan = false;
                this._abort.clear();
                tokenize();
            } while (this.rescan);
            if (this._abort.isSet()) {
                return;
            }
            this._lexManager.tokenizeDone(this._tokens);
        }

        public void restart() {
            this.rescan = true;
            this._abort.set();
        }

        public void abort() {
            this._abort.set();
        }

        public void tokenize() {
            DocumentProvider document = Lexer.this.getDocument();
            Language language = Lexer.getLanguage();
            ArrayList arrayList = new ArrayList();
            if (!language.isProgLang()) {
                arrayList.add(new Pair(0, 0));
                this._tokens = arrayList;
                return;
            }
            CLexer cLexer = new CLexer(new StringReader(document.toString()));
            CType cTypeYylex = null;
            int length = 0;
            while (cTypeYylex != CType.EOF) {
                try {
                    cTypeYylex = cLexer.yylex();
                    String strYytext = cLexer.yytext();
                    if (language.isOperator(strYytext.charAt(0)) && cTypeYylex != CType.STRING && cTypeYylex != CType.STRING_LITERAL && cTypeYylex != CType.CHARACTER_LITERAL && cTypeYylex != CType.COMMENT) {
                        arrayList.add(new Pair(length, 2));
                    } else if (language.isKeyword(strYytext) && cTypeYylex != CType.STRING && cTypeYylex != CType.STRING_LITERAL && cTypeYylex != CType.CHARACTER_LITERAL && cTypeYylex != CType.COMMENT) {
                        arrayList.add(new Pair(length, 1));
                    } else if (language.isName(strYytext) && cTypeYylex != CType.STRING && cTypeYylex != CType.STRING_LITERAL && cTypeYylex != CType.CHARACTER_LITERAL && cTypeYylex != CType.COMMENT) {
                        arrayList.add(new Pair(length, 3));
                    } else {
                        switch (AnonymousClass1.$SwitchMap$textwarrior$common$CType[cTypeYylex.ordinal()]) {
                            case 1:
                                arrayList.add(new Pair(length, 0));
                                break;
                            case 2:
                                arrayList.add(new Pair(length, 40));
                                break;
                            case 3:
                            case 4:
                                arrayList.add(new Pair(length, 50));
                                break;
                            case 5:
                            case 6:
                                arrayList.add(new Pair(length, 4));
                                break;
                            default:
                                arrayList.add(new Pair(length, 0));
                                break;
                        }
                    }
                    length += cLexer.yytext().length();
                } catch (Exception e) {
                    e.printStackTrace();
                    length++;
                }
            }
            if (arrayList.isEmpty()) {
                arrayList.add(new Pair(0, 0));
            }
            this._tokens = arrayList;
        }
    }

    /* JADX INFO: renamed from: textwarrior.common.Lexer$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$textwarrior$common$CType;

        static {
            int[] iArr = new int[CType.values().length];
            $SwitchMap$textwarrior$common$CType = iArr;
            try {
                iArr[CType.KEYWORD.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$textwarrior$common$CType[CType.COMMENT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$textwarrior$common$CType[CType.STRING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$textwarrior$common$CType[CType.CHARACTER_LITERAL.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$textwarrior$common$CType[CType.INTEGER_LITERAL.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$textwarrior$common$CType[CType.FLOATING_POINT_LITERAL.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }
}
