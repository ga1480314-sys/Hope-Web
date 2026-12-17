package com.venter.hopweb.u.add;

import android.content.Context;
import android.content.DialogInterface;
import com.venter.hopweb.EditorManager;
import com.venter.hopweb.R;
import com.venter.hopweb.w.Dl;

/* JADX INFO: loaded from: classes2.dex */
public class AddScript {
    public AddScript(Context context, final Object[][] objArr) {
        String[] strArr = new String[objArr.length];
        for (int i = 0; i < objArr.length; i++) {
            strArr[i] = context.getString(((Integer) objArr[i][0]).intValue());
        }
        Dl dl = new Dl(context);
        dl.builder.setTitle(R.string.insert);
        dl.builder.setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.u.add.AddScript.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                EditorManager.nowEditor.insert((String) objArr[i2][1]);
            }
        });
        dl.show();
    }
}
