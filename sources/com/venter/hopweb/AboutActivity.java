package com.venter.hopweb;

import android.content.Context;
import android.content.DialogInterface;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.view.View;
import android.widget.LinearLayout;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.databinding.AboutBinding;
import com.venter.hopweb.u.DonateUtils;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.base.FeedButton;
import java.io.IOException;
import java.io.InputStreamReader;

/* JADX INFO: loaded from: classes2.dex */
public class AboutActivity extends BaseActivity {
    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        AboutBinding aboutBindingInflate = AboutBinding.inflate(getLayoutInflater());
        setContentView(aboutBindingInflate.getRoot());
        aboutBindingInflate.lyAbout.setPadding(0, this.statusBarHeight, 0, 0);
        aboutBindingInflate.aboutVersion.setText(Utils.getVersionName(this));
        ButtonItem buttonItem = new ButtonItem(this, R.drawable.language, R.string.support_website);
        buttonItem.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AboutActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Utils.openUrl(Vers.i.supportWebsiteUrl + "index.html", AboutActivity.this);
            }
        });
        ButtonItem buttonItem2 = new ButtonItem(this, R.drawable.star, R.string.rate_and_feedback);
        buttonItem2.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AboutActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Utils.openUrl(Vers.isForPlay ? Vers.i.playUrl : Vers.i.galaxyStoreUrl, AboutActivity.this);
            }
        });
        if (!Vers.isGlobal) {
            aboutBindingInflate.aboutBtnsBowl.addView(buttonItem);
        }
        if (Vers.isGlobal) {
            aboutBindingInflate.aboutBtnsBowl.addView(buttonItem2);
        }
        ButtonItem buttonItem3 = new ButtonItem(this, R.drawable.update, R.string.check_update);
        buttonItem3.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AboutActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                UpdateManager.checkForDialog(true, AboutActivity.this);
            }
        });
        aboutBindingInflate.aboutBtnsBowl.addView(buttonItem3);
        ButtonItem buttonItem4 = new ButtonItem(this, R.drawable.tips, R.string.update_log);
        buttonItem4.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AboutActivity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    if (Vers.isGlobal) {
                        String str = Utils.read(new InputStreamReader(AboutActivity.this.getAssets().open("update_log_gl.txt")));
                        Dl dl = new Dl(AboutActivity.this);
                        dl.builder.setTitle(AboutActivity.this.getString(R.string.update_log) + " - 2.7.4").setMessage(str).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
                        dl.show();
                    } else {
                        String str2 = Utils.read(new InputStreamReader(AboutActivity.this.getAssets().open("update_log.txt")));
                        Dl dl2 = new Dl(AboutActivity.this);
                        dl2.builder.setTitle(AboutActivity.this.getString(R.string.update_log) + " • 2.7.4").setMessage(str2).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
                        dl2.show();
                    }
                } catch (IOException e) {
                    Utils.showError(AboutActivity.this, e);
                }
            }
        });
        aboutBindingInflate.aboutBtnsBowl.addView(buttonItem4);
        ButtonItem buttonItem5 = new ButtonItem(this, R.drawable.love, R.string.donate);
        buttonItem5.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AboutActivity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                new DonateUtils(AboutActivity.this).showDialog();
            }
        });
        if (!Vers.isGlobal) {
            aboutBindingInflate.aboutBtnsBowl.addView(buttonItem5);
        }
        ButtonItem buttonItem6 = new ButtonItem(this, R.drawable.group, R.string.join_group);
        buttonItem6.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AboutActivity.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (Vers.isGlobal) {
                    Utils.showTGGroup(AboutActivity.this);
                } else {
                    Utils.showQQGroup(AboutActivity.this);
                }
            }
        });
        aboutBindingInflate.aboutBtnsBowl.addView(buttonItem6);
        ButtonItem buttonItem7 = new ButtonItem(this, R.drawable.copyright, R.string.copyright);
        buttonItem7.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AboutActivity.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AboutActivity aboutActivity = AboutActivity.this;
                new Dl(aboutActivity, aboutActivity.getString(R.string.copyright), AboutActivity.this.getString(R.string.copyright_msg), AboutActivity.this.getString(android.R.string.ok));
            }
        });
        if (!Vers.isGlobal) {
            aboutBindingInflate.aboutBtnsBowl.addView(buttonItem7);
        }
        aboutBindingInflate.usBtn.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AboutActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$0(view);
            }
        });
        aboutBindingInflate.ppBtn.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.AboutActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$1(view);
            }
        });
        if (Vers.isGlobal) {
            aboutBindingInflate.usBtn.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$0(View view) {
        Utils.openUrl(Vers.i.venterWebsiteUrl + "privacy/hopweb/user-agreement.html", this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$1(View view) {
        if (Vers.isGlobal) {
            Utils.openUrl(Vers.i.venterWebsiteUrl + "privacy/hopweb/privacy-policy-global.html", this);
        } else {
            Utils.openUrl(Vers.i.venterWebsiteUrl + "privacy/hopweb/privacy-policy.html", this);
        }
    }

    private class ButtonItem extends LinearLayout {
        FeedButton fbtn;

        public ButtonItem(Context context, int i, int i2) {
            super(context);
            Drawable drawable = AppCompatResources.getDrawable(context, i);
            drawable.setTint(ContextCompat.getColor(context, R.color.colorPrimary));
            this.fbtn = new FeedButton(context, i2, -1, drawable);
            setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
            addView(this.fbtn);
        }

        @Override // android.view.View
        public void setOnClickListener(View.OnClickListener onClickListener) {
            this.fbtn.setOnClickListener(onClickListener);
        }
    }
}
