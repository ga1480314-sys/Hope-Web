package textwarrior.android;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Filter;
import android.widget.Filterable;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.PopupWindow;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatTextView;
import com.venter.codeeditor.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import okhttp3.HttpUrl;
import textwarrior.common.ColorScheme;
import textwarrior.common.Flag;
import textwarrior.common.Language;
import textwarrior.common.LanguageNonProg;

/* JADX INFO: loaded from: classes3.dex */
public class AutoCompletePanel {
    private static Language _globalLanguage = LanguageNonProg.getInstance();
    private MyAdapter _adapter;
    private PopupWindow _autoCompletePanel;
    private CharSequence _constraint;
    private Context _context;
    private Filter _filter;
    private int _height;
    private int _textColor;
    private FreeScrollingTextField _textField;
    private int _verticalOffset;
    private GradientDrawable gd;
    private List<String> oneTags;
    private ListView vLv;
    private int LjkhIndex = -100;
    int y = 0;

    public AutoCompletePanel(FreeScrollingTextField freeScrollingTextField) {
        this._textField = freeScrollingTextField;
        this._context = freeScrollingTextField.getContext();
        initAutoCompletePanel();
        this._textColor = freeScrollingTextField._colorScheme.getColor(ColorScheme.Colorable.FOREGROUND);
        GradientDrawable gradientDrawable = new GradientDrawable();
        this.gd = gradientDrawable;
        gradientDrawable.setStroke(1, this._textColor);
        this.gd.setCornerRadius(4.0f);
        this.gd.setColor(freeScrollingTextField._colorScheme.getColor(ColorScheme.Colorable.BACKGROUND));
        this._autoCompletePanel.setBackgroundDrawable(this.gd);
    }

    private void initAutoCompletePanel() {
        ArrayList arrayList = new ArrayList();
        this.oneTags = arrayList;
        arrayList.add("br");
        this.oneTags.add("hr");
        this.oneTags.add("img");
        this.oneTags.add("input");
        this.oneTags.add("param");
        this.oneTags.add("meta");
        this.oneTags.add("link");
        this.oneTags.add("embed");
        final Object[][] objArr = {new Object[]{"function", "function (){\n    \n}", -2}, new Object[]{"if", "if (){\n    \n}", -9}, new Object[]{"else", "else{\n    \n}", -2}, new Object[]{"while", "while(){\n    \n}", -9}, new Object[]{"for", "for (){\n    \n}", -9}, new Object[]{"switch", "switch (){\n    \n}", -9}, new Object[]{"case", "case :", -1}, new Object[]{"default", "default:", 0}, new Object[]{"do", "do{\n    \n}\nwhile();", -2}, new Object[]{"break", "break;", 0}, new Object[]{"continue", "continue;", 0}};
        final Object[][] objArr2 = {new Object[]{"echo", "echo \"\";", -2}, new Object[]{"print", "print \"\";", -2}, new Object[]{"function", "function (){\n    \n}", -2}, new Object[]{"if", "if (){\n    \n}", -9}, new Object[]{"elseif", "elseif (){\n    \n}", -9}, new Object[]{"else", "else{\n    \n}", -2}, new Object[]{"while", "while (){\n    \n}", -9}, new Object[]{"for", "for (){\n    \n}", -9}, new Object[]{"foreach", "foreach (){\n    \n}", -9}, new Object[]{"switch", "switch (){\n    \n}", -9}, new Object[]{"case", "case :", -1}, new Object[]{"default", "default:", 0}, new Object[]{"do", "do{\n    \n}\nwhile ();", -2}, new Object[]{"break", "break;", 0}, new Object[]{"continue", "continue;", 0}};
        ListView listView = new ListView(this._context);
        this.vLv = listView;
        listView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        PopupWindow popupWindow = new PopupWindow(this.vLv);
        this._autoCompletePanel = popupWindow;
        popupWindow.setOutsideTouchable(true);
        this._autoCompletePanel.setAnimationStyle(R.style.AnimBottom);
        MyAdapter myAdapter = new MyAdapter(this._context, android.R.layout.simple_list_item_1);
        this._adapter = myAdapter;
        this._filter = myAdapter.getFilter();
        this.vLv.setAdapter((ListAdapter) this._adapter);
        this.vLv.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: textwarrior.android.AutoCompletePanel.1
            public boolean isReplaced = false;

            public void replaceText(String str) {
                AutoCompletePanel.this._textField.replaceText(AutoCompletePanel.this._textField.getCaretPosition() - AutoCompletePanel.this._constraint.length(), AutoCompletePanel.this._constraint.length(), str);
                this.isReplaced = true;
            }

            /* JADX WARN: Code duplicated, block: B:74:0x0223  */
            /* JADX WARN: Code duplicated, block: B:76:0x022b  */
            /* JADX WARN: Code duplicated, block: B:79:0x0257  */
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                Object[][] objArr3;
                boolean z = false;
                this.isReplaced = false;
                AutoItem autoItem = (AutoItem) view;
                String str = autoItem.origin;
                String str2 = autoItem.vSType;
                int i2 = AnonymousClass2.$SwitchMap$textwarrior$common$Language$Type[AutoCompletePanel.this._textField.nowLang.ordinal()];
                if (i2 == 1 || i2 == 2) {
                    if (str2.equals("element")) {
                        if (AutoCompletePanel.this.oneTags.contains(str)) {
                            if (str.equals("br")) {
                                replaceText((AutoCompletePanel.this.LjkhIndex != -100 ? "" : "<") + str + ">");
                            } else if (str.equals("link")) {
                                replaceText((AutoCompletePanel.this.LjkhIndex != -100 ? "" : "<") + str + " rel=\"stylesheet\" href=\"\">");
                                AutoCompletePanel.this._textField.moveCaret(AutoCompletePanel.this._textField._caretPosition - 2);
                            } else {
                                replaceText((AutoCompletePanel.this.LjkhIndex != -100 ? "" : "<") + str + " >");
                                AutoCompletePanel.this._textField.moveCaret(AutoCompletePanel.this._textField._caretPosition - 1);
                            }
                        } else {
                            replaceText((AutoCompletePanel.this.LjkhIndex != -100 ? "" : "<") + str + "></" + str + ">");
                            AutoCompletePanel.this._textField.moveCaret(AutoCompletePanel.this._textField._caretPosition - ("</" + str + ">").length());
                        }
                    }
                    if (str2.equals("attribute")) {
                        if (str.equals("onclick")) {
                            replaceText(str + "=\"javascript:\"");
                        } else {
                            replaceText(str + "=\"\"");
                        }
                        AutoCompletePanel.this._textField.moveCaret(AutoCompletePanel.this._textField._caretPosition - 1);
                    }
                } else {
                    if (i2 != 3) {
                        if (i2 == 4) {
                            if (str2.equals("css")) {
                                replaceText(str + ": ;");
                                AutoCompletePanel.this._textField.moveCaret(AutoCompletePanel.this._textField._caretPosition - 1);
                            }
                        }
                    }
                    if (!this.isReplaced) {
                        replaceText(str);
                    }
                    AutoCompletePanel.this._adapter.abort();
                    AutoCompletePanel.this.dismiss();
                }
                if (str2.equals("keyword")) {
                    if (AutoCompletePanel.this._textField.nowLang == Language.Type.PHP) {
                        objArr3 = objArr2;
                    } else {
                        objArr3 = objArr;
                    }
                    for (int i3 = 0; i3 < objArr3.length; i3++) {
                        if (str.equals(objArr3[i3][0])) {
                            replaceText((String) objArr3[i3][1]);
                            AutoCompletePanel.this._textField.moveCaret(AutoCompletePanel.this._textField._caretPosition + ((Integer) objArr3[i3][2]).intValue());
                            z = true;
                            break;
                        }
                    }
                }
                if (!z) {
                    if (str2.equals("keyword") || str2.equals("function")) {
                        replaceText(str);
                    }
                    if (str2.equals("function") && (str.endsWith("()") || str.endsWith(HttpUrl.PATH_SEGMENT_ENCODE_SET_URI))) {
                        AutoCompletePanel.this._textField.moveCaret(AutoCompletePanel.this._textField._caretPosition - 1);
                    }
                }
                if (AutoCompletePanel.this._textField.nowLang != Language.Type.JS) {
                    if (str2.equals("css")) {
                        replaceText(str + ": ;");
                        AutoCompletePanel.this._textField.moveCaret(AutoCompletePanel.this._textField._caretPosition - 1);
                    }
                }
                if (!this.isReplaced) {
                    replaceText(str);
                }
                AutoCompletePanel.this._adapter.abort();
                AutoCompletePanel.this.dismiss();
            }
        });
    }

    /* JADX INFO: renamed from: textwarrior.android.AutoCompletePanel$2, reason: invalid class name */
    static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] $SwitchMap$textwarrior$common$Language$Type;

        static {
            int[] iArr = new int[Language.Type.values().length];
            $SwitchMap$textwarrior$common$Language$Type = iArr;
            try {
                iArr[Language.Type.HTML.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$textwarrior$common$Language$Type[Language.Type.PHP.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$textwarrior$common$Language$Type[Language.Type.JS.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$textwarrior$common$Language$Type[Language.Type.CSS.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    public void setWidth(int i) {
        this._autoCompletePanel.setWidth(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setHeight(int i) {
        if (this._height != i) {
            this._height = i;
            this._autoCompletePanel.setHeight(i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setVerticalOffset(int i) {
        int height = 0 - this._autoCompletePanel.getHeight();
        if (i > height) {
            this._textField.scrollBy(0, i - height);
            i = height;
        }
        if (this._verticalOffset != i) {
            this._verticalOffset = i;
            this.y = i;
        }
    }

    public void update(CharSequence charSequence, int i) {
        this.LjkhIndex = i;
        this._adapter.restart();
        this._filter.filter(charSequence);
    }

    public void show() {
        if (!this._autoCompletePanel.isShowing()) {
            this._autoCompletePanel.showAtLocation(this._textField, 48, 0, 0);
            PopupWindow popupWindow = this._autoCompletePanel;
            popupWindow.update(this._textField, 0, this.y, popupWindow.getWidth(), this._autoCompletePanel.getHeight());
        }
        this.vLv.setFadingEdgeLength(0);
    }

    public void dismiss() {
        if (this._autoCompletePanel.isShowing()) {
            this._autoCompletePanel.dismiss();
        }
    }

    public synchronized void setLanguage(Language language) {
        _globalLanguage = language;
    }

    public static synchronized Language getLanguage() {
        return _globalLanguage;
    }

    class MyAdapter extends ArrayAdapter<String> implements Filterable {
        private Flag _abort;
        private int _h;
        private DisplayMetrics dm;

        public MyAdapter(Context context, int i) {
            super(context, i);
            this._abort = new Flag();
            setNotifyOnChange(false);
            this.dm = context.getResources().getDisplayMetrics();
        }

        public void abort() {
            this._abort.set();
        }

        private int dp(float f) {
            return (int) TypedValue.applyDimension(1, f, this.dm);
        }

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            TextView textView = (TextView) super.getView(i, view, viewGroup);
            textView.setTextColor(AutoCompletePanel.this._textColor);
            AutoItem autoItem = AutoCompletePanel.this.new AutoItem(textView);
            autoItem.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
            return autoItem;
        }

        public void restart() {
            this._abort.clear();
        }

        public int getItemWidth() {
            AutoCompletePanel.this._textField.measure(0, 0);
            return AutoCompletePanel.this._textField.getMeasuredWidth();
        }

        public int getItemHeight() {
            int i = this._h;
            if (i != 0) {
                return i;
            }
            TextView textView = (TextView) ((LayoutInflater) getContext().getSystemService("layout_inflater")).inflate(android.R.layout.simple_list_item_1, (ViewGroup) null);
            textView.measure(0, 0);
            int measuredHeight = textView.getMeasuredHeight();
            this._h = measuredHeight;
            return measuredHeight;
        }

        @Override // android.widget.ArrayAdapter, android.widget.Filterable
        public Filter getFilter() {
            return new Filter() { // from class: textwarrior.android.AutoCompletePanel.MyAdapter.1
                @Override // android.widget.Filter
                protected Filter.FilterResults performFiltering(CharSequence charSequence) {
                    boolean z;
                    boolean z2;
                    ArrayList arrayList = new ArrayList();
                    String strValueOf = String.valueOf(charSequence);
                    String[] strArrSplit = strValueOf.split("\\.");
                    int i = 0;
                    if (strArrSplit.length > 1) {
                        String str = strArrSplit[strArrSplit.length - 2];
                        String str2 = strArrSplit[strArrSplit.length - 1];
                        if (AutoCompletePanel._globalLanguage.isBasePackage(str)) {
                            String[] basePackage = AutoCompletePanel._globalLanguage.getBasePackage(str);
                            int length = basePackage.length;
                            while (i < length) {
                                String str3 = basePackage[i];
                                if (str3.startsWith(str2)) {
                                    arrayList.add(str3 + "`function");
                                }
                                i++;
                            }
                        }
                        strValueOf = str2;
                    } else if (strArrSplit.length == 1) {
                        if (strValueOf.charAt(strValueOf.length() - 1) == '.') {
                            String strSubstring = strValueOf.substring(0, strValueOf.length() - 1);
                            if (AutoCompletePanel._globalLanguage.isBasePackage(strSubstring)) {
                                String[] basePackage2 = AutoCompletePanel._globalLanguage.getBasePackage(strSubstring);
                                int length2 = basePackage2.length;
                                while (i < length2) {
                                    arrayList.add(basePackage2[i] + "`function");
                                    i++;
                                }
                            }
                            strValueOf = "";
                        } else {
                            ArrayList arrayList2 = new ArrayList();
                            ArrayList arrayList3 = new ArrayList();
                            for (String str4 : AutoCompletePanel._globalLanguage.getKeywords()) {
                                if (str4.startsWith(strValueOf)) {
                                    if (AutoCompletePanel._globalLanguage.isHtmlElement(str4)) {
                                        if (!arrayList.contains(str4 + "`element")) {
                                            arrayList.add(str4 + "`element");
                                        }
                                        z2 = false;
                                    } else {
                                        z2 = true;
                                    }
                                    if (AutoCompletePanel._globalLanguage.isMyKeyword(str4)) {
                                        if (!arrayList3.contains(str4 + "`keyword")) {
                                            arrayList3.add(str4 + "`keyword");
                                        }
                                        z2 = false;
                                    }
                                    if (z2 && !arrayList2.contains(str4 + "`normal")) {
                                        arrayList2.add(str4 + "`normal");
                                    }
                                }
                            }
                            ArrayList arrayList4 = new ArrayList();
                            ArrayList arrayList5 = new ArrayList();
                            for (String str5 : AutoCompletePanel._globalLanguage.getNames()) {
                                if (str5.startsWith(strValueOf)) {
                                    if (AutoCompletePanel._globalLanguage.isAttr(str5)) {
                                        if (!arrayList4.contains(str5 + "`attribute")) {
                                            arrayList4.add(str5 + "`attribute");
                                        }
                                        z = false;
                                    } else {
                                        z = true;
                                    }
                                    if (AutoCompletePanel._globalLanguage.isCss(str5)) {
                                        if (!arrayList.contains(str5 + "`css")) {
                                            arrayList.add(str5 + "`css");
                                        }
                                        z = false;
                                    }
                                    if (AutoCompletePanel._globalLanguage.isMyName(str5)) {
                                        if (!arrayList5.contains(str5 + "`function")) {
                                            arrayList5.add(str5 + "`function");
                                        }
                                        z = false;
                                    }
                                    if (z && !arrayList2.contains(str5 + "`normal")) {
                                        arrayList2.add(str5 + "`normal");
                                    }
                                }
                            }
                            Iterator it = arrayList4.iterator();
                            while (it.hasNext()) {
                                arrayList.add((String) it.next());
                            }
                            Iterator it2 = arrayList3.iterator();
                            while (it2.hasNext()) {
                                arrayList.add((String) it2.next());
                            }
                            Iterator it3 = arrayList5.iterator();
                            while (it3.hasNext()) {
                                arrayList.add((String) it3.next());
                            }
                            Iterator it4 = arrayList2.iterator();
                            while (it4.hasNext()) {
                                arrayList.add((String) it4.next());
                            }
                        }
                    }
                    AutoCompletePanel.this._constraint = strValueOf;
                    Filter.FilterResults filterResults = new Filter.FilterResults();
                    filterResults.values = arrayList;
                    filterResults.count = arrayList.size();
                    return filterResults;
                }

                @Override // android.widget.Filter
                protected void publishResults(CharSequence charSequence, Filter.FilterResults filterResults) {
                    if (filterResults != null && filterResults.count > 0 && !MyAdapter.this._abort.isSet()) {
                        MyAdapter.this.clear();
                        MyAdapter.this.addAll((ArrayList) filterResults.values);
                        int caretY = (AutoCompletePanel.this._textField.getCaretY() + (AutoCompletePanel.this._textField.rowHeight() / 2)) - AutoCompletePanel.this._textField.getScrollY();
                        AutoCompletePanel.this.setHeight(Math.min(AutoCompletePanel.this._textField.getHeight() / 3, MyAdapter.this.getItemHeight() * filterResults.count));
                        AutoCompletePanel.this.setWidth(AutoCompletePanel.this._textField.getWidth());
                        AutoCompletePanel.this.setVerticalOffset(caretY - AutoCompletePanel.this._textField.getHeight());
                        MyAdapter.this.notifyDataSetChanged();
                        AutoCompletePanel.this.show();
                        return;
                    }
                    MyAdapter.this.notifyDataSetInvalidated();
                }
            };
        }
    }

    public static int dp2px(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public class AutoItem extends AppCompatTextView {
        public String origin;
        public String vSType;

        public AutoItem(TextView textView) {
            super(textView.getContext());
            setTextColor(AutoCompletePanel.this._textColor);
            setTextSize(18.0f);
            setPadding(AutoCompletePanel.dp2px(textView.getContext(), 10.0f), AutoCompletePanel.dp2px(textView.getContext(), 10.0f), AutoCompletePanel.dp2px(textView.getContext(), 10.0f), AutoCompletePanel.dp2px(textView.getContext(), 10.0f));
            String string = textView.getText().toString();
            if (string.lastIndexOf("`") == -1) {
                this.origin = textView.getText().toString();
                normalMode(textView);
                return;
            }
            this.origin = string.split("`")[0];
            String str = string.split("`")[1];
            this.vSType = str;
            if (str.equals("function")) {
                Drawable drawable = textView.getContext().getResources().getDrawable(R.drawable.ed_function);
                drawable.setBounds(0, 0, AutoCompletePanel.dp2px(textView.getContext(), 20.0f), AutoCompletePanel.dp2px(textView.getContext(), 20.0f));
                setCompoundDrawables(drawable, null, null, null);
            } else if (this.vSType.equals("element")) {
                Drawable drawable2 = textView.getContext().getResources().getDrawable(R.drawable.ed_element);
                drawable2.setBounds(0, 0, AutoCompletePanel.dp2px(textView.getContext(), 20.0f), AutoCompletePanel.dp2px(textView.getContext(), 20.0f));
                setCompoundDrawables(drawable2, null, null, null);
            } else if (this.vSType.equals("attribute")) {
                Drawable drawable3 = textView.getContext().getResources().getDrawable(R.drawable.ed_attr);
                drawable3.setBounds(0, 0, AutoCompletePanel.dp2px(textView.getContext(), 20.0f), AutoCompletePanel.dp2px(textView.getContext(), 20.0f));
                setCompoundDrawables(drawable3, null, null, null);
            } else if (this.vSType.equals("css")) {
                Drawable drawable4 = textView.getContext().getResources().getDrawable(R.drawable.ed_css);
                drawable4.setBounds(0, 0, AutoCompletePanel.dp2px(textView.getContext(), 20.0f), AutoCompletePanel.dp2px(textView.getContext(), 20.0f));
                setCompoundDrawables(drawable4, null, null, null);
            } else if (this.vSType.equals("keyword")) {
                setTypeface(null, 1);
            } else {
                normalMode(textView);
            }
            setText(this.origin);
        }

        public void normalMode(TextView textView) {
            this.vSType = "";
            setCompoundDrawables(null, null, null, null);
            setText(this.origin);
        }
    }
}
