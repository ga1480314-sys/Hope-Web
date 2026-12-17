package com.venter.hopweb;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.Editable;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.content.ContextCompat;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelLazy;
import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStore;
import androidx.lifecycle.viewmodel.CreationExtras;
import com.bumptech.glide.Glide;
import com.bumptech.glide.load.resource.drawable.DrawableTransitionOptions;
import com.google.android.material.card.MaterialCardView;
import com.google.android.material.textfield.TextInputEditText;
import com.google.gson.JsonObject;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.databinding.IdeaSkyUploadBinding;
import com.venter.hopweb.ideasky.ServerHelper;
import com.venter.hopweb.u.MailStation;
import com.venter.hopweb.u.ProjectHelper;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.ZipUtil;
import com.venter.hopweb.w.Dl;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import javax.mail.MessagingException;
import kotlin.Lazy;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.text.StringsKt;
import org.bouncycastle.i18n.MessageBundle;
import org.eclipse.jgit.lib.ConfigConstants;

/* JADX INFO: compiled from: IdeaSkyUploadActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\u0018\u00002\u00020\u0001:\u0003$%&B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\u001d\u001a\u00020\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010 H\u0014J\u0010\u0010!\u001a\u00020\u001e2\u0006\u0010\"\u001a\u00020 H\u0014J\b\u0010#\u001a\u00020\u001eH\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0010\u0012\f\u0012\n \u0010*\u0004\u0018\u00010\u000f0\u000f0\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\u00020\u00148BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0015\u0010\u0016R.\u0010\u0017\u001a\"\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u0018j\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0019\u0018\u0001`\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006'²\u0006\n\u0010(\u001a\u00020)X\u008a\u0084\u0002²\u0006\n\u0010(\u001a\u00020)X\u008a\u0084\u0002"}, d2 = {"Lcom/venter/hopweb/IdeaSkyUploadActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;)V", "isGlobal", "", "pendingScreenshotCardView", "Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;", "pickImageLauncher", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "pidNumber", "", "screenshotCardViewOnClickListener", "Landroid/view/View$OnClickListener;", "getScreenshotCardViewOnClickListener", "()Landroid/view/View$OnClickListener;", "screenshotsBitmapMap", "Ljava/util/HashMap;", "Landroid/graphics/Bitmap;", "Lkotlin/collections/HashMap;", "selectedProjFolder", "Ljava/io/File;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onSaveInstanceState", "outState", "stepToInfInterface", "ScreenshotCardView", "UiState", "UploaderViewModel", "app_release", "viewModel", "Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class IdeaSkyUploadActivity extends BaseActivity {
    public IdeaSkyUploadBinding binding;
    private boolean isGlobal;
    private ScreenshotCardView pendingScreenshotCardView;
    private final ActivityResultLauncher<Intent> pickImageLauncher;
    private int pidNumber;
    private HashMap<Integer, Bitmap> screenshotsBitmapMap;
    private File selectedProjFolder;

    /* JADX INFO: Access modifiers changed from: private */
    public static final void stepToInfInterface$lambda$19$lambda$18() {
    }

    /* JADX INFO: compiled from: IdeaSkyUploadActivity.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001BE\u0012(\b\u0002\u0010\u0002\u001a\"\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0003j\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u0001`\u0006\u0012\b\b\u0002\u0010\u0007\u001a\u00020\u0004\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\u0002\u0010\nJ)\u0010\u0017\u001a\"\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0003j\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u0001`\u0006HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0004HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\tHÆ\u0003JI\u0010\u001a\u001a\u00020\u00002(\b\u0002\u0010\u0002\u001a\"\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0003j\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u0001`\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00042\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\tHÆ\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001e\u001a\u00020\u0004HÖ\u0001J\t\u0010\u001f\u001a\u00020 HÖ\u0001R\u001a\u0010\u0007\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000eR:\u0010\u0002\u001a\"\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0003j\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u0001`\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001c\u0010\b\u001a\u0004\u0018\u00010\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u0014\"\u0004\b\u0015\u0010\u0016¨\u0006!"}, d2 = {"Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;", "", "screenshotsBitmapMap", "Ljava/util/HashMap;", "", "Landroid/graphics/Bitmap;", "Lkotlin/collections/HashMap;", "pidNumber", "selectedProjFolder", "Ljava/io/File;", "(Ljava/util/HashMap;ILjava/io/File;)V", "getPidNumber", "()I", "setPidNumber", "(I)V", "getScreenshotsBitmapMap", "()Ljava/util/HashMap;", "setScreenshotsBitmapMap", "(Ljava/util/HashMap;)V", "getSelectedProjFolder", "()Ljava/io/File;", "setSelectedProjFolder", "(Ljava/io/File;)V", "component1", "component2", "component3", ConfigConstants.CONFIG_RENAMELIMIT_COPY, "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final /* data */ class UiState {
        private int pidNumber;
        private HashMap<Integer, Bitmap> screenshotsBitmapMap;
        private File selectedProjFolder;

        public UiState() {
            this(null, 0, null, 7, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ UiState copy$default(UiState uiState, HashMap map, int i, File file, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                map = uiState.screenshotsBitmapMap;
            }
            if ((i2 & 2) != 0) {
                i = uiState.pidNumber;
            }
            if ((i2 & 4) != 0) {
                file = uiState.selectedProjFolder;
            }
            return uiState.copy(map, i, file);
        }

        public final HashMap<Integer, Bitmap> component1() {
            return this.screenshotsBitmapMap;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getPidNumber() {
            return this.pidNumber;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final File getSelectedProjFolder() {
            return this.selectedProjFolder;
        }

        public final UiState copy(HashMap<Integer, Bitmap> screenshotsBitmapMap, int pidNumber, File selectedProjFolder) {
            return new UiState(screenshotsBitmapMap, pidNumber, selectedProjFolder);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof UiState)) {
                return false;
            }
            UiState uiState = (UiState) other;
            return Intrinsics.areEqual(this.screenshotsBitmapMap, uiState.screenshotsBitmapMap) && this.pidNumber == uiState.pidNumber && Intrinsics.areEqual(this.selectedProjFolder, uiState.selectedProjFolder);
        }

        public int hashCode() {
            HashMap<Integer, Bitmap> map = this.screenshotsBitmapMap;
            int iHashCode = (((map == null ? 0 : map.hashCode()) * 31) + Integer.hashCode(this.pidNumber)) * 31;
            File file = this.selectedProjFolder;
            return iHashCode + (file != null ? file.hashCode() : 0);
        }

        public String toString() {
            return "UiState(screenshotsBitmapMap=" + this.screenshotsBitmapMap + ", pidNumber=" + this.pidNumber + ", selectedProjFolder=" + this.selectedProjFolder + ")";
        }

        public UiState(HashMap<Integer, Bitmap> map, int i, File file) {
            this.screenshotsBitmapMap = map;
            this.pidNumber = i;
            this.selectedProjFolder = file;
        }

        public /* synthetic */ UiState(HashMap map, int i, File file, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this((i2 & 1) != 0 ? null : map, (i2 & 2) != 0 ? 0 : i, (i2 & 4) != 0 ? null : file);
        }

        public final HashMap<Integer, Bitmap> getScreenshotsBitmapMap() {
            return this.screenshotsBitmapMap;
        }

        public final void setScreenshotsBitmapMap(HashMap<Integer, Bitmap> map) {
            this.screenshotsBitmapMap = map;
        }

        public final int getPidNumber() {
            return this.pidNumber;
        }

        public final void setPidNumber(int i) {
            this.pidNumber = i;
        }

        public final File getSelectedProjFolder() {
            return this.selectedProjFolder;
        }

        public final void setSelectedProjFolder(File file) {
            this.selectedProjFolder = file;
        }
    }

    public IdeaSkyUploadActivity() {
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda9
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                IdeaSkyUploadActivity.pickImageLauncher$lambda$23(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResul…        }\n        }\n    }");
        this.pickImageLauncher = activityResultLauncherRegisterForActivityResult;
    }

    /* JADX INFO: compiled from: IdeaSkyUploadActivity.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0007"}, d2 = {"Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;", "Landroidx/lifecycle/ViewModel;", "()V", "uiState", "Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;", "getUiState", "()Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class UploaderViewModel extends ViewModel {
        private final UiState uiState = new UiState(null, 0, null, 7, null);

        public final UiState getUiState() {
            return this.uiState;
        }
    }

    public final IdeaSkyUploadBinding getBinding() {
        IdeaSkyUploadBinding ideaSkyUploadBinding = this.binding;
        if (ideaSkyUploadBinding != null) {
            return ideaSkyUploadBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(IdeaSkyUploadBinding ideaSkyUploadBinding) {
        Intrinsics.checkNotNullParameter(ideaSkyUploadBinding, "<set-?>");
        this.binding = ideaSkyUploadBinding;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        IdeaSkyUploadBinding ideaSkyUploadBindingInflate = IdeaSkyUploadBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(ideaSkyUploadBindingInflate, "inflate(layoutInflater)");
        setBinding(ideaSkyUploadBindingInflate);
        setContentView(getBinding().getRoot());
        final IdeaSkyUploadActivity ideaSkyUploadActivity = this;
        final Function0 function0 = null;
        UiState uiState = onCreate$lambda$0(new ViewModelLazy(Reflection.getOrCreateKotlinClass(UploaderViewModel.class), new Function0<ViewModelStore>() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$2
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ViewModelStore invoke() {
                ViewModelStore viewModelStore = ideaSkyUploadActivity.getViewModelStore();
                Intrinsics.checkNotNullExpressionValue(viewModelStore, "viewModelStore");
                return viewModelStore;
            }
        }, new Function0<ViewModelProvider.Factory>() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$1
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ViewModelProvider.Factory invoke() {
                ViewModelProvider.Factory defaultViewModelProviderFactory = ideaSkyUploadActivity.getDefaultViewModelProviderFactory();
                Intrinsics.checkNotNullExpressionValue(defaultViewModelProviderFactory, "defaultViewModelProviderFactory");
                return defaultViewModelProviderFactory;
            }
        }, new Function0<CreationExtras>() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final CreationExtras invoke() {
                CreationExtras creationExtras;
                Function0 function1 = function0;
                if (function1 != null && (creationExtras = (CreationExtras) function1.invoke()) != null) {
                    return creationExtras;
                }
                CreationExtras defaultViewModelCreationExtras = ideaSkyUploadActivity.getDefaultViewModelCreationExtras();
                Intrinsics.checkNotNullExpressionValue(defaultViewModelCreationExtras, "this.defaultViewModelCreationExtras");
                return defaultViewModelCreationExtras;
            }
        })).getUiState();
        HashMap<Integer, Bitmap> screenshotsBitmapMap = uiState.getScreenshotsBitmapMap();
        if (screenshotsBitmapMap == null) {
            screenshotsBitmapMap = new HashMap<>();
        }
        this.screenshotsBitmapMap = screenshotsBitmapMap;
        this.pidNumber = uiState.getPidNumber();
        this.selectedProjFolder = uiState.getSelectedProjFolder();
        this.isGlobal = getIntent().getBooleanExtra("isGlobal", false);
        if (getIntent().getStringExtra("projPath") != null && this.selectedProjFolder == null) {
            String stringExtra = getIntent().getStringExtra("projPath");
            Intrinsics.checkNotNull(stringExtra);
            this.selectedProjFolder = new File(stringExtra);
        }
        if (this.isGlobal) {
            getBinding().ideaskyBrandImageView.setImageResource(R.drawable.ideasky_brand_global);
        }
        new Thread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyUploadActivity.onCreate$lambda$3(this.f$0);
            }
        }).start();
        getBinding().infHiderCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyUploadActivity.onCreate$lambda$4(this.f$0, view);
            }
        });
        getBinding().chooseProjCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyUploadActivity.onCreate$lambda$7(this.f$0, view);
            }
        });
        getBinding().ivOk.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyUploadActivity.onCreate$lambda$14(this.f$0, view);
            }
        });
        if (this.selectedProjFolder != null) {
            stepToInfInterface();
        }
        HashMap<Integer, Bitmap> map = this.screenshotsBitmapMap;
        if (map == null) {
            IdeaSkyUploadActivity ideaSkyUploadActivity2 = this;
            int i = this.pidNumber;
            this.pidNumber = i + 1;
            ScreenshotCardView screenshotCardView = new ScreenshotCardView(ideaSkyUploadActivity2, i);
            screenshotCardView.setOnClickListener(getScreenshotCardViewOnClickListener());
            ScreenshotCardView screenshotCardView2 = screenshotCardView;
            getBinding().screenshotsLayout.addView(screenshotCardView2);
            Utils.setMargins(screenshotCardView2, Utils.dp2px(ideaSkyUploadActivity2, 10.0f));
            return;
        }
        Intrinsics.checkNotNull(map);
        for (Pair pair : MapsKt.toList(map)) {
            int iIntValue = ((Number) pair.getFirst()).intValue();
            Bitmap bitmap = (Bitmap) pair.getSecond();
            IdeaSkyUploadActivity ideaSkyUploadActivity3 = this;
            ScreenshotCardView screenshotCardView3 = new ScreenshotCardView(ideaSkyUploadActivity3, iIntValue);
            screenshotCardView3.setImage(bitmap);
            screenshotCardView3.setOnClickListener(getScreenshotCardViewOnClickListener());
            ScreenshotCardView screenshotCardView4 = screenshotCardView3;
            getBinding().screenshotsLayout.addView(screenshotCardView4);
            Utils.setMargins(screenshotCardView4, Utils.dp2px(ideaSkyUploadActivity3, 10.0f));
            getBinding().posterTipTextView.setVisibility(0);
        }
        IdeaSkyUploadActivity ideaSkyUploadActivity4 = this;
        ScreenshotCardView screenshotCardView5 = new ScreenshotCardView(ideaSkyUploadActivity4, this.pidNumber - 1);
        screenshotCardView5.setOnClickListener(getScreenshotCardViewOnClickListener());
        ScreenshotCardView screenshotCardView6 = screenshotCardView5;
        getBinding().screenshotsLayout.addView(screenshotCardView6);
        Utils.setMargins(screenshotCardView6, Utils.dp2px(ideaSkyUploadActivity4, 10.0f));
    }

    private static final UploaderViewModel onCreate$lambda$0(Lazy<UploaderViewModel> lazy) {
        return lazy.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$3(final IdeaSkyUploadActivity this$0) {
        final String string;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            string = ServerHelper.INSTANCE.getUploadInformation(this$0.isGlobal);
        } catch (Exception unused) {
            string = this$0.getString(R.string.had_accident);
            Intrinsics.checkNotNullExpressionValue(string, "{\n                    ge…cident)\n                }");
        }
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyUploadActivity.onCreate$lambda$3$lambda$2(this.f$0, string);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$3$lambda$2(IdeaSkyUploadActivity this$0, String inf) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(inf, "$inf");
        this$0.getBinding().infTextView.setText(inf);
        this$0.getBinding().progressBar.setVisibility(8);
        this$0.getBinding().infTextView.setVisibility(0);
        this$0.getBinding().infHiderCardView.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$4(IdeaSkyUploadActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (this$0.getBinding().infTextView.getVisibility() == 0) {
            this$0.getBinding().infTextView.setVisibility(8);
            this$0.getBinding().infHiderTextView.setText(R.string.diaplay);
        } else {
            this$0.getBinding().infTextView.setVisibility(0);
            this$0.getBinding().infHiderTextView.setText(R.string.hide);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$7(final IdeaSkyUploadActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        IdeaSkyUploadActivity ideaSkyUploadActivity = this$0;
        final ProjectAdapter.DataBean[] allDataBeanArray = ProjectHelper.INSTANCE.getAllDataBeanArray(ideaSkyUploadActivity);
        if (allDataBeanArray.length == 0) {
            this$0.toast(R.string.no_projects);
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (ProjectAdapter.DataBean dataBean : allDataBeanArray) {
            arrayList.add(dataBean.getTitle());
        }
        Dl dl = new Dl(ideaSkyUploadActivity);
        dl.builder.setTitle(R.string.choose_project).setItems((CharSequence[]) arrayList.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                IdeaSkyUploadActivity.onCreate$lambda$7$lambda$6(this.f$0, allDataBeanArray, dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$7$lambda$6(IdeaSkyUploadActivity this$0, ProjectAdapter.DataBean[] projectsDataBeanArray, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(projectsDataBeanArray, "$projectsDataBeanArray");
        this$0.getBinding().projIconImageView.setImageBitmap(projectsDataBeanArray[i].getIcon());
        this$0.getBinding().projNameTextView.setText(projectsDataBeanArray[i].getTitle());
        this$0.getBinding().projIconImageView.setVisibility(0);
        this$0.selectedProjFolder = projectsDataBeanArray[i].getFile();
        this$0.getBinding().ivOk.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$14(final IdeaSkyUploadActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (this$0.getBinding().projectChooseLayout.getVisibility() == 0) {
            this$0.stepToInfInterface();
            return;
        }
        Editable text = this$0.getBinding().titleEditText.getText();
        Intrinsics.checkNotNull(text);
        final String string = StringsKt.trim(text).toString();
        Editable text2 = this$0.getBinding().descriptionEditText.getText();
        Intrinsics.checkNotNull(text2);
        final String string2 = StringsKt.trim(text2).toString();
        Editable text3 = this$0.getBinding().longDescriptionEditText.getText();
        Intrinsics.checkNotNull(text3);
        final String string3 = StringsKt.trim(text3).toString();
        Editable text4 = this$0.getBinding().authorEditText.getText();
        Intrinsics.checkNotNull(text4);
        final String string4 = StringsKt.trim(text4).toString();
        Editable text5 = this$0.getBinding().websiteEditText.getText();
        Intrinsics.checkNotNull(text5);
        final String string5 = StringsKt.trim(text5).toString();
        if (!Intrinsics.areEqual(string, "") && !Intrinsics.areEqual(string2, "") && !Intrinsics.areEqual(string4, "")) {
            HashMap<Integer, Bitmap> map = this$0.screenshotsBitmapMap;
            Intrinsics.checkNotNull(map);
            if (map.size() != 0) {
                if (!Intrinsics.areEqual(string5, "") && !StringsKt.startsWith$default(string5, "http://", false, 2, (Object) null) && !StringsKt.startsWith$default(string5, "https://", false, 2, (Object) null)) {
                    new Dl(this$0, R.string.invalid_website, R.string.website_rule, android.R.string.ok);
                    return;
                } else {
                    Utils.showWaitAndRunInThread(false, this$0, new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda5
                        @Override // java.lang.Runnable
                        public final void run() throws IOException {
                            IdeaSkyUploadActivity.onCreate$lambda$14$lambda$13(this.f$0, string, string2, string3, string4, string5);
                        }
                    });
                    return;
                }
            }
        }
        this$0.toast(R.string.add_table_err);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$14$lambda$13(final IdeaSkyUploadActivity this$0, String title, String description, String longDescription, String author, String website) throws IOException {
        Runnable runnable;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(title, "$title");
        Intrinsics.checkNotNullParameter(description, "$description");
        Intrinsics.checkNotNullParameter(longDescription, "$longDescription");
        Intrinsics.checkNotNullParameter(author, "$author");
        Intrinsics.checkNotNullParameter(website, "$website");
        File file = new File(this$0.getFilesDir(), "upload_cache");
        Utils.delete(file.getPath());
        file.mkdirs();
        JsonObject jsonObject = new JsonObject();
        jsonObject.addProperty(MessageBundle.TITLE_ENTRY, title);
        jsonObject.addProperty("description", description);
        if (!Intrinsics.areEqual(longDescription, "")) {
            jsonObject.addProperty("long_description", longDescription);
        }
        jsonObject.addProperty("author", author);
        if (!Intrinsics.areEqual(website, "")) {
            jsonObject.addProperty("website", website);
        }
        HashMap<Integer, Bitmap> map = this$0.screenshotsBitmapMap;
        Intrinsics.checkNotNull(map);
        if (map.size() > 1) {
            HashMap<Integer, Bitmap> map2 = this$0.screenshotsBitmapMap;
            Intrinsics.checkNotNull(map2);
            jsonObject.addProperty("screenshots_number", Integer.valueOf(map2.size() - 1));
        }
        jsonObject.addProperty("time", Utils.getTimeText("yyyy-M-dd"));
        File file2 = new File(file, "source.zip");
        File file3 = new File(file, "inf.json");
        File file4 = new File(file, "poster.png");
        file3.createNewFile();
        Utils.write(jsonObject.toString(), file3);
        try {
            try {
                try {
                    FileOutputStream fileOutputStream = new FileOutputStream(file2);
                    File file5 = this$0.selectedProjFolder;
                    Intrinsics.checkNotNull(file5);
                    ZipUtil.toZip(file5.getPath(), fileOutputStream, true);
                    HashMap<Integer, Bitmap> map3 = this$0.screenshotsBitmapMap;
                    Intrinsics.checkNotNull(map3);
                    Collection<Bitmap> collectionValues = map3.values();
                    Intrinsics.checkNotNullExpressionValue(collectionValues, "screenshotsBitmapMap!!.values");
                    int i = 0;
                    Bitmap[] bitmapArr = (Bitmap[]) collectionValues.toArray(new Bitmap[0]);
                    Utils.saveBitmapAsPng(bitmapArr[0], file4);
                    for (Object obj : ArraysKt.drop(bitmapArr, 1)) {
                        int i2 = i + 1;
                        if (i < 0) {
                            CollectionsKt.throwIndexOverflow();
                        }
                        Utils.saveBitmapAsPng((Bitmap) obj, new File(file, i2 + ".png"));
                        i = i2;
                    }
                    File file6 = new File(this$0.getFilesDir(), "res.zip");
                    ZipUtil.toZip(file.getPath(), new FileOutputStream(file6), true);
                    MailStation.INSTANCE.sendMail((this$0.isGlobal ? "[ideaSky Global]" : "[ideaSky]") + title, "Author: " + author + "<br>Description: " + description + "<br>Long Description: " + longDescription, file6);
                    file6.delete();
                    this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda11
                        @Override // java.lang.Runnable
                        public final void run() {
                            IdeaSkyUploadActivity.onCreate$lambda$14$lambda$13$lambda$9(this.f$0);
                        }
                    });
                    runnable = new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda12
                        @Override // java.lang.Runnable
                        public final void run() {
                            Utils.finishWaiting();
                        }
                    };
                } catch (Exception e) {
                    this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda14
                        @Override // java.lang.Runnable
                        public final void run() {
                            IdeaSkyUploadActivity.onCreate$lambda$14$lambda$13$lambda$11(this.f$0, e);
                        }
                    });
                    runnable = new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda12
                        @Override // java.lang.Runnable
                        public final void run() {
                            Utils.finishWaiting();
                        }
                    };
                }
            } catch (MessagingException unused) {
                this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda13
                    @Override // java.lang.Runnable
                    public final void run() {
                        IdeaSkyUploadActivity.onCreate$lambda$14$lambda$13$lambda$10(this.f$0);
                    }
                });
                runnable = new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda12
                    @Override // java.lang.Runnable
                    public final void run() {
                        Utils.finishWaiting();
                    }
                };
            }
            this$0.runOnUiThread(runnable);
        } catch (Throwable th) {
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    Utils.finishWaiting();
                }
            });
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$14$lambda$13$lambda$9(IdeaSkyUploadActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.startActivity(new Intent(this$0, (Class<?>) IdeaSkyUploadFinishActivity.class));
        this$0.finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$14$lambda$13$lambda$10(IdeaSkyUploadActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.upload_fail).setMessage(R.string.maybe_large_proj).setCancelable(false).setPositiveButton(R.string.got_it, (DialogInterface.OnClickListener) null);
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$14$lambda$13$lambda$11(IdeaSkyUploadActivity this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        Utils.showError(this$0, e);
    }

    @Override // androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle outState) {
        Intrinsics.checkNotNullParameter(outState, "outState");
        super.onSaveInstanceState(outState);
        final IdeaSkyUploadActivity ideaSkyUploadActivity = this;
        final Function0 function0 = null;
        UiState uiState = onSaveInstanceState$lambda$16(new ViewModelLazy(Reflection.getOrCreateKotlinClass(UploaderViewModel.class), new Function0<ViewModelStore>() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$2
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ViewModelStore invoke() {
                ViewModelStore viewModelStore = ideaSkyUploadActivity.getViewModelStore();
                Intrinsics.checkNotNullExpressionValue(viewModelStore, "viewModelStore");
                return viewModelStore;
            }
        }, new Function0<ViewModelProvider.Factory>() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$1
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ViewModelProvider.Factory invoke() {
                ViewModelProvider.Factory defaultViewModelProviderFactory = ideaSkyUploadActivity.getDefaultViewModelProviderFactory();
                Intrinsics.checkNotNullExpressionValue(defaultViewModelProviderFactory, "defaultViewModelProviderFactory");
                return defaultViewModelProviderFactory;
            }
        }, new Function0<CreationExtras>() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final CreationExtras invoke() {
                CreationExtras creationExtras;
                Function0 function1 = function0;
                if (function1 != null && (creationExtras = (CreationExtras) function1.invoke()) != null) {
                    return creationExtras;
                }
                CreationExtras defaultViewModelCreationExtras = ideaSkyUploadActivity.getDefaultViewModelCreationExtras();
                Intrinsics.checkNotNullExpressionValue(defaultViewModelCreationExtras, "this.defaultViewModelCreationExtras");
                return defaultViewModelCreationExtras;
            }
        })).getUiState();
        uiState.setScreenshotsBitmapMap(this.screenshotsBitmapMap);
        uiState.setPidNumber(this.pidNumber);
        uiState.setSelectedProjFolder(this.selectedProjFolder);
    }

    private static final UploaderViewModel onSaveInstanceState$lambda$16(Lazy<UploaderViewModel> lazy) {
        return lazy.getValue();
    }

    private final void stepToInfInterface() {
        getBinding().ivOk.setVisibility(0);
        TextInputEditText textInputEditText = getBinding().titleEditText;
        File file = this.selectedProjFolder;
        Intrinsics.checkNotNull(file);
        textInputEditText.setText(file.getName().toString());
        Utils.setAlphaAnimation(getBinding().projectChooseLayout, true, 500, new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyUploadActivity.stepToInfInterface$lambda$19(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void stepToInfInterface$lambda$19(IdeaSkyUploadActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().projectChooseLayout.setVisibility(8);
        this$0.getBinding().resInfLayout.setVisibility(0);
        Utils.setAlphaAnimation(this$0.getBinding().resInfLayout, false, 500, new Runnable() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyUploadActivity.stepToInfInterface$lambda$19$lambda$18();
            }
        });
    }

    private final View.OnClickListener getScreenshotCardViewOnClickListener() {
        return new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyUploadActivity._get_screenshotCardViewOnClickListener_$lambda$21(this.f$0, view);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void _get_screenshotCardViewOnClickListener_$lambda$21(final IdeaSkyUploadActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNull(view, "null cannot be cast to non-null type com.venter.hopweb.IdeaSkyUploadActivity.ScreenshotCardView");
        final ScreenshotCardView screenshotCardView = (ScreenshotCardView) view;
        if (screenshotCardView.getIsAdded()) {
            Dl dl = new Dl(this$0);
            dl.builder.setTitle(R.string.inquire_remove_screenshot).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda6
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    IdeaSkyUploadActivity._get_screenshotCardViewOnClickListener_$lambda$21$lambda$20(this.f$0, screenshotCardView, dialogInterface, i);
                }
            }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
            dl.show();
            return;
        }
        HashMap<Integer, Bitmap> map = this$0.screenshotsBitmapMap;
        Intrinsics.checkNotNull(map);
        if (map.size() == 4) {
            this$0.toast(R.string.screenshots_num_max);
            return;
        }
        this$0.pendingScreenshotCardView = screenshotCardView;
        Intent intent = new Intent("android.intent.action.PICK");
        intent.setType("image/*");
        this$0.pickImageLauncher.launch(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void _get_screenshotCardViewOnClickListener_$lambda$21$lambda$20(IdeaSkyUploadActivity this$0, ScreenshotCardView screenshotCardView, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(screenshotCardView, "$screenshotCardView");
        HashMap<Integer, Bitmap> map = this$0.screenshotsBitmapMap;
        Intrinsics.checkNotNull(map);
        map.remove(Integer.valueOf(screenshotCardView.getPid()));
        HashMap<Integer, Bitmap> map2 = this$0.screenshotsBitmapMap;
        Intrinsics.checkNotNull(map2);
        if (map2.size() == 0) {
            this$0.getBinding().posterTipTextView.setVisibility(8);
        }
        this$0.getBinding().screenshotsLayout.removeView(screenshotCardView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void pickImageLauncher$lambda$23(IdeaSkyUploadActivity this$0, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intent data = activityResult.getData();
        Uri data2 = data != null ? data.getData() : null;
        if (data2 == null || this$0.pendingScreenshotCardView == null) {
            return;
        }
        Bitmap bitmap = BitmapFactory.decodeStream(this$0.getContentResolver().openInputStream(data2));
        ScreenshotCardView screenshotCardView = this$0.pendingScreenshotCardView;
        Intrinsics.checkNotNull(screenshotCardView);
        Intrinsics.checkNotNullExpressionValue(bitmap, "bitmap");
        screenshotCardView.setImage(bitmap);
        HashMap<Integer, Bitmap> map = this$0.screenshotsBitmapMap;
        Intrinsics.checkNotNull(map);
        ScreenshotCardView screenshotCardView2 = this$0.pendingScreenshotCardView;
        Intrinsics.checkNotNull(screenshotCardView2);
        map.put(Integer.valueOf(screenshotCardView2.getPid()), bitmap);
        HashMap<Integer, Bitmap> map2 = this$0.screenshotsBitmapMap;
        Intrinsics.checkNotNull(map2);
        if (map2.size() > 0) {
            this$0.getBinding().posterTipTextView.setVisibility(0);
        }
        IdeaSkyUploadActivity ideaSkyUploadActivity = this$0;
        int i = this$0.pidNumber;
        this$0.pidNumber = i + 1;
        ScreenshotCardView screenshotCardView3 = new ScreenshotCardView(ideaSkyUploadActivity, i);
        screenshotCardView3.setOnClickListener(this$0.getScreenshotCardViewOnClickListener());
        ScreenshotCardView screenshotCardView4 = screenshotCardView3;
        this$0.getBinding().screenshotsLayout.addView(screenshotCardView4);
        Utils.setMargins(screenshotCardView4, Utils.dp2px(ideaSkyUploadActivity, 10.0f));
    }

    /* JADX INFO: compiled from: IdeaSkyUploadActivity.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u000e\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\r\"\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006\u0017"}, d2 = {"Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;", "Lcom/google/android/material/card/MaterialCardView;", d.R, "Landroid/content/Context;", "pid_", "", "(Landroid/content/Context;I)V", "imageView", "Landroid/widget/ImageView;", "getImageView", "()Landroid/widget/ImageView;", "isAdded", "", "()Z", "setAdded", "(Z)V", "pid", "getPid", "()I", "setImage", "", "img", "Landroid/graphics/Bitmap;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class ScreenshotCardView extends MaterialCardView {
        private final ImageView imageView;
        private boolean isAdded;
        private final int pid;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ScreenshotCardView(Context context, int i) {
            super(context);
            Intrinsics.checkNotNullParameter(context, "context");
            this.pid = i;
            setStrokeColor(ContextCompat.getColor(context, R.color.sub_theme_color));
            setStrokeWidth(Utils.dp2px(context, 1.0f));
            setRadius(Utils.dp2px(context, 20.0f));
            setCardElevation(0.0f);
            setCardBackgroundColor(ContextCompat.getColor(context, R.color.ash));
            setLayoutParams(new LinearLayout.LayoutParams(-2, -1));
            ImageView imageView = new ImageView(context);
            this.imageView = imageView;
            imageView.setLayoutParams(new FrameLayout.LayoutParams(Utils.dp2px(context, 150.0f), -1));
            int iDp2px = Utils.dp2px(context, 20.0f);
            imageView.setPadding(iDp2px, iDp2px, iDp2px, iDp2px);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            addView(imageView);
            Drawable drawable = AppCompatResources.getDrawable(context, R.drawable.add);
            Intrinsics.checkNotNull(drawable);
            drawable.mutate();
            drawable.setTint(ContextCompat.getColor(context, R.color.sub_theme_color));
            imageView.setImageDrawable(drawable);
        }

        /* JADX INFO: renamed from: isAdded, reason: from getter */
        public final boolean getIsAdded() {
            return this.isAdded;
        }

        public final void setAdded(boolean z) {
            this.isAdded = z;
        }

        public final int getPid() {
            return this.pid;
        }

        public final ImageView getImageView() {
            return this.imageView;
        }

        public final void setImage(Bitmap img) {
            Intrinsics.checkNotNullParameter(img, "img");
            this.imageView.setLayoutParams(new FrameLayout.LayoutParams(-2, -1));
            ImageView imageView = this.imageView;
            int iDp2px = Utils.dp2px(getContext(), 0.0f);
            imageView.setPadding(iDp2px, iDp2px, iDp2px, iDp2px);
            Glide.with(getContext()).load(img).transition(DrawableTransitionOptions.withCrossFade()).into(this.imageView);
            this.isAdded = true;
        }
    }
}
