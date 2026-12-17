package com.venter.hopweb;

import android.os.Bundle;
import android.view.View;
import com.venter.hopweb.databinding.AbiWarningBinding;
import com.venter.hopweb.u.TipsManager;
import com.venter.hopweb.u.Vers;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ABIWarningActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0014R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\r"}, d2 = {"Lcom/venter/hopweb/ABIWarningActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/AbiWarningBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/AbiWarningBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/AbiWarningBinding;)V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ABIWarningActivity extends BaseActivity {
    public AbiWarningBinding binding;

    public final AbiWarningBinding getBinding() {
        AbiWarningBinding abiWarningBinding = this.binding;
        if (abiWarningBinding != null) {
            return abiWarningBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(AbiWarningBinding abiWarningBinding) {
        Intrinsics.checkNotNullParameter(abiWarningBinding, "<set-?>");
        this.binding = abiWarningBinding;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        AbiWarningBinding abiWarningBindingInflate = AbiWarningBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(abiWarningBindingInflate, "inflate(layoutInflater)");
        setBinding(abiWarningBindingInflate);
        setContentView(getBinding().getRoot());
        if (!Vers.isArm) {
            getBinding().text.setText(R.string.abi_x86_warning);
        }
        getBinding().ivOk.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ABIWarningActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ABIWarningActivity.onCreate$lambda$0(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(ABIWarningActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        TipsManager.create("abi_warning", this$0);
        this$0.finish();
    }
}
