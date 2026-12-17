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
import com.venter.hopweb.w.base.StyleLayout;
import com.venter.hopweb.w.base.TextLayout;

/* JADX INFO: loaded from: classes2.dex */
public class AddCSS {
    Editor Eo;
    LinearLayout Ly;
    Context ctx;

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
    public AddCSS(Context context, final Editor editor) {
        this.ctx = context;
        this.Eo = editor;
        String str = context.getString(R.string.insert) + "CSS";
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
        final TextLayout textLayout = new TextLayout(context);
        textLayout.build(0, "Selector", R.string.add_css_name, null);
        this.Ly.addView(textLayout);
        final StyleLayout styleLayout = new StyleLayout(context);
        styleLayout.build(1, "Style", R.string.style, null);
        this.Ly.addView(styleLayout);
        Dl dl = new Dl(context);
        dl.builder.setTitle(str);
        dl.builder.setView(scrollView);
        dl.builder.setPositiveButton(R.string.insert, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.u.add.AddCSS.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (textLayout.getText("$") == null || styleLayout.getText("$") == null) {
                    EditorManager.activity.toast(R.string.add_table_err);
                    return;
                }
                editor.insert(textLayout.getText("$\n") + "{\n" + styleLayout.getText("    $\n") + "}\n");
            }
        });
        dl.show();
    }
}
