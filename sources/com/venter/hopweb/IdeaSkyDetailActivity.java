package com.venter.hopweb;

import android.content.DialogInterface;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.FragmentActivity;
import cn.leancloud.LCObject;
import cn.leancloud.LCQuery;
import com.bumptech.glide.Glide;
import com.bumptech.glide.load.resource.drawable.DrawableTransitionOptions;
import com.google.android.material.card.MaterialCardView;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonParser;
import com.google.gson.JsonPrimitive;
import com.venter.hopweb.databinding.IdeaSkyDetailBinding;
import com.venter.hopweb.ideasky.ServerHelper;
import com.venter.hopweb.ideasky.ShortInfModel;
import com.venter.hopweb.u.ProjectHelper;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import java.io.File;
import java.io.FileReader;
import java.lang.reflect.Field;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: IdeaSkyDetailActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0012\u0010\u0011\u001a\u00020\f2\b\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0014R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/venter/hopweb/IdeaSkyDetailActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;)V", "isGlobal", "", "downloadProject", "", "rid", "", "saveFolder", "Ljava/io/File;", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class IdeaSkyDetailActivity extends BaseActivity {
    public IdeaSkyDetailBinding binding;
    private boolean isGlobal;

    public final IdeaSkyDetailBinding getBinding() {
        IdeaSkyDetailBinding ideaSkyDetailBinding = this.binding;
        if (ideaSkyDetailBinding != null) {
            return ideaSkyDetailBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(IdeaSkyDetailBinding ideaSkyDetailBinding) {
        Intrinsics.checkNotNullParameter(ideaSkyDetailBinding, "<set-?>");
        this.binding = ideaSkyDetailBinding;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        final int intExtra;
        super.onCreate(savedInstanceState);
        IdeaSkyDetailBinding ideaSkyDetailBindingInflate = IdeaSkyDetailBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(ideaSkyDetailBindingInflate, "inflate(layoutInflater)");
        setBinding(ideaSkyDetailBindingInflate);
        setContentView(getBinding().getRoot());
        if (Intrinsics.areEqual(getIntent().getScheme(), "hopweb")) {
            try {
                Uri data = getIntent().getData();
                Intrinsics.checkNotNull(data);
                String host = data.getHost();
                Intrinsics.checkNotNull(host);
                intExtra = Integer.parseInt((String) StringsKt.split$default((CharSequence) host, new String[]{"inideasky"}, false, 0, 6, (Object) null).get(0));
            } catch (Exception unused) {
                intExtra = 0;
            }
        } else {
            intExtra = getIntent().getIntExtra("rid", 0);
        }
        boolean zStartsWith$default = StringsKt.startsWith$default(String.valueOf(intExtra), "1000", false, 2, (Object) null);
        this.isGlobal = zStartsWith$default;
        if (zStartsWith$default) {
            getBinding().ideaskyLogoImageView.setImageResource(R.drawable.ideasky_brand_global);
        }
        getBinding().ridTextView.setText("IDEA-" + intExtra);
        getBinding().ridTextView2.setText("IDEA-" + intExtra);
        View.OnClickListener onClickListener = new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyDetailActivity.onCreate$lambda$0(this.f$0, intExtra, view);
            }
        };
        getBinding().ridLayout.setOnClickListener(onClickListener);
        getBinding().ridLayout2.setOnClickListener(onClickListener);
        getBinding().getRoot().setPadding(0, this.statusBarHeight, 0, 0);
        if (Vers.isGlobal && !this.isGlobal) {
            getBinding().detailLayout.setVisibility(8);
            getBinding().loadLayout.setVisibility(0);
            getBinding().progressBar.setVisibility(8);
            getBinding().errorLayout.setVisibility(0);
            return;
        }
        ServerHelper.INSTANCE.applyDownloadMap(new Runnable() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyDetailActivity.onCreate$lambda$1(intExtra, this);
            }
        });
        new Thread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyDetailActivity.onCreate$lambda$11(intExtra, this);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(IdeaSkyDetailActivity this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        IdeaSkyDetailActivity ideaSkyDetailActivity = this$0;
        Utils.copyText(ideaSkyDetailActivity, "IDEA-" + i);
        Utils.toast(ideaSkyDetailActivity, R.string.copied_rid);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$1(int i, IdeaSkyDetailActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (Vers.ideaSkyDownloadMap.containsKey(Integer.valueOf(i))) {
            this$0.getBinding().downloadNumTextView.setText(String.valueOf(Vers.ideaSkyDownloadMap.get(Integer.valueOf(i))));
            this$0.getBinding().downloadNumTextView.setVisibility(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$11(final int i, final IdeaSkyDetailActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            final ShortInfModel itemShortInf = ServerHelper.INSTANCE.getItemShortInf(i);
            final List<String> screenshotUrlsList = ServerHelper.INSTANCE.getScreenshotUrlsList(i, itemShortInf.getScreenshotsNumber(), this$0.isGlobal);
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyDetailActivity.onCreate$lambda$11$lambda$9(this.f$0, itemShortInf, screenshotUrlsList, i);
                }
            });
        } catch (Exception unused) {
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda14
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyDetailActivity.onCreate$lambda$11$lambda$10(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$11$lambda$9(final IdeaSkyDetailActivity this$0, final ShortInfModel shortInfModel, List screenshotUrlsList, final int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(shortInfModel, "$shortInfModel");
        Intrinsics.checkNotNullParameter(screenshotUrlsList, "$screenshotUrlsList");
        try {
            this$0.getBinding().titleTextView.setText(shortInfModel.getTitle());
            this$0.getBinding().timeTextView.setText(shortInfModel.getTime());
            this$0.getBinding().shareAuthorTextView.setText(this$0.getString(R.string.share_by, new Object[]{shortInfModel.getAuthor()}));
            this$0.getBinding().descriptionTextView.setText(shortInfModel.getDescription() + (Intrinsics.areEqual(StringsKt.trim((CharSequence) shortInfModel.getLongDescription()).toString(), "") ? "" : "\n..."));
            this$0.getBinding().descriptionLayout.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    IdeaSkyDetailActivity.onCreate$lambda$11$lambda$9$lambda$2(this.f$0, shortInfModel, view);
                }
            });
            Iterator it = screenshotUrlsList.iterator();
            while (it.hasNext()) {
                String str = (String) it.next();
                MaterialCardView materialCardView = new MaterialCardView(this$0);
                materialCardView.setStrokeColor(ContextCompat.getColor(materialCardView.getContext(), R.color.ripple_ash));
                materialCardView.setStrokeWidth(Utils.dp2px(materialCardView.getContext(), 1.0f));
                materialCardView.setRadius(Utils.dp2px(materialCardView.getContext(), 20.0f));
                materialCardView.setCardElevation(0.0f);
                materialCardView.setLayoutParams(new LinearLayout.LayoutParams(-2, -1));
                ImageView imageView = new ImageView(this$0);
                imageView.setLayoutParams(new FrameLayout.LayoutParams(-2, -1));
                materialCardView.addView(imageView);
                Glide.with((FragmentActivity) this$0).load(str).transition(DrawableTransitionOptions.withCrossFade()).into(imageView);
                this$0.getBinding().screenshotsLayout.addView(materialCardView);
                Utils.setMargins(materialCardView, Utils.dp2px(this$0, 10.0f));
            }
            if (shortInfModel.getWebsiteUrl() != null) {
                this$0.getBinding().websiteCardView.setVisibility(0);
                this$0.getBinding().websiteCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda9
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        IdeaSkyDetailActivity.onCreate$lambda$11$lambda$9$lambda$4(shortInfModel, this$0, view);
                    }
                });
            }
            this$0.getBinding().downloadCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    IdeaSkyDetailActivity.onCreate$lambda$11$lambda$9$lambda$6(shortInfModel, this$0, i, view);
                }
            });
            this$0.getBinding().forwardImageView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda11
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    IdeaSkyDetailActivity.onCreate$lambda$11$lambda$9$lambda$8(this.f$0, shortInfModel, i, view);
                }
            });
            this$0.getBinding().loadLayout.setVisibility(8);
            this$0.getBinding().detailLayout.setVisibility(0);
        } catch (Exception unused) {
            this$0.getBinding().detailLayout.setVisibility(8);
            this$0.getBinding().loadLayout.setVisibility(0);
            this$0.getBinding().progressBar.setVisibility(8);
            this$0.getBinding().errorLayout.setVisibility(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$11$lambda$9$lambda$2(IdeaSkyDetailActivity this$0, ShortInfModel shortInfModel, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(shortInfModel, "$shortInfModel");
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.detail).setMessage(shortInfModel.getDescription() + "\n\n" + shortInfModel.getLongDescription()).setPositiveButton(R.string.close, (DialogInterface.OnClickListener) null);
        AlertDialog alertDialogShow = dl.show();
        try {
            Field declaredField = AlertDialog.class.getDeclaredField("mAlert");
            Intrinsics.checkNotNullExpressionValue(declaredField, "AlertDialog::class.java.getDeclaredField(\"mAlert\")");
            declaredField.setAccessible(true);
            Object obj = declaredField.get(alertDialogShow);
            Field declaredField2 = obj.getClass().getDeclaredField("mMessageView");
            Intrinsics.checkNotNullExpressionValue(declaredField2, "mAlertController.javaCla…aredField(\"mMessageView\")");
            declaredField2.setAccessible(true);
            Object obj2 = declaredField2.get(obj);
            Intrinsics.checkNotNull(obj2, "null cannot be cast to non-null type android.widget.TextView");
            Utils.makeSelectable((TextView) obj2);
        } catch (IllegalAccessException | NoSuchFieldException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$11$lambda$9$lambda$4(ShortInfModel shortInfModel, IdeaSkyDetailActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(shortInfModel, "$shortInfModel");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.openUrl(shortInfModel.getWebsiteUrl(), this$0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r9v3, types: [T, java.io.File] */
    public static final void onCreate$lambda$11$lambda$9$lambda$6(ShortInfModel shortInfModel, final IdeaSkyDetailActivity this$0, final int i, View view) {
        Intrinsics.checkNotNullParameter(shortInfModel, "$shortInfModel");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        objectRef.element = new File(Vers.getProjectsFolder(), shortInfModel.getTitle());
        if (((File) objectRef.element).exists()) {
            IdeaSkyDetailActivity ideaSkyDetailActivity = this$0;
            final EditText editText = new EditText(ideaSkyDetailActivity);
            editText.setText(shortInfModel.getTitle());
            Dl dl = new Dl(ideaSkyDetailActivity);
            dl.builder.setTitle(R.string.rename_project_name).setMessage(R.string.rename_because_exist).setView(editText).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
            final AlertDialog alertDialogShow = dl.show();
            alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda12
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    IdeaSkyDetailActivity.onCreate$lambda$11$lambda$9$lambda$6$lambda$5(objectRef, editText, this$0, alertDialogShow, i, view2);
                }
            });
            return;
        }
        this$0.downloadProject(i, (File) objectRef.element);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v4, types: [T, java.io.File] */
    public static final void onCreate$lambda$11$lambda$9$lambda$6$lambda$5(Ref.ObjectRef saveFolder, EditText editText, IdeaSkyDetailActivity this$0, AlertDialog alertDialog, int i, View view) {
        Intrinsics.checkNotNullParameter(saveFolder, "$saveFolder");
        Intrinsics.checkNotNullParameter(editText, "$editText");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        saveFolder.element = new File(Vers.getProjectsFolder(), editText.getText().toString());
        if (((File) saveFolder.element).exists()) {
            Utils.toast(this$0, R.string.has_same_file);
        } else {
            alertDialog.dismiss();
            this$0.downloadProject(i, (File) saveFolder.element);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$11$lambda$9$lambda$8(final IdeaSkyDetailActivity this$0, final ShortInfModel shortInfModel, final int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(shortInfModel, "$shortInfModel");
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.ideasky_res_forward).setMessage(R.string.forward_ideasky_res_ad).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                IdeaSkyDetailActivity.onCreate$lambda$11$lambda$9$lambda$8$lambda$7(this.f$0, shortInfModel, i, dialogInterface, i2);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$11$lambda$9$lambda$8$lambda$7(IdeaSkyDetailActivity this$0, ShortInfModel shortInfModel, int i, DialogInterface dialogInterface, int i2) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(shortInfModel, "$shortInfModel");
        String string = this$0.getString(R.string.forward_ad_text, new Object[]{shortInfModel.getTitle(), ServerHelper.INSTANCE.getForwardLink(i)});
        Intrinsics.checkNotNullExpressionValue(string, "getString(R.string.forwa…lper.getForwardLink(rid))");
        IdeaSkyDetailActivity ideaSkyDetailActivity = this$0;
        Utils.copyText(ideaSkyDetailActivity, string);
        Utils.shareText(ideaSkyDetailActivity, string);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$11$lambda$10(IdeaSkyDetailActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().detailLayout.setVisibility(8);
        this$0.getBinding().loadLayout.setVisibility(0);
        this$0.getBinding().progressBar.setVisibility(8);
        this$0.getBinding().errorLayout.setVisibility(0);
    }

    private final void downloadProject(final int rid, final File saveFolder) {
        this.taskNum++;
        Utils.showWaitAndRunInThread(true, this, new Runnable() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyDetailActivity.downloadProject$lambda$15(this.f$0, rid, saveFolder);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:24:0x00bd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public static final void downloadProject$lambda$15(final IdeaSkyDetailActivity this$0, final int i, File saveFolder) {
        boolean z;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(saveFolder, "$saveFolder");
        try {
            File file = new File(this$0.getFilesDir(), "source.zip");
            file.delete();
            Utils.downloadNet(ServerHelper.INSTANCE.getSourceUrl(i, this$0.isGlobal), file.getPath());
            saveFolder.mkdirs();
            Utils.upZipFileDir(file, saveFolder);
            file.delete();
            String name = saveFolder.getName();
            Intrinsics.checkNotNullExpressionValue(name, "saveFolder.name");
            ProjectHelper.INSTANCE.record(this$0, name);
            File file2 = new File(this$0.getFilesDir(), "download_footprint.json");
            if (file2.exists()) {
                try {
                    JsonElement reader = JsonParser.parseReader(new FileReader(file2));
                    Intrinsics.checkNotNull(reader, "null cannot be cast to non-null type com.google.gson.JsonArray");
                    JsonArray jsonArray = (JsonArray) reader;
                    if (jsonArray.contains(new JsonPrimitive(Integer.valueOf(i)))) {
                        z = false;
                    } else {
                        jsonArray.add(Integer.valueOf(i));
                        Utils.write(jsonArray.toString(), file2);
                    }
                } catch (Exception unused) {
                    Utils.write("[" + i + "]", file2);
                }
                if (z) {
                    try {
                        LCQuery lCQuery = new LCQuery("IdeaSky");
                        lCQuery.whereEqualTo("RID", Integer.valueOf(i));
                        lCQuery.findInBackground().subscribe(new Observer<List<? extends LCObject>>() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$downloadProject$1$1
                            @Override // io.reactivex.Observer
                            public void onComplete() {
                            }

                            @Override // io.reactivex.Observer
                            public void onError(Throwable e) {
                                Intrinsics.checkNotNullParameter(e, "e");
                            }

                            @Override // io.reactivex.Observer
                            public void onSubscribe(Disposable d) {
                                Intrinsics.checkNotNullParameter(d, "d");
                            }

                            @Override // io.reactivex.Observer
                            public void onNext(List<? extends LCObject> t) {
                                LCObject lCObject;
                                LCObject lCObject2;
                                Intrinsics.checkNotNullParameter(t, "t");
                                if (!t.isEmpty()) {
                                    LCObject lCObject3 = t.get(0);
                                    Intrinsics.checkNotNull(lCObject3);
                                    lCObject = lCObject3;
                                    if (lCObject == null) {
                                        Intrinsics.throwUninitializedPropertyAccessException("obj");
                                        lCObject2 = null;
                                    } else {
                                        lCObject2 = lCObject;
                                    }
                                    lCObject2.put("Download", Integer.valueOf(lCObject.getInt("Download") + 1));
                                } else {
                                    lCObject = new LCObject("IdeaSky");
                                    lCObject.put("RID", Integer.valueOf(i));
                                    lCObject.put("Download", 1);
                                }
                                lCObject.saveInBackground().subscribe(new Observer<LCObject>() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$downloadProject$1$1$onNext$1
                                    @Override // io.reactivex.Observer
                                    public void onComplete() {
                                    }

                                    @Override // io.reactivex.Observer
                                    public void onError(Throwable e) {
                                        Intrinsics.checkNotNullParameter(e, "e");
                                    }

                                    @Override // io.reactivex.Observer
                                    public void onNext(LCObject t2) {
                                        Intrinsics.checkNotNullParameter(t2, "t");
                                    }

                                    @Override // io.reactivex.Observer
                                    public void onSubscribe(Disposable d) {
                                        Intrinsics.checkNotNullParameter(d, "d");
                                    }
                                });
                            }
                        });
                    } catch (Exception unused2) {
                    }
                }
                this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        IdeaSkyDetailActivity.downloadProject$lambda$15$lambda$13(this.f$0);
                    }
                });
            }
            file2.createNewFile();
            Utils.write("[" + i + "]", file2);
            z = true;
            if (z) {
                LCQuery lCQuery2 = new LCQuery("IdeaSky");
                lCQuery2.whereEqualTo("RID", Integer.valueOf(i));
                lCQuery2.findInBackground().subscribe(new Observer<List<? extends LCObject>>() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$downloadProject$1$1
                    @Override // io.reactivex.Observer
                    public void onComplete() {
                    }

                    @Override // io.reactivex.Observer
                    public void onError(Throwable e) {
                        Intrinsics.checkNotNullParameter(e, "e");
                    }

                    @Override // io.reactivex.Observer
                    public void onSubscribe(Disposable d) {
                        Intrinsics.checkNotNullParameter(d, "d");
                    }

                    @Override // io.reactivex.Observer
                    public void onNext(List<? extends LCObject> t) {
                        LCObject lCObject;
                        LCObject lCObject2;
                        Intrinsics.checkNotNullParameter(t, "t");
                        if (!t.isEmpty()) {
                            LCObject lCObject3 = t.get(0);
                            Intrinsics.checkNotNull(lCObject3);
                            lCObject = lCObject3;
                            if (lCObject == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("obj");
                                lCObject2 = null;
                            } else {
                                lCObject2 = lCObject;
                            }
                            lCObject2.put("Download", Integer.valueOf(lCObject.getInt("Download") + 1));
                        } else {
                            lCObject = new LCObject("IdeaSky");
                            lCObject.put("RID", Integer.valueOf(i));
                            lCObject.put("Download", 1);
                        }
                        lCObject.saveInBackground().subscribe(new Observer<LCObject>() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$downloadProject$1$1$onNext$1
                            @Override // io.reactivex.Observer
                            public void onComplete() {
                            }

                            @Override // io.reactivex.Observer
                            public void onError(Throwable e) {
                                Intrinsics.checkNotNullParameter(e, "e");
                            }

                            @Override // io.reactivex.Observer
                            public void onNext(LCObject t2) {
                                Intrinsics.checkNotNullParameter(t2, "t");
                            }

                            @Override // io.reactivex.Observer
                            public void onSubscribe(Disposable d) {
                                Intrinsics.checkNotNullParameter(d, "d");
                            }
                        });
                    }
                });
            }
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyDetailActivity.downloadProject$lambda$15$lambda$13(this.f$0);
                }
            });
        } catch (Exception e) {
            this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyDetailActivity.downloadProject$lambda$15$lambda$14(this.f$0, e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void downloadProject$lambda$15$lambda$13(final IdeaSkyDetailActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.runAndIfNotFrontRunWhenResume(new Runnable() { // from class: com.venter.hopweb.IdeaSkyDetailActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyDetailActivity.downloadProject$lambda$15$lambda$13$lambda$12(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void downloadProject$lambda$15$lambda$13$lambda$12(IdeaSkyDetailActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.finishWaiting();
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.done).setMessage(R.string.view_in_project_list).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void downloadProject$lambda$15$lambda$14(IdeaSkyDetailActivity this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        Utils.finishWaiting();
        Utils.showError(this$0, e);
    }
}
