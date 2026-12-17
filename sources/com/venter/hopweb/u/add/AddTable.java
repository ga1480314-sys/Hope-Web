package com.venter.hopweb.u.add;

import android.content.Context;
import android.content.DialogInterface;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import com.venter.hopweb.EditorManager;
import com.venter.hopweb.R;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.Editor;
import com.venter.hopweb.w.base.ChoiceLayout;
import com.venter.hopweb.w.base.NumLayout;
import com.venter.hopweb.w.base.TextLayout;

/* JADX INFO: loaded from: classes2.dex */
public class AddTable {
    public static final int HEADER_LEFT = 1;
    public static final int HEADER_NONE = 0;
    public static final int HEADER_TOP = 2;
    private Editor Eo;
    LinearLayout Ly;
    private Context ctx;

    class AnonymousClass100000000 implements DialogInterface.OnClickListener {
        private final AddTable this$0;
        private final ChoiceLayout val$Accl;
        private final Context val$ctx;

        AnonymousClass100000000(AddTable addTable, ChoiceLayout choiceLayout, Context context) {
            this.this$0 = addTable;
            this.val$Accl = choiceLayout;
            this.val$ctx = context;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            int i2;
            String text = this.val$Accl.getText("$");
            if (text.equals("None")) {
                i2 = 0;
            } else if (text.equals("Top")) {
                i2 = 2;
            } else {
                i2 = text.equals("Left") ? 1 : -1;
            }
            String text2 = ((NumLayout) this.this$0.Ly.findViewById(0)).getText("$");
            String text3 = ((NumLayout) this.this$0.Ly.findViewById(1)).getText("$");
            if (text2 == null || text3 == null) {
                EditorManager.activity.toast(R.string.add_table_err);
                return;
            }
            String text4 = ((NumLayout) AddTable.this.Ly.findViewById(3)).getText("border=\"$\" ");
            String text5 = ((NumLayout) AddTable.this.Ly.findViewById(4)).getText("cellpadding=\"$\" ");
            String text6 = ((ChoiceLayout) AddTable.this.Ly.findViewById(5)).getText("frame=\"$\" ");
            String text7 = ((ChoiceLayout) AddTable.this.Ly.findViewById(6)).getText("rules=\"$\" ");
            String text8 = ((TextLayout) AddTable.this.Ly.findViewById(7)).getText("width=\"$\" ");
            String str = text4 != null ? "" + text4 : "";
            if (text5 != null) {
                str = str + text5;
            }
            if (text6 != null) {
                str = str + text6;
            }
            if (text7 != null) {
                str = str + text7;
            }
            if (text8 != null) {
                str = str + text8;
            }
            this.this$0.OutputTable(str, text2, text3, i2);
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public AddTable(Context context, Editor editor) {
        this.ctx = context;
        this.Eo = editor;
        ScrollView scrollView = new ScrollView(context);
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(context);
        relativeLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout = new LinearLayout(context);
        this.Ly = linearLayout;
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        this.Ly.setOrientation(1);
        this.Ly.setPadding(30, 30, 30, 30);
        scrollView.addView(relativeLayout);
        relativeLayout.addView(this.Ly);
        NumLayout numLayout = new NumLayout(context);
        numLayout.build(false, 0, "Row", R.string.add_table_row, null);
        this.Ly.addView(numLayout);
        NumLayout numLayout2 = new NumLayout(context);
        numLayout2.build(false, 1, "Column", R.string.add_table_column, null);
        this.Ly.addView(numLayout2);
        ChoiceLayout choiceLayout = new ChoiceLayout(context);
        choiceLayout.build(false, 2, "Header", R.string.add_table_th, "None|Top|Left");
        this.Ly.addView(choiceLayout);
        NumLayout numLayout3 = new NumLayout(context);
        numLayout3.build(true, 3, "Border", R.string.add_table_border, null);
        this.Ly.addView(numLayout3);
        NumLayout numLayout4 = new NumLayout(context);
        numLayout4.build(true, 4, "Cellpadding ", R.string.add_table_cellpadding, null);
        this.Ly.addView(numLayout4);
        ChoiceLayout choiceLayout2 = new ChoiceLayout(context);
        choiceLayout2.build(true, 5, "Frame", R.string.add_table_frame, "void|above|below|hsides|vsides|lhs|rhs|box|border");
        this.Ly.addView(choiceLayout2);
        ChoiceLayout choiceLayout3 = new ChoiceLayout(context);
        choiceLayout3.build(true, 6, "Rules", R.string.add_table_rules, "none|groups|rows|cols|all");
        this.Ly.addView(choiceLayout3);
        TextLayout textLayout = new TextLayout(context);
        textLayout.build(7, "Width", R.string.add_table_width, Integer.valueOf(R.string.add_table_width_hint));
        this.Ly.addView(textLayout);
        Dl dl = new Dl(context);
        dl.builder.setTitle(context.getString(R.string.insert) + context.getString(R.string.add_em_table));
        dl.builder.setView(scrollView);
        dl.builder.setPositiveButton(R.string.insert, new AnonymousClass100000000(this, (ChoiceLayout) this.Ly.findViewById(2), context));
        dl.show();
    }

    public void OutputTable(String str, String str2, String str3, int i) {
        StringBuilder sb;
        try {
            int i2 = Integer.parseInt(str2);
            int i3 = Integer.parseInt(str3);
            StringBuilder sb2 = new StringBuilder();
            sb2.append("<table " + str + ">\n");
            String str4 = "</td>\n";
            String str5 = ")";
            String str6 = ",";
            String str7 = "(";
            String str8 = "<tr>\n";
            String str9 = "</tr>\n";
            try {
                if (i == 0) {
                    int i4 = i3;
                    sb = sb2;
                    String str10 = "<tr>\n";
                    String str11 = "</table>\n";
                    String str12 = "</tr>\n";
                    int i5 = i2;
                    int i6 = 0;
                    while (i6 < i5) {
                        String str13 = str10;
                        sb.append(new StringBuffer().append("    ").append(str13).toString());
                        int i7 = i4;
                        int i8 = 0;
                        while (i8 < i7) {
                            sb = sb;
                            sb.append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append("    ").append("    ").toString()).append("<td>").toString()).append("(").toString()).append(i8).toString()).append(",").toString()).append(i6).toString()).append(")").toString()).append("</td>\n").toString());
                            i8++;
                            str13 = str13;
                            i5 = i5;
                            str11 = str11;
                            str12 = str12;
                            i7 = i7;
                        }
                        str10 = str13;
                        str12 = str12;
                        sb.append(new StringBuffer().append("    ").append(str12).toString());
                        i6++;
                        i5 = i5;
                        str11 = str11;
                        i4 = i7;
                    }
                    sb.append(str11);
                } else {
                    String str14 = "</th>\n";
                    String str15 = "HEADER";
                    String str16 = "<th>";
                    if (i != 1) {
                        if (i == 2) {
                            sb2.append("    <tr>\n");
                            int i9 = 0;
                            while (i9 < i3) {
                                i9++;
                                sb2.append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append("    ").append("    ").toString()).append("<th>").toString()).append("HEADER").toString()).append(i9).toString()).append("</th>\n").toString());
                                str4 = str4;
                                str5 = str5;
                                str6 = str6;
                                str7 = str7;
                            }
                            String str17 = str4;
                            String str18 = str5;
                            String str19 = str6;
                            String str20 = str7;
                            sb2.append(new StringBuffer().append("    ").append("</tr>\n").toString());
                            int i10 = 1;
                            while (i10 < i2) {
                                sb2.append(new StringBuffer().append("    ").append("<tr>\n").toString());
                                int i11 = 0;
                                while (i11 < i3) {
                                    StringBuffer stringBuffer = new StringBuffer();
                                    int i12 = i3;
                                    String str21 = str20;
                                    String str22 = str19;
                                    StringBuffer stringBufferAppend = new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append("    ").append("    ").toString()).append("<td>").toString()).append(str21).toString()).append(i11).toString()).append(str22).toString()).append(i10).toString());
                                    String str23 = str18;
                                    StringBuffer stringBufferAppend2 = stringBuffer.append(stringBufferAppend.append(str23).toString());
                                    String str24 = str17;
                                    sb2.append(stringBufferAppend2.append(str24).toString());
                                    i11++;
                                    str17 = str24;
                                    str18 = str23;
                                    str19 = str22;
                                    str20 = str21;
                                    i3 = i12;
                                }
                                sb2.append(new StringBuffer().append("    ").append("</tr>\n").toString());
                                i10++;
                                str17 = str17;
                                str18 = str18;
                                str19 = str19;
                                str20 = str20;
                                i3 = i3;
                            }
                            sb2.append("</table>\n");
                        }
                        sb = sb2;
                    } else {
                        String str25 = "</table>\n";
                        int i13 = i3;
                        int i14 = 0;
                        while (i14 < i2) {
                            sb2.append(new StringBuffer().append("    ").append(str8).toString());
                            String str26 = str8;
                            int i15 = i2;
                            String str27 = str25;
                            String str28 = str9;
                            int i16 = i14 + 1;
                            sb2.append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append("    ").append("    ").toString()).append(str16).toString()).append(str15).toString()).append(i16).toString()).append(str14).toString());
                            int i17 = i13;
                            int i18 = 1;
                            while (i18 < i17) {
                                StringBuilder sb3 = sb2;
                                sb3.append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append("    ").append("    ").toString()).append("<td>").toString()).append("(").toString()).append(i18).toString()).append(",").toString()).append(i14).toString()).append(")").toString()).append("</td>\n").toString());
                                i18++;
                                i17 = i17;
                                sb2 = sb3;
                                str16 = str16;
                                str14 = str14;
                                str15 = str15;
                                i16 = i16;
                            }
                            int i19 = i17;
                            int i20 = i16;
                            StringBuilder sb4 = sb2;
                            sb4.append(new StringBuffer().append("    ").append(str28).toString());
                            i14 = i20;
                            str8 = str26;
                            str9 = str28;
                            str25 = str27;
                            str16 = str16;
                            str14 = str14;
                            str15 = str15;
                            i13 = i19;
                            sb2 = sb4;
                            i2 = i15;
                        }
                        sb = sb2;
                        sb.append(str25);
                    }
                    this.Eo.insert(sb.toString());
                }
                this.Eo.insert(sb.toString());
            } catch (Exception unused) {
                EditorManager.activity.toast(R.string.add_table_out_err);
            }
        } catch (Exception unused2) {
        }
    }
}
