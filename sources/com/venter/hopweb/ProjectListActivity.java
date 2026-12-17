package com.venter.hopweb;

import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import androidx.recyclerview.widget.LinearLayoutManager;
import com.venter.hopweb.databinding.ProjectListBinding;
import com.venter.hopweb.u.ProjectHelper;
import com.venter.hopweb.u.TipsManager;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.base.TextLayout;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ProjectListActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0014J\u0010\u0010\r\u001a\u00020\n2\b\b\u0002\u0010\u000e\u001a\u00020\u000fR\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\u0010"}, d2 = {"Lcom/venter/hopweb/ProjectListActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/ProjectListBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/ProjectListBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/ProjectListBinding;)V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "reloadProjects", "keyword", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ProjectListActivity extends BaseActivity {
    public ProjectListBinding binding;

    public final ProjectListBinding getBinding() {
        ProjectListBinding projectListBinding = this.binding;
        if (projectListBinding != null) {
            return projectListBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(ProjectListBinding projectListBinding) {
        Intrinsics.checkNotNullParameter(projectListBinding, "<set-?>");
        this.binding = projectListBinding;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        ProjectListBinding projectListBindingInflate = ProjectListBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(projectListBindingInflate, "inflate(layoutInflater)");
        setBinding(projectListBindingInflate);
        setContentView(getBinding().getRoot());
        getBinding().getRoot().setPadding(0, this.statusBarHeight, 0, 0);
        if (TipsManager.has("project_list_description", this)) {
            getBinding().tipCardView.setVisibility(8);
        }
        getBinding().tipCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ProjectListActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ProjectListActivity.onCreate$lambda$0(this.f$0, view);
            }
        });
        getBinding().searchCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ProjectListActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ProjectListActivity.onCreate$lambda$3(this.f$0, view);
            }
        });
        reloadProjects(getBinding().searchTextView.getText().toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(ProjectListActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        TipsManager.create("project_list_description", this$0);
        this$0.getBinding().tipCardView.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$3(final ProjectListActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        ProjectListActivity projectListActivity = this$0;
        final TextLayout textLayout = new TextLayout(projectListActivity);
        textLayout.build(-1, null, R.string.input_project_name_keyword, null);
        textLayout.Acet.setText(this$0.getBinding().searchTextView.getText().toString());
        Dl dl = new Dl(projectListActivity);
        dl.builder.setTitle(R.string.search).setView(textLayout).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.ProjectListActivity$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ProjectListActivity.onCreate$lambda$3$lambda$1(textLayout, this$0, dialogInterface, i);
            }
        }).setNeutralButton(R.string.clear, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.ProjectListActivity$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ProjectListActivity.onCreate$lambda$3$lambda$2(this.f$0, dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:8:0x0048  */
    public static final void onCreate$lambda$3$lambda$1(TextLayout textLayout, ProjectListActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(textLayout, "$textLayout");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (textLayout.getText("$") != null) {
            String text = textLayout.getText("$");
            Intrinsics.checkNotNullExpressionValue(text, "textLayout.getText(\"$\")");
            if (Intrinsics.areEqual(StringsKt.trim((CharSequence) text).toString(), "")) {
                this$0.getBinding().searchTextView.setText("");
                this$0.getBinding().searchTextView.setVisibility(8);
            } else {
                this$0.getBinding().searchTextView.setText(textLayout.getText("$"));
                this$0.getBinding().searchTextView.setVisibility(0);
            }
        } else {
            this$0.getBinding().searchTextView.setText("");
            this$0.getBinding().searchTextView.setVisibility(8);
        }
        this$0.reloadProjects(this$0.getBinding().searchTextView.getText().toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$3$lambda$2(ProjectListActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().searchTextView.setText("");
        this$0.getBinding().searchTextView.setVisibility(8);
        reloadProjects$default(this$0, null, 1, null);
    }

    public static /* synthetic */ void reloadProjects$default(ProjectListActivity projectListActivity, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = "";
        }
        projectListActivity.reloadProjects(str);
    }

    public final void reloadProjects(final String keyword) {
        Intrinsics.checkNotNullParameter(keyword, "keyword");
        getBinding().projectRecycleView.setVisibility(4);
        getBinding().noResultTextView.setVisibility(4);
        getBinding().progressBarLayout.setVisibility(0);
        new Thread(new Runnable() { // from class: com.venter.hopweb.ProjectListActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                ProjectListActivity.reloadProjects$lambda$7(keyword, this);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v13, types: [T, java.util.List] */
    public static final void reloadProjects$lambda$7(final String keyword, final ProjectListActivity this$0) {
        Intrinsics.checkNotNullParameter(keyword, "$keyword");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        File[] fileArrListFiles = Vers.getProjectsFolder().listFiles();
        Intrinsics.checkNotNull(fileArrListFiles);
        final List<File> listSorted = ArraysKt.sorted(fileArrListFiles);
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        if (!Intrinsics.areEqual(StringsKt.trim((CharSequence) keyword).toString(), "")) {
            objectRef.element = new ArrayList();
            for (File file : listSorted) {
                String name = file.getName();
                Intrinsics.checkNotNullExpressionValue(name, "it.name");
                String lowerCase = name.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                String lowerCase2 = keyword.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) lowerCase2, false, 2, (Object) null)) {
                    ((List) objectRef.element).add(file);
                }
            }
        }
        final ProjectAdapter.DataBean[] customDataBeanArray = ProjectHelper.INSTANCE.getCustomDataBeanArray(this$0, (List) objectRef.element);
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.ProjectListActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                ProjectListActivity.reloadProjects$lambda$7$lambda$6(this.f$0, customDataBeanArray, listSorted, objectRef, keyword);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reloadProjects$lambda$7$lambda$6(final ProjectListActivity this$0, ProjectAdapter.DataBean[] projectDataBeanArray, List allFileList, Ref.ObjectRef fileList, String keyword) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(projectDataBeanArray, "$projectDataBeanArray");
        Intrinsics.checkNotNullParameter(allFileList, "$allFileList");
        Intrinsics.checkNotNullParameter(fileList, "$fileList");
        Intrinsics.checkNotNullParameter(keyword, "$keyword");
        this$0.getBinding().projectRecycleView.setHasFixedSize(false);
        this$0.getBinding().projectRecycleView.setLayoutManager(new LinearLayoutManager(this$0));
        this$0.getBinding().projectRecycleView.setAdapter(new ProjectAdapter(projectDataBeanArray, new ProjectAdapter.OnItemClickListener() { // from class: com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$1
            @Override // com.venter.hopweb.ProjectAdapter.OnItemClickListener
            public void onClick(File file) {
                Intrinsics.checkNotNullParameter(file, "file");
                Intent intent = new Intent(this.this$0, (Class<?>) EditorActivity.class);
                intent.putExtra("projectPath", file.getPath());
                this.this$0.startActivity(intent);
                this.this$0.finish();
            }
        }, new ProjectListActivity$reloadProjects$1$2$2(this$0, keyword), R.layout.project_panel_flex));
        this$0.getBinding().progressBarLayout.setVisibility(4);
        if (allFileList.isEmpty() || (fileList.element != 0 && ((List) fileList.element).isEmpty())) {
            this$0.getBinding().noResultTextView.setVisibility(0);
        } else {
            Utils.setAlphaAnimation(this$0.getBinding().projectRecycleView, false, 1000, new Runnable() { // from class: com.venter.hopweb.ProjectListActivity$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ProjectListActivity.reloadProjects$lambda$7$lambda$6$lambda$5(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reloadProjects$lambda$7$lambda$6$lambda$5(ProjectListActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().projectRecycleView.setVisibility(0);
    }
}
