package textwarrior;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import org.apache.commons.text.lookup.StringLookupFactory;
import textwarrior.android.CopyBored;
import textwarrior.android.FreeScrollingTextField;
import textwarrior.android.YoyoNavigationMethod;
import textwarrior.common.ColorSchemeDark;
import textwarrior.common.ColorSchemeLight;
import textwarrior.common.Document;
import textwarrior.common.DocumentProvider;
import textwarrior.common.Language;
import textwarrior.common.LanguageCpp;
import textwarrior.common.LanguageNonProg;
import textwarrior.common.Lexer;
import textwarrior.common.PHPFormatter;

/* JADX INFO: loaded from: classes3.dex */
public class TextEditor extends FreeScrollingTextField {
    private int _index;
    private boolean _isWordWrap;
    public onTextChangeEvent otce;

    public enum Themes {
        LIGHT,
        DARK,
        GREEN,
        PINK
    }

    public TextEditor(Context context, Language.Type type, Themes themes) {
        super(context);
        int i = AnonymousClass2.$SwitchMap$textwarrior$TextEditor$Themes[themes.ordinal()];
        if (i == 1) {
            setLight();
        } else if (i == 2) {
            setDark();
        } else if (i == 3) {
            setGreen();
        } else if (i == 4) {
            setPink();
        }
        this.vCopyBored = new CopyBored(context, this);
        initView();
        this.nowLang = type;
        File file = new File(context.getFilesDir(), "SourceCodePro.ttf");
        if (!file.exists()) {
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file.getPath());
                InputStream inputStreamOpen = context.getAssets().open("SourceCodePro.ttf");
                byte[] bArr = new byte[1024];
                for (int i2 = inputStreamOpen.read(bArr); i2 > 0; i2 = inputStreamOpen.read(bArr)) {
                    fileOutputStream.write(bArr, 0, i2);
                }
                fileOutputStream.flush();
                inputStreamOpen.close();
                fileOutputStream.close();
            } catch (IOException unused) {
            }
        }
        setTypeface(Typeface.createFromFile(file));
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        Arrays.sort(KeywordsBox.phpFuns);
        setTextSize((int) TypedValue.applyDimension(2, BASE_TEXT_SIZE_PIXELS, displayMetrics));
        setShowLineNumbers(true);
        setHighlightCurrentRow(true);
        setAutoIndentWidth(4);
        setWordWrap(false);
        setNavigationMethod(new YoyoNavigationMethod(this));
        LanguageCpp._theOne = null;
        LanguageNonProg._theOne = null;
        switch (AnonymousClass2.$SwitchMap$textwarrior$common$Language$Type[type.ordinal()]) {
            case 1:
                setLanguage(LanguageCpp.getInstance());
                setHtmlElements(KeywordsBox.htmlElements);
                setAttrs(KeywordsBox.htmlAttributes);
                setCss(KeywordsBox.cssNames);
                addMyNames(KeywordsBox.cssValues);
                setJSNames();
                break;
            case 2:
                setLanguage(LanguageCpp.getInstance());
                setCss(KeywordsBox.cssNames);
                addMyNames(KeywordsBox.cssValues);
                break;
            case 3:
                setLanguage(LanguageCpp.getInstance());
                setHtmlElements(KeywordsBox.htmlElements);
                setAttrs(KeywordsBox.htmlAttributes);
                setCss(KeywordsBox.cssNames);
                addMyNames(KeywordsBox.cssValues);
                setJSNames();
                addMyKeywords(KeywordsBox.phpKeywords);
                addMyNames(KeywordsBox.phpFuns);
                break;
            case 4:
                setLanguage(LanguageCpp.getInstance());
                setJSNames();
                break;
            case 5:
            case 6:
                setLanguage(LanguageCpp.getInstance());
                break;
            case 7:
                setLanguage(LanguageNonProg.getInstance());
                break;
        }
    }

    /* JADX INFO: renamed from: textwarrior.TextEditor$2, reason: invalid class name */
    static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] $SwitchMap$textwarrior$TextEditor$Themes;
        static final /* synthetic */ int[] $SwitchMap$textwarrior$common$Language$Type;

        static {
            int[] iArr = new int[Language.Type.values().length];
            $SwitchMap$textwarrior$common$Language$Type = iArr;
            try {
                iArr[Language.Type.HTML.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$textwarrior$common$Language$Type[Language.Type.CSS.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$textwarrior$common$Language$Type[Language.Type.PHP.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$textwarrior$common$Language$Type[Language.Type.JS.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$textwarrior$common$Language$Type[Language.Type.JSON.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$textwarrior$common$Language$Type[Language.Type.XML.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$textwarrior$common$Language$Type[Language.Type.TEXT.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            int[] iArr2 = new int[Themes.values().length];
            $SwitchMap$textwarrior$TextEditor$Themes = iArr2;
            try {
                iArr2[Themes.LIGHT.ordinal()] = 1;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$textwarrior$TextEditor$Themes[Themes.DARK.ordinal()] = 2;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$textwarrior$TextEditor$Themes[Themes.GREEN.ordinal()] = 3;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$textwarrior$TextEditor$Themes[Themes.PINK.ordinal()] = 4;
            } catch (NoSuchFieldError unused11) {
            }
        }
    }

    @Override // textwarrior.android.FreeScrollingTextField
    public void format() {
        setSelection(0);
        if (this.nowLang == Language.Type.PHP) {
            replaceAll(PHPFormatter.INSTANCE.formatPhpCode(getString()));
            this.otce.run();
            return;
        }
        WebView webView = new WebView(getContext());
        webView.getSettings().setJavaScriptEnabled(true);
        webView.addJavascriptInterface(this, "App");
        webView.loadUrl("file:///android_asset/editor.html");
        webView.setWebViewClient(new AnonymousClass1(webView));
    }

    /* JADX INFO: renamed from: textwarrior.TextEditor$1, reason: invalid class name */
    class AnonymousClass1 extends WebViewClient {
        final /* synthetic */ WebView val$webView;

        AnonymousClass1(WebView webView) {
            this.val$webView = webView;
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            String str2;
            super.onPageFinished(webView, str);
            int i = AnonymousClass2.$SwitchMap$textwarrior$common$Language$Type[TextEditor.this.nowLang.ordinal()];
            if (i == 2) {
                str2 = "css";
            } else if (i == 4) {
                str2 = "javascript";
            } else if (i != 5) {
                str2 = i != 6 ? "html" : StringLookupFactory.KEY_XML;
            } else {
                str2 = "json";
            }
            this.val$webView.evaluateJavascript("format('" + str2 + "')", new ValueCallback() { // from class: textwarrior.TextEditor$1$$ExternalSyntheticLambda0
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    this.f$0.lambda$onPageFinished$0((String) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onPageFinished$0(String str) {
            TextEditor.this.otce.run();
        }
    }

    private void setJSNames() {
        addMyKeywords(KeywordsBox.jsKeywords);
        String[] strArr = new String[KeywordsBox.jsPackNames.length + KeywordsBox.jsFunctions.length];
        int i = 0;
        for (int i2 = 0; i2 < KeywordsBox.jsPackNames.length; i2++) {
            strArr[i2] = KeywordsBox.jsPackNames[i2][0].toString();
            addBasePackage(KeywordsBox.jsPackNames[i2][0].toString(), (String[]) KeywordsBox.jsPackNames[i2][1]);
        }
        int length = KeywordsBox.jsPackNames.length;
        while (i < KeywordsBox.jsFunctions.length) {
            strArr[length] = KeywordsBox.jsFunctions[i];
            i++;
            length++;
        }
        addMyNames(strArr);
    }

    @Override // textwarrior.android.FreeScrollingTextField
    public void changeText() {
        this.otce.run();
    }

    private void setKeywords(String[] strArr) {
        Language language = Lexer.getLanguage();
        language.setKeywords(strArr);
        Lexer.setLanguage(language);
        respan();
        invalidate();
    }

    private void addKeywords(String[] strArr) {
        Language language = Lexer.getLanguage();
        String[] keywords = language.getKeywords();
        String[] strArr2 = new String[keywords.length + strArr.length];
        System.arraycopy(keywords, 0, strArr2, 0, keywords.length);
        System.arraycopy(strArr, 0, strArr2, keywords.length, strArr.length);
        language.setKeywords(strArr2);
        Lexer.setLanguage(language);
        respan();
        invalidate();
    }

    private void addMyKeywords(String[] strArr) {
        HashMap<String, Integer> myKeywordsMap = Lexer.getLanguage().getMyKeywordsMap();
        for (String str : strArr) {
            myKeywordsMap.put(str, 3);
        }
        addKeywords(strArr);
    }

    private void setHtmlElements(String[] strArr) {
        Language language = Lexer.getLanguage();
        ArrayList arrayList = new ArrayList();
        HashMap map = new HashMap(strArr.length);
        for (int i = 0; i < strArr.length; i++) {
            if (!arrayList.contains(strArr[i])) {
                arrayList.add(strArr[i]);
            }
            map.put(strArr[i], 3);
        }
        language.setHtmlElements(map);
        addKeywords(strArr);
    }

    private void addBasePackage(String str, String[] strArr) {
        Language language = Lexer.getLanguage();
        language.addBasePackage(str, strArr);
        Lexer.setLanguage(language);
        respan();
        invalidate();
    }

    private void removeBasePackage(String str) {
        Language language = Lexer.getLanguage();
        language.removeBasePackage(str);
        Lexer.setLanguage(language);
        respan();
        invalidate();
    }

    private void removeBasePackage() {
        Language language = Lexer.getLanguage();
        language.removeBasePackage();
        Lexer.setLanguage(language);
        respan();
        invalidate();
    }

    @Override // textwarrior.android.FreeScrollingTextField, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        int i5 = this._index;
        if (i5 == 0 || i3 <= 0) {
            return;
        }
        moveCaret(i5);
        this._index = 0;
    }

    private void setLanguage(Language language) {
        Lexer.setLanguage(language);
        this._autoCompletePanel.setLanguage(language);
        respan();
        invalidate();
    }

    private void setDark() {
        setColorScheme(new ColorSchemeDark());
        this.isDark = true;
    }

    private void setLight() {
        setColorScheme(new ColorSchemeLight());
        setBackgroundColor(Color.parseColor("#FFF6F6F6"));
    }

    public final void setEvent(onTextChangeEvent ontextchangeevent) {
        this.otce = ontextchangeevent;
    }

    public String getSelectedText() {
        return this._hDoc.subSequence(getSelectionStart(), getSelectionEnd() - getSelectionStart()).toString();
    }

    public void gotoLine(int i) {
        if (i > this._hDoc.getRowCount()) {
            i = this._hDoc.getRowCount();
        }
        setSelection(getText().getLineOffset(i - 1));
    }

    private void setGreen() {
        setColorScheme(new ColorSchemeLight());
        setBackgroundColor(Color.parseColor("#FFD8FFD3"));
    }

    private void setPink() {
        setColorScheme(new ColorSchemeLight());
        setBackgroundColor(Color.parseColor("#FFFFF3F3"));
    }

    @Override // android.view.View
    public boolean onKeyShortcut(int i, KeyEvent keyEvent) {
        if (KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState() & (-28673))) {
            if (i == 29) {
                selectAll();
                return true;
            }
            if (i == 31) {
                copy();
                return true;
            }
            if (i == 50) {
                paste();
                return true;
            }
            if (i == 52) {
                cut();
                return true;
            }
        }
        return super.onKeyShortcut(i, keyEvent);
    }

    @JavascriptInterface
    public String getString() {
        return getText().toString();
    }

    private void setNames(String[] strArr) {
        Language language = Lexer.getLanguage();
        language.setNames(strArr);
        Lexer.setLanguage(language);
        respan();
        invalidate();
    }

    private void addNames(String[] strArr) {
        Language language = Lexer.getLanguage();
        String[] names = language.getNames();
        String[] strArr2 = new String[names.length + strArr.length];
        System.arraycopy(names, 0, strArr2, 0, names.length);
        System.arraycopy(strArr, 0, strArr2, names.length, strArr.length);
        language.setNames(strArr2);
        Lexer.setLanguage(language);
        respan();
        invalidate();
    }

    private void addMyNames(String[] strArr) {
        HashMap<String, Integer> myNamesMap = Lexer.getLanguage().getMyNamesMap();
        for (String str : strArr) {
            myNamesMap.put(str, 3);
        }
        addNames(strArr);
    }

    private void setAttrs(String[] strArr) {
        Language language = Lexer.getLanguage();
        ArrayList arrayList = new ArrayList();
        HashMap map = new HashMap(strArr.length);
        for (int i = 0; i < strArr.length; i++) {
            if (!arrayList.contains(strArr[i])) {
                arrayList.add(strArr[i]);
            }
            map.put(strArr[i], 3);
        }
        language.setAttrs(map);
        addNames(strArr);
    }

    private void setCss(String[] strArr) {
        Language language = Lexer.getLanguage();
        ArrayList arrayList = new ArrayList();
        HashMap map = new HashMap(strArr.length);
        for (int i = 0; i < strArr.length; i++) {
            if (!arrayList.contains(strArr[i])) {
                arrayList.add(strArr[i]);
            }
            map.put(strArr[i], 3);
        }
        language.setCss(map);
        addNames(strArr);
    }

    @Override // textwarrior.android.FreeScrollingTextField
    public void setWordWrap(boolean z) {
        this._isWordWrap = z;
        super.setWordWrap(z);
    }

    private DocumentProvider getText() {
        return createDocumentProvider();
    }

    public void insert(String str) {
        paste(str);
    }

    private String appendHeader(String str, String str2) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new ByteArrayInputStream(str.getBytes())));
        StringBuilder sb = new StringBuilder();
        int i = 0;
        for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
            if (i > 0) {
                sb.append("\n");
            }
            sb.append(str2 + line);
            i++;
        }
        bufferedReader.close();
        return sb.toString();
    }

    @JavascriptInterface
    public void replaceAll(String str) {
        replaceText(0, getLength() - 1, str);
    }

    public final void setText(String str) {
        Document document = new Document(this);
        document.setWordWrap(this._isWordWrap);
        document.setText(str);
        setDocumentProvider(new DocumentProvider(document));
    }

    private void setSelection(int i) {
        selectText(false);
        if (!hasLayout()) {
            moveCaret(i);
        } else {
            this._index = i;
        }
    }

    public void undo() {
        int iUndo = createDocumentProvider().undo();
        if (iUndo >= 0) {
            setEdited(true);
            respan();
            selectText(false);
            moveCaret(iUndo);
            invalidate();
            changeText();
        }
    }

    public void redo() {
        int iRedo = createDocumentProvider().redo();
        if (iRedo >= 0) {
            setEdited(true);
            respan();
            selectText(false);
            moveCaret(iRedo);
            invalidate();
            changeText();
        }
    }
}
