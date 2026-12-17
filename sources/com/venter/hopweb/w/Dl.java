package com.venter.hopweb.w;

import android.content.Context;
import android.content.DialogInterface;
import androidx.appcompat.app.AlertDialog;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public class Dl {
    public AlertDialog.Builder builder;
    private Context c;

    public Dl(Context context) {
        this.c = context;
        this.builder = new AlertDialog.Builder(context);
    }

    public Dl(Context context, CharSequence charSequence, CharSequence charSequence2, CharSequence charSequence3) {
        this.c = context;
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        this.builder = builder;
        builder.setTitle(charSequence).setMessage(charSequence2).setPositiveButton(charSequence3, (DialogInterface.OnClickListener) null);
        show();
    }

    public Dl(Context context, int i, int i2, int i3) {
        this.c = context;
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        this.builder = builder;
        builder.setTitle(i).setMessage(i2).setPositiveButton(i3, (DialogInterface.OnClickListener) null);
        show();
    }

    public AlertDialog show() {
        AlertDialog alertDialogShow = this.builder.show();
        alertDialogShow.getWindow().setBackgroundDrawableResource(R.drawable.dialog);
        return alertDialogShow;
    }

    public AlertDialog showNormal() {
        return this.builder.show();
    }

    public AlertDialog create() {
        AlertDialog alertDialogCreate = this.builder.create();
        alertDialogCreate.getWindow().setBackgroundDrawableResource(R.drawable.dialog);
        return alertDialogCreate;
    }
}
