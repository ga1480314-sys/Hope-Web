package com.venter.hopweb.u.add;

import android.content.Context;
import android.content.DialogInterface;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.Editor;
import com.venter.hopweb.w.base.ChoiceLayout;
import com.venter.hopweb.w.base.NumLayout;
import com.venter.hopweb.w.base.StyleLayout;
import com.venter.hopweb.w.base.TextLayout;
import java.lang.reflect.Array;
import org.apache.commons.lang3.StringUtils;

/* JADX INFO: loaded from: classes2.dex */
public class AddClass {
    private Editor Eo;
    LinearLayout Ly;
    Object[][] SaAllAdd;
    private Context ctx;
    private final int ADD_TYPE_TEXT = 0;
    private final int ADD_TYPE_NUM = 2;
    private final int ADD_TYPE_STYLE = 3;
    private final int ADD_TYPE_CHOICE = 4;
    private final int ADD_TYPE_CHOICE_WITHOUT_DEFAULT = 5;
    private String[] SaEmsName = new String[Vers.i.OaAdd.length];

    public AddClass(Context context, Editor editor) {
        this.ctx = context;
        this.Eo = editor;
        for (int i = 0; i < Vers.i.OaAdd.length; i++) {
            this.SaEmsName[i] = getContext().getString(((Integer) Vers.i.OaAdd[i][0]).intValue()) + "(" + Vers.i.OaAdd[i][1] + ")";
        }
    }

    public void builder() {
        Dl dl = new Dl(getContext());
        dl.builder.setTitle(R.string.insert);
        dl.builder.setItems(this.SaEmsName, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.u.add.AddClass.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (i == 6) {
                    new AddTable(AddClass.this.getContext(), AddClass.this.Eo);
                } else if (i == 10) {
                    new AddCSS(AddClass.this.getContext(), AddClass.this.Eo);
                } else {
                    AddClass.this.AddEms(i);
                }
            }
        });
        dl.show();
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
    public void AddEms(final int i) {
        ScrollView scrollView = new ScrollView(getContext());
        scrollView.setFillViewport(true);
        RelativeLayout relativeLayout = new RelativeLayout(getContext());
        relativeLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout = new LinearLayout(getContext());
        this.Ly = linearLayout;
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        this.Ly.setOrientation(1);
        this.Ly.setPadding(30, 30, 30, 30);
        scrollView.addView(relativeLayout);
        relativeLayout.addView(this.Ly);
        String str = new String(getContext().getString(R.string.insert) + getContext().getString(((Integer) Vers.i.OaAdd[i][0]).intValue()));
        int i2 = 2;
        if (Vers.i.OaAdd[i][2] != null) {
            this.SaAllAdd = (Object[][]) Array.newInstance((Class<?>) Object.class, ((Object[][]) Vers.i.OaAdd[i][2]).length + Vers.i.OaAddPub.length, 3);
            int i3 = 0;
            while (i3 < ((Object[][]) Vers.i.OaAdd[i][2]).length) {
                this.SaAllAdd[i3] = ((Object[][]) Vers.i.OaAdd[i][2])[i3];
                i3++;
            }
            int i4 = 0;
            while (i4 < Vers.i.OaAddPub.length) {
                this.SaAllAdd[i3] = Vers.i.OaAddPub[i4];
                i4++;
                i3++;
            }
        } else {
            this.SaAllAdd = Vers.i.OaAddPub;
        }
        int i5 = 0;
        while (true) {
            Object[][] objArr = this.SaAllAdd;
            if (i5 < objArr.length) {
                int iIntValue = ((Integer) objArr[i5][i2]).intValue();
                if (iIntValue == 0) {
                    TextLayout textLayout = new TextLayout(getContext());
                    Object[] objArr2 = this.SaAllAdd[i5];
                    textLayout.build(i5, (String) objArr2[1], ((Integer) objArr2[0]).intValue(), this.SaAllAdd[i5][3]);
                    this.Ly.addView(textLayout);
                } else if (iIntValue == i2) {
                    NumLayout numLayout = new NumLayout(getContext());
                    Object[] objArr3 = this.SaAllAdd[i5];
                    numLayout.build(true, i5, (String) objArr3[1], ((Integer) objArr3[0]).intValue(), this.SaAllAdd[i5][3]);
                    this.Ly.addView(numLayout);
                } else if (iIntValue == 3) {
                    StyleLayout styleLayout = new StyleLayout(getContext());
                    Object[] objArr4 = this.SaAllAdd[i5];
                    styleLayout.build(i5, (String) objArr4[1], ((Integer) objArr4[0]).intValue(), this.SaAllAdd[i5][3]);
                    this.Ly.addView(styleLayout);
                } else if (iIntValue == 4) {
                    ChoiceLayout choiceLayout = new ChoiceLayout(getContext());
                    Object[] objArr5 = this.SaAllAdd[i5];
                    choiceLayout.build(true, i5, (String) objArr5[1], ((Integer) objArr5[0]).intValue(), this.SaAllAdd[i5][3]);
                    this.Ly.addView(choiceLayout);
                } else if (iIntValue == 5) {
                    ChoiceLayout choiceLayout2 = new ChoiceLayout(getContext());
                    Object[] objArr6 = this.SaAllAdd[i5];
                    choiceLayout2.build(false, i5, (String) objArr6[1], ((Integer) objArr6[0]).intValue(), this.SaAllAdd[i5][3]);
                    this.Ly.addView(choiceLayout2);
                }
                i5++;
                i2 = 2;
            } else {
                Dl dl = new Dl(getContext());
                dl.builder.setTitle(str);
                dl.builder.setView(scrollView);
                dl.builder.setPositiveButton(R.string.insert, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.u.add.AddClass.2
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i6) {
                        String str2 = new String("");
                        for (int i7 = 0; i7 < AddClass.this.SaAllAdd.length; i7++) {
                            try {
                                int iIntValue2 = ((Integer) AddClass.this.SaAllAdd[i7][2]).intValue();
                                if (iIntValue2 == 0) {
                                    TextLayout textLayout2 = (TextLayout) AddClass.this.Ly.findViewById(i7);
                                    String text = textLayout2.getText((String) AddClass.this.SaAllAdd[i7][4]);
                                    if (textLayout2.getText((String) AddClass.this.SaAllAdd[i7][4]) != null) {
                                        str2 = str2 + text + StringUtils.SPACE;
                                    }
                                } else if (iIntValue2 == 2) {
                                    NumLayout numLayout2 = (NumLayout) AddClass.this.Ly.findViewById(i7);
                                    String text2 = numLayout2.getText((String) AddClass.this.SaAllAdd[i7][4]);
                                    if (numLayout2.getText((String) AddClass.this.SaAllAdd[i7][4]) != null) {
                                        str2 = str2 + text2 + StringUtils.SPACE;
                                    }
                                } else if (iIntValue2 == 3) {
                                    StyleLayout styleLayout2 = (StyleLayout) AddClass.this.Ly.findViewById(i7);
                                    String text3 = styleLayout2.getText((String) AddClass.this.SaAllAdd[i7][4]);
                                    if (styleLayout2.getText((String) AddClass.this.SaAllAdd[i7][4]) != null) {
                                        str2 = str2 + text3 + StringUtils.SPACE;
                                    }
                                } else if (iIntValue2 == 4 || iIntValue2 == 5) {
                                    ChoiceLayout choiceLayout3 = (ChoiceLayout) AddClass.this.Ly.findViewById(i7);
                                    String text4 = choiceLayout3.getText((String) AddClass.this.SaAllAdd[i7][4]);
                                    if (choiceLayout3.getText((String) AddClass.this.SaAllAdd[i7][4]) != null) {
                                        str2 = str2 + text4 + StringUtils.SPACE;
                                    }
                                }
                            } catch (Exception unused) {
                            }
                        }
                        AddClass.this.Eo.insert(((String) Vers.i.OaAdd[i][3]).replace("$", str2));
                    }
                });
                dl.show();
                return;
            }
        }
    }

    public Context getContext() {
        return this.ctx;
    }
}
