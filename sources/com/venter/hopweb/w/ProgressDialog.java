package com.venter.hopweb.w;

import android.R;
import android.content.Context;
import android.content.DialogInterface;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.u.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class ProgressDialog {
    private AlertDialog ad;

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
    public ProgressDialog(Context context) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setGravity(17);
        ProgressBar progressBar = new ProgressBar(context, null, R.attr.progressBarStyle);
        TextView textView = new TextView(context);
        textView.setText(com.venter.hopweb.R.string.wait);
        textView.setTextColor(ContextCompat.getColor(context, com.venter.hopweb.R.color.activityForeground));
        textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        textView.setGravity(17);
        linearLayout.addView(progressBar);
        linearLayout.addView(textView);
        linearLayout.setPadding(Utils.dp2px(context, 20.0f), Utils.dp2px(context, 20.0f), Utils.dp2px(context, 20.0f), Utils.dp2px(context, 20.0f));
        Dl dl = new Dl(context);
        dl.builder.setView(linearLayout).setCancelable(false).setPositiveButton(com.venter.hopweb.R.string.hide, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.w.ProgressDialog$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
            }
        });
        this.ad = dl.create();
    }

    public void Show(boolean z) {
        this.ad.show();
        this.ad.getButton(-1).setVisibility(z ? 0 : 8);
    }

    public void dismiss() {
        if (isShowing().booleanValue()) {
            this.ad.dismiss();
        }
    }

    public Boolean isShowing() {
        return Boolean.valueOf(this.ad.isShowing());
    }
}
