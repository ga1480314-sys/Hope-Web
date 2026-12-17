package com.venter.hopweb;

import android.os.Bundle;
import android.view.View;
import com.venter.hopweb.databinding.IdeaSkyUploadFinishBinding;
import com.venter.hopweb.u.Utils;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: IdeaSkyUploadFinishActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0014R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\r"}, d2 = {"Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;)V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class IdeaSkyUploadFinishActivity extends BaseActivity {
    public IdeaSkyUploadFinishBinding binding;

    public final IdeaSkyUploadFinishBinding getBinding() {
        IdeaSkyUploadFinishBinding ideaSkyUploadFinishBinding = this.binding;
        if (ideaSkyUploadFinishBinding != null) {
            return ideaSkyUploadFinishBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(IdeaSkyUploadFinishBinding ideaSkyUploadFinishBinding) {
        Intrinsics.checkNotNullParameter(ideaSkyUploadFinishBinding, "<set-?>");
        this.binding = ideaSkyUploadFinishBinding;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        IdeaSkyUploadFinishBinding ideaSkyUploadFinishBindingInflate = IdeaSkyUploadFinishBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(ideaSkyUploadFinishBindingInflate, "inflate(layoutInflater)");
        setBinding(ideaSkyUploadFinishBindingInflate);
        setContentView(getBinding().getRoot());
        IdeaSkyUploadFinishActivity ideaSkyUploadFinishActivity = this;
        getBinding().containerLayout.setPadding(Utils.dp2px(ideaSkyUploadFinishActivity, 40.0f), Utils.dp2px(ideaSkyUploadFinishActivity, 40.0f) + this.statusBarHeight, Utils.dp2px(ideaSkyUploadFinishActivity, 40.0f), Utils.dp2px(ideaSkyUploadFinishActivity, 40.0f));
        getBinding().ivOk.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyUploadFinishActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyUploadFinishActivity.onCreate$lambda$0(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(IdeaSkyUploadFinishActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.finish();
    }
}
