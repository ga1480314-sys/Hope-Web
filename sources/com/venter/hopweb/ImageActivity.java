package com.venter.hopweb;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Bundle;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.view.ViewCompat;
import com.venter.hopweb.u.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class ImageActivity extends BaseActivity {
    boolean isDark = true;

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        String stringExtra = getIntent().getStringExtra("file");
        final LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        linearLayout.setGravity(17);
        final TextView textView = new TextView(this);
        textView.setText(R.string.image_destroy_or_big);
        textView.setTextColor(-1);
        linearLayout.addView(textView);
        Utils.setMargin(textView, Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f));
        textView.setVisibility(8);
        ImageView imageView = new ImageView(this);
        try {
            Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(stringExtra);
            if (bitmapDecodeFile.getByteCount() >= 104857600) {
                throw new Exception();
            }
            imageView.setImageBitmap(bitmapDecodeFile);
            linearLayout.addView(imageView);
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ImageActivity.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (ImageActivity.this.isDark) {
                        linearLayout.setBackgroundColor(-1);
                        textView.setTextColor(ViewCompat.MEASURED_STATE_MASK);
                        ImageActivity.this.isDark = false;
                    } else {
                        linearLayout.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
                        textView.setTextColor(-1);
                        ImageActivity.this.isDark = true;
                    }
                }
            });
            setContentView(linearLayout);
        } catch (Exception unused) {
            textView.setVisibility(0);
        }
    }
}
