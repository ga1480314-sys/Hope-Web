package com.venter.hopweb;

import com.venter.hopweb.u.Utils;
import java.io.File;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProjectListActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\b\u0010\u0007\u001a\u00020\bH\u0016R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0002\u0010\u0004\"\u0004\b\u0005\u0010\u0006¨\u0006\t"}, d2 = {"com/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1", "Ljava/lang/Runnable;", "isDelAccomplish", "", "()Z", "setDelAccomplish", "(Z)V", "run", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1 implements Runnable {
    final /* synthetic */ File $file;
    final /* synthetic */ String $keyword;
    private boolean isDelAccomplish;
    final /* synthetic */ ProjectListActivity this$0;

    ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1(File file, ProjectListActivity projectListActivity, String str) {
        this.$file = file;
        this.this$0 = projectListActivity;
        this.$keyword = str;
    }

    /* JADX INFO: renamed from: isDelAccomplish, reason: from getter */
    public final boolean getIsDelAccomplish() {
        return this.isDelAccomplish;
    }

    public final void setDelAccomplish(boolean z) {
        this.isDelAccomplish = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.isDelAccomplish = Utils.delete(this.$file.getPath());
        final ProjectListActivity projectListActivity = this.this$0;
        final String str = this.$keyword;
        projectListActivity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1.run$lambda$0(this.f$0, projectListActivity, str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$0(ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1 this$0, ProjectListActivity this$1, String keyword) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(this$1, "this$1");
        Intrinsics.checkNotNullParameter(keyword, "$keyword");
        Utils.finishWaiting();
        if (this$0.isDelAccomplish) {
            this$1.reloadProjects(keyword);
            Utils.toast(this$1, R.string.finished);
        } else {
            Utils.showError(this$1, new IOException("Can't delete this website."));
        }
    }
}
