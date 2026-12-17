package com.venter.hopweb;

import android.content.DialogInterface;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import androidx.appcompat.app.AlertDialog;
import androidx.core.internal.view.SupportMenu;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.u.ProjectHelper;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ProjectListActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016¨\u0006\u0006"}, d2 = {"com/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2", "Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;", "onClick", "", "file", "Ljava/io/File;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ProjectListActivity$reloadProjects$1$2$2 implements ProjectAdapter.OnItemClickListener {
    final /* synthetic */ String $keyword;
    final /* synthetic */ ProjectListActivity this$0;

    ProjectListActivity$reloadProjects$1$2$2(ProjectListActivity projectListActivity, String str) {
        this.this$0 = projectListActivity;
        this.$keyword = str;
    }

    @Override // com.venter.hopweb.ProjectAdapter.OnItemClickListener
    public void onClick(final File file) {
        Intrinsics.checkNotNullParameter(file, "file");
        String string = this.this$0.getString(R.string.rename_project);
        Intrinsics.checkNotNullExpressionValue(string, "getString(R.string.rename_project)");
        String string2 = this.this$0.getString(R.string.pack_proj);
        Intrinsics.checkNotNullExpressionValue(string2, "this@ProjectListActivity…tring(R.string.pack_proj)");
        String string3 = this.this$0.getString(R.string.del_proj);
        Intrinsics.checkNotNullExpressionValue(string3, "this@ProjectListActivity…String(R.string.del_proj)");
        String[] strArr = {string, string2, string3};
        Dl dl = new Dl(this.this$0);
        dl.builder.setTitle(file.getName());
        final ProjectListActivity projectListActivity = this.this$0;
        final String str = this.$keyword;
        dl.builder.setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ProjectListActivity$reloadProjects$1$2$2.onClick$lambda$4(projectListActivity, file, str, dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onClick$lambda$4$lambda$2(final EditText editText, final ProjectListActivity this$0, AlertDialog alertDialog, final File file, final String keyword, View view) {
        Intrinsics.checkNotNullParameter(editText, "$editText");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(file, "$file");
        Intrinsics.checkNotNullParameter(keyword, "$keyword");
        if (Intrinsics.areEqual(StringsKt.trim((CharSequence) editText.getText().toString()).toString(), "") || StringsKt.contains$default((CharSequence) editText.getText().toString(), (CharSequence) "/", false, 2, (Object) null) || new File(Vers.getProjectsFolder(), editText.getText().toString()).exists()) {
            Utils.toast(this$0, R.string.same_file_or_invalid_filename);
        } else {
            alertDialog.dismiss();
            Utils.showWaitAndRunInThread(false, this$0, new Runnable() { // from class: com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    ProjectListActivity$reloadProjects$1$2$2.onClick$lambda$4$lambda$2$lambda$1(this$0, file, editText, keyword);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onClick$lambda$4$lambda$2$lambda$1(final ProjectListActivity this$0, File file, EditText editText, final String keyword) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(file, "$file");
        Intrinsics.checkNotNullParameter(editText, "$editText");
        Intrinsics.checkNotNullParameter(keyword, "$keyword");
        String name = file.getName();
        Intrinsics.checkNotNullExpressionValue(name, "file.name");
        ProjectHelper.INSTANCE.renameProject(this$0, name, StringsKt.trim((CharSequence) editText.getText().toString()).toString());
        this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                ProjectListActivity$reloadProjects$1$2$2.onClick$lambda$4$lambda$2$lambda$1$lambda$0(this$0, keyword);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onClick$lambda$4$lambda$2$lambda$1$lambda$0(ProjectListActivity this$0, String keyword) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(keyword, "$keyword");
        Utils.finishWaiting();
        this$0.reloadProjects(keyword);
        Utils.toast(this$0, R.string.done);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onClick$lambda$4(final ProjectListActivity this$0, final File file, final String keyword, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(file, "$file");
        Intrinsics.checkNotNullParameter(keyword, "$keyword");
        if (i == 0) {
            ProjectListActivity projectListActivity = this$0;
            final EditText editText = new EditText(projectListActivity);
            editText.setText(file.getName());
            Dl dl = new Dl(projectListActivity);
            dl.builder.setTitle(R.string.rename_project).setView(editText).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
            final AlertDialog alertDialogShow = dl.show();
            alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ProjectListActivity$reloadProjects$1$2$2.onClick$lambda$4$lambda$2(editText, this$0, alertDialogShow, file, keyword, view);
                }
            });
            return;
        }
        if (i == 1) {
            Utils.exportProjToZip(this$0, file.getName(), file, new OnSelectedListener() { // from class: com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$onClick$1$2
                @Override // com.venter.filepicker.OnSelectedListener
                public void run(AlertDialog dialog, File file2) {
                    Intrinsics.checkNotNullParameter(dialog, "dialog");
                    Intrinsics.checkNotNullParameter(file2, "file");
                }
            });
            return;
        }
        if (i != 2) {
            return;
        }
        Dl dl2 = new Dl(this$0);
        dl2.builder.setTitle(R.string.del_proj_title).setPositiveButton(R.string.delete, (DialogInterface.OnClickListener) null);
        final AlertDialog alertDialogShow2 = dl2.show();
        Button button = alertDialogShow2.getButton(-1);
        button.setTextColor(SupportMenu.CATEGORY_MASK);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ProjectListActivity$reloadProjects$1$2$2.onClick$lambda$4$lambda$3(alertDialogShow2, this$0, file, keyword, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onClick$lambda$4$lambda$3(AlertDialog alertDialog, ProjectListActivity this$0, File file, String keyword, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(file, "$file");
        Intrinsics.checkNotNullParameter(keyword, "$keyword");
        alertDialog.dismiss();
        Utils.showWaitAndRunInThread(false, this$0, new ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1(file, this$0, keyword));
    }
}
