package com.venter.hopweb;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import com.umeng.analytics.pro.bh;
import com.venter.hopweb.databinding.PolicyBinding;
import com.venter.hopweb.u.TipsManager;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: PolicyActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0014R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\r"}, d2 = {"Lcom/venter/hopweb/PolicyActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/PolicyBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/PolicyBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/PolicyBinding;)V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class PolicyActivity extends BaseActivity {
    public PolicyBinding binding;

    public final PolicyBinding getBinding() {
        PolicyBinding policyBinding = this.binding;
        if (policyBinding != null) {
            return policyBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(PolicyBinding policyBinding) {
        Intrinsics.checkNotNullParameter(policyBinding, "<set-?>");
        this.binding = policyBinding;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        PolicyBinding policyBindingInflate = PolicyBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(policyBindingInflate, "inflate(layoutInflater)");
        setBinding(policyBindingInflate);
        setContentView(getBinding().getRoot());
        try {
            getBinding().usBtn.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PolicyActivity.onCreate$lambda$0(this.f$0, view);
                }
            });
            getBinding().ppBtn.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PolicyActivity.onCreate$lambda$1(this.f$0, view);
                }
            });
            getBinding().ivOk.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PolicyActivity.onCreate$lambda$2(this.f$0, view);
                }
            });
            getBinding().ivNo.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PolicyActivity.onCreate$lambda$3(this.f$0, view);
                }
            });
        } catch (IOException e) {
            Utils.showError(this, e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(PolicyActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.openUrl(Vers.i.venterWebsiteUrl + "privacy/hopweb/user-agreement.html", this$0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$1(PolicyActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.openUrl(Vers.i.venterWebsiteUrl + "privacy/hopweb/privacy-policy.html", this$0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$2(PolicyActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        PolicyActivity policyActivity = this$0;
        TipsManager.create(bh.bt, policyActivity);
        this$0.startActivity(new Intent(policyActivity, (Class<?>) MainActivity.class));
        this$0.finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$3(PolicyActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.finish();
    }
}
