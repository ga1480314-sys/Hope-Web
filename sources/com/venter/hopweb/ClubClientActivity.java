package com.venter.hopweb;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.databinding.ClubClientBinding;
import com.venter.hopweb.u.Vers;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ClubClientActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0014J\u0012\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016J\u001a\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\u0016"}, d2 = {"Lcom/venter/hopweb/ClubClientActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/ClubClientBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/ClubClientBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/ClubClientBinding;)V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateOptionsMenu", "", "menu", "Landroid/view/Menu;", "onKeyDown", "keyCode", "", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ClubClientActivity extends BaseActivity {
    public ClubClientBinding binding;

    public final ClubClientBinding getBinding() {
        ClubClientBinding clubClientBinding = this.binding;
        if (clubClientBinding != null) {
            return clubClientBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(ClubClientBinding clubClientBinding) {
        Intrinsics.checkNotNullParameter(clubClientBinding, "<set-?>");
        this.binding = clubClientBinding;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        ClubClientBinding clubClientBindingInflate = ClubClientBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(clubClientBindingInflate, "inflate(layoutInflater)");
        setBinding(clubClientBindingInflate);
        setContentView(getBinding().getRoot());
        setSupportActionBar(getBinding().toolbar);
        getBinding().clientWebView.setWebViewClient(new WebViewClient() { // from class: com.venter.hopweb.ClubClientActivity.onCreate.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                return false;
            }

            @Override // android.webkit.WebViewClient
            public void onPageStarted(WebView view, String url, Bitmap favicon) {
                super.onPageStarted(view, url, favicon);
                ClubClientActivity.this.getBinding().progressLayout.setVisibility(0);
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView view, String url) {
                super.onPageFinished(view, url);
                ClubClientActivity.this.getBinding().progressLayout.setVisibility(8);
            }
        });
        if (Vers.getClubIDFile(this).exists()) {
            getBinding().clientWebView.openClubCenter();
        } else {
            getBinding().clientWebView.openLogin();
        }
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == 4) {
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        Intrinsics.checkNotNull(menu);
        MenuItem menuItemAdd = menu.add(0, 0, 0, R.string.close);
        ClubClientActivity clubClientActivity = this;
        Drawable drawable = AppCompatResources.getDrawable(clubClientActivity, R.drawable.close);
        Intrinsics.checkNotNull(drawable);
        drawable.mutate();
        drawable.setTint(ContextCompat.getColor(clubClientActivity, R.color.activityForeground));
        menuItemAdd.setIcon(drawable);
        menuItemAdd.setShowAsAction(1);
        menuItemAdd.setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.ClubClientActivity$$ExternalSyntheticLambda0
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return ClubClientActivity.onCreateOptionsMenu$lambda$0(this.f$0, menuItem);
            }
        });
        return super.onCreateOptionsMenu(menu);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onCreateOptionsMenu$lambda$0(ClubClientActivity this$0, MenuItem it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(it, "it");
        this$0.finish();
        return true;
    }
}
