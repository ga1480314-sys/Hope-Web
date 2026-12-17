package com.venter.hopweb;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import com.venter.hopweb.databinding.IdeaskyUploadChooseBinding;
import com.venter.hopweb.u.Vers;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;

/* JADX INFO: compiled from: IdeaSkyUploadChooseActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0014J\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\u000fH\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\u0010"}, d2 = {"Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;)V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", MSVSSConstants.WRITABLE_SKIP, "isGlobal", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class IdeaSkyUploadChooseActivity extends BaseActivity {
    public IdeaskyUploadChooseBinding binding;

    public final IdeaskyUploadChooseBinding getBinding() {
        IdeaskyUploadChooseBinding ideaskyUploadChooseBinding = this.binding;
        if (ideaskyUploadChooseBinding != null) {
            return ideaskyUploadChooseBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(IdeaskyUploadChooseBinding ideaskyUploadChooseBinding) {
        Intrinsics.checkNotNullParameter(ideaskyUploadChooseBinding, "<set-?>");
        this.binding = ideaskyUploadChooseBinding;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        IdeaskyUploadChooseBinding ideaskyUploadChooseBindingInflate = IdeaskyUploadChooseBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(ideaskyUploadChooseBindingInflate, "inflate(layoutInflater)");
        setBinding(ideaskyUploadChooseBindingInflate);
        setContentView(getBinding().getRoot());
        getBinding().ideaskyCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyUploadChooseActivity.onCreate$lambda$0(this.f$0, view);
            }
        });
        getBinding().ideaskyGlobalCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyUploadChooseActivity.onCreate$lambda$1(this.f$0, view);
            }
        });
        if (Vers.isGlobal) {
            skip(true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(IdeaSkyUploadChooseActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.skip(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$1(IdeaSkyUploadChooseActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.skip(true);
    }

    private final void skip(boolean isGlobal) {
        Intent intent = new Intent(this, (Class<?>) IdeaSkyUploadActivity.class);
        if (getIntent().getStringExtra("projPath") != null) {
            intent.putExtra("projPath", getIntent().getStringExtra("projPath"));
        }
        intent.putExtra("isGlobal", isGlobal);
        startActivity(intent);
        finish();
    }
}
