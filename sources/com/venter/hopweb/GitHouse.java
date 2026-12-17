package com.venter.hopweb;

import android.content.Context;
import android.content.DialogInterface;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.content.ContextCompat;
import cn.leancloud.LCStatus;
import cn.leancloud.LCUser;
import com.google.android.material.card.MaterialCardView;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.base.TextLayout;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.eclipse.jgit.api.CloneCommand;
import org.eclipse.jgit.api.Git;
import org.eclipse.jgit.lib.BranchConfig;
import org.eclipse.jgit.lib.ConfigConstants;
import org.eclipse.jgit.lib.Ref;
import org.eclipse.jgit.storage.file.FileRepositoryBuilder;
import org.eclipse.jgit.transport.AmazonS3;
import org.eclipse.jgit.transport.RefSpec;
import org.eclipse.jgit.transport.URIish;
import org.eclipse.jgit.transport.UsernamePasswordCredentialsProvider;

/* JADX INFO: compiled from: GitHouse.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001:\u0002)*B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0016\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\b2\u0006\u0010\u000e\u001a\u00020\u000fJ\u001e\u0010\u0010\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u000fJ*\u0010\u0013\u001a\u00020\f2\b\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0012\u001a\u00020\u000f2\b\u0010\u0016\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\r\u001a\u00020\bJ\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\r\u001a\u00020\bJ\u000e\u0010\u0018\u001a\u00020\u000f2\u0006\u0010\r\u001a\u00020\bJ\u000e\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\r\u001a\u00020\bJ\u000e\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\r\u001a\u00020\bJ\u0012\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\u0006\u0010\r\u001a\u00020\bH\u0002J&\u0010\u001f\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\b2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010 \u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u000fJ.\u0010!\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\b2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010 \u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\"\u001a\u00020\u001cJ\b\u0010#\u001a\u0004\u0018\u00010\u0015J\u000e\u0010$\u001a\u00020\f2\u0006\u0010\u0014\u001a\u00020\u0015J\u0006\u0010%\u001a\u00020\fJ\u000e\u0010&\u001a\u00020\f2\u0006\u0010'\u001a\u00020(R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006+"}, d2 = {"Lcom/venter/hopweb/GitHouse;", "", d.R, "Landroid/content/Context;", "(Landroid/content/Context;)V", "getContext", "()Landroid/content/Context;", "creditConfig", "Ljava/io/File;", "getCreditConfig", "()Ljava/io/File;", "addAllAndCommit", "", "localFolder", LCStatus.ATTR_MESSAGE, "", "addRemote", "name", "uri", "clone", "creditModel", "Lcom/venter/hopweb/GitHouse$CreditModel;", ConfigConstants.CONFIG_BRANCH_SECTION, "getBranchFirst", "getRemoteNameFirst", "getRemoteSize", "", "initRepo", "", "openRepo", "Lorg/eclipse/jgit/api/Git;", ConfigConstants.CONFIG_PULL_SECTION, "remote", "push", "isForcing", "readCredentialsProvider", "saveCredentialsProvider", "showAndroidLowVersionDialog", "showLinkToGitHubDialog", "runAfterOK", "Ljava/lang/Runnable;", "CreditModel", "LinkGitHubButton", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class GitHouse {
    private final Context context;
    private final File creditConfig;

    /* JADX INFO: compiled from: GitHouse.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\b\b&\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002R\u0018\u0010\u0003\u001a\u00020\u0004X¦\u000e¢\u0006\f\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u0018\u0010\t\u001a\u00020\u0004X¦\u000e¢\u0006\f\u001a\u0004\b\n\u0010\u0006\"\u0004\b\u000b\u0010\b¨\u0006\f"}, d2 = {"Lcom/venter/hopweb/GitHouse$CreditModel;", "", "()V", AmazonS3.Keys.PASSWORD, "", "getPassword", "()Ljava/lang/String;", "setPassword", "(Ljava/lang/String;)V", LCUser.ATTR_USERNAME, "getUsername", "setUsername", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static abstract class CreditModel {
        public abstract String getPassword();

        public abstract String getUsername();

        public abstract void setPassword(String str);

        public abstract void setUsername(String str);
    }

    public GitHouse(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.creditConfig = new File(context.getFilesDir(), "git_credit.json");
    }

    public final Context getContext() {
        return this.context;
    }

    public final File getCreditConfig() {
        return this.creditConfig;
    }

    public final void saveCredentialsProvider(CreditModel creditModel) {
        Intrinsics.checkNotNullParameter(creditModel, "creditModel");
        this.creditConfig.createNewFile();
        JsonObject jsonObject = new JsonObject();
        jsonObject.addProperty(LCUser.ATTR_USERNAME, creditModel.getUsername());
        jsonObject.addProperty(AmazonS3.Keys.PASSWORD, creditModel.getPassword());
        Utils.write(jsonObject.toString(), this.creditConfig);
    }

    public final CreditModel readCredentialsProvider() {
        try {
            final JsonObject asJsonObject = JsonParser.parseString(Utils.read(this.creditConfig)).getAsJsonObject();
            return new CreditModel(asJsonObject) { // from class: com.venter.hopweb.GitHouse$readCredentialsProvider$creditModel$1
                private String password;
                private String username;

                {
                    this.username = asJsonObject.get(LCUser.ATTR_USERNAME).getAsString();
                    this.password = asJsonObject.get(AmazonS3.Keys.PASSWORD).getAsString();
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public String getUsername() {
                    return this.username;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public void setUsername(String str) {
                    this.username = str;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public String getPassword() {
                    return this.password;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public void setPassword(String str) {
                    this.password = str;
                }
            };
        } catch (Exception unused) {
            return null;
        }
    }

    public final void clone(CreditModel creditModel, String uri, String branch, File localFolder) throws Exception {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(localFolder, "localFolder");
        CloneCommand directory = Git.cloneRepository().setURI(uri).setDirectory(localFolder);
        if (creditModel != null) {
            directory.setCredentialsProvider(new UsernamePasswordCredentialsProvider(creditModel.getUsername(), creditModel.getPassword()));
        }
        if (branch != null) {
            directory.setBranch(branch);
        }
        Git gitCall = directory.call();
        gitCall.getRepository().close();
        gitCall.close();
    }

    public final int getRemoteSize(File localFolder) {
        Intrinsics.checkNotNullParameter(localFolder, "localFolder");
        Git gitOpenRepo = openRepo(localFolder);
        if (gitOpenRepo == null) {
            return 0;
        }
        return gitOpenRepo.remoteList().call().size();
    }

    public final String getRemoteNameFirst(File localFolder) throws Exception {
        Intrinsics.checkNotNullParameter(localFolder, "localFolder");
        Git gitOpenRepo = openRepo(localFolder);
        Intrinsics.checkNotNull(gitOpenRepo);
        String name = gitOpenRepo.remoteList().call().get(0).getName();
        Intrinsics.checkNotNullExpressionValue(name, "git!!.remoteList().call()[0].name");
        return name;
    }

    public final void addRemote(File localFolder, String name, String uri) throws Exception {
        Intrinsics.checkNotNullParameter(localFolder, "localFolder");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(uri, "uri");
        Git gitOpenRepo = openRepo(localFolder);
        Intrinsics.checkNotNull(gitOpenRepo);
        gitOpenRepo.remoteAdd().setName(name).setUri(new URIish(uri)).call();
    }

    public final void addAllAndCommit(File localFolder, String message) throws Exception {
        Intrinsics.checkNotNullParameter(localFolder, "localFolder");
        Intrinsics.checkNotNullParameter(message, "message");
        Git gitOpenRepo = openRepo(localFolder);
        Intrinsics.checkNotNull(gitOpenRepo);
        gitOpenRepo.add().addFilepattern(BranchConfig.LOCAL_REPOSITORY).call();
        gitOpenRepo.add().setUpdate(true).addFilepattern(BranchConfig.LOCAL_REPOSITORY).call();
        gitOpenRepo.commit().setMessage(message).call();
    }

    public final String getBranchFirst(File localFolder) throws Exception {
        Intrinsics.checkNotNullParameter(localFolder, "localFolder");
        Git gitOpenRepo = openRepo(localFolder);
        Intrinsics.checkNotNull(gitOpenRepo);
        List<Ref> listCall = gitOpenRepo.branchList().call();
        if (listCall.size() == 0) {
            return null;
        }
        String name = listCall.get(0).getName();
        Intrinsics.checkNotNullExpressionValue(name, "list[0].name");
        return (String) StringsKt.split$default((CharSequence) name, new String[]{"/"}, false, 0, 6, (Object) null).get(2);
    }

    public final void showAndroidLowVersionDialog() {
        Dl dl = new Dl(this.context);
        dl.builder.setTitle(R.string.android_low_version).setMessage(R.string.git_need_higher_android).setPositiveButton(R.string.got_it, (DialogInterface.OnClickListener) null);
        dl.show();
    }

    public final void push(File localFolder, CreditModel creditModel, String remote, String branch, boolean isForcing) throws Exception {
        boolean z;
        Intrinsics.checkNotNullParameter(localFolder, "localFolder");
        Intrinsics.checkNotNullParameter(creditModel, "creditModel");
        Intrinsics.checkNotNullParameter(remote, "remote");
        Intrinsics.checkNotNullParameter(branch, "branch");
        Git gitOpenRepo = openRepo(localFolder);
        Intrinsics.checkNotNull(gitOpenRepo);
        List<Ref> listCall = gitOpenRepo.branchList().call();
        Intrinsics.checkNotNullExpressionValue(listCall, "git.branchList().call()");
        Iterator<Ref> it = listCall.iterator();
        while (true) {
            if (!it.hasNext()) {
                z = false;
                break;
            }
            String name = it.next().getName();
            Intrinsics.checkNotNullExpressionValue(name, "ref.name");
            if (Intrinsics.areEqual(CollectionsKt.last(StringsKt.split$default((CharSequence) name, new String[]{"/"}, false, 0, 6, (Object) null)), branch)) {
                z = true;
                break;
            }
        }
        if (!z) {
            gitOpenRepo.branchCreate().setName(branch).call();
        }
        gitOpenRepo.push().setRemote(remote).setForce(isForcing).setRefSpecs(new RefSpec(branch)).setCredentialsProvider(new UsernamePasswordCredentialsProvider(creditModel.getUsername(), creditModel.getPassword())).call();
    }

    public final void pull(File localFolder, CreditModel creditModel, String remote, String branch) throws Exception {
        Intrinsics.checkNotNullParameter(localFolder, "localFolder");
        Intrinsics.checkNotNullParameter(creditModel, "creditModel");
        Intrinsics.checkNotNullParameter(remote, "remote");
        Intrinsics.checkNotNullParameter(branch, "branch");
        Git gitOpenRepo = openRepo(localFolder);
        Intrinsics.checkNotNull(gitOpenRepo);
        gitOpenRepo.pull().setRemote(remote).setRemoteBranchName(branch).setCredentialsProvider(new UsernamePasswordCredentialsProvider(creditModel.getUsername(), creditModel.getPassword())).call();
    }

    public final boolean initRepo(File localFolder) {
        Intrinsics.checkNotNullParameter(localFolder, "localFolder");
        try {
            Git.init().setDirectory(localFolder).call();
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    private final Git openRepo(File localFolder) {
        try {
            return new Git(new FileRepositoryBuilder().setGitDir(new File(localFolder, ".git")).build());
        } catch (IOException unused) {
            return null;
        }
    }

    public final void showLinkToGitHubDialog(final Runnable runAfterOK) {
        Intrinsics.checkNotNullParameter(runAfterOK, "runAfterOK");
        final TextLayout textLayout = new TextLayout(this.context);
        textLayout.build(-1, null, R.string.github_personal_token, null);
        Dl dl = new Dl(this.context);
        dl.builder.setTitle(R.string.link_to_github).setView(textLayout).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.GitHouse$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                GitHouse.showLinkToGitHubDialog$lambda$0(textLayout, this, runAfterOK, dialogInterface, i);
            }
        }).setNeutralButton(R.string.help, (DialogInterface.OnClickListener) null);
        dl.show().getButton(-3).setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.GitHouse$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GitHouse.showLinkToGitHubDialog$lambda$1(this.f$0, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLinkToGitHubDialog$lambda$0(final TextLayout textLayout, GitHouse this$0, Runnable runAfterOK, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(textLayout, "$textLayout");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(runAfterOK, "$runAfterOK");
        if (textLayout.getText("$") == null) {
            Utils.toast(this$0.context, R.string.add_table_err);
        } else {
            this$0.saveCredentialsProvider(new CreditModel(textLayout) { // from class: com.venter.hopweb.GitHouse$showLinkToGitHubDialog$1$creditModel$1
                private String password;
                private String username = "PRIVATE-TOKEN";

                {
                    this.password = textLayout.getText("$");
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public String getUsername() {
                    return this.username;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public void setUsername(String str) {
                    Intrinsics.checkNotNullParameter(str, "<set-?>");
                    this.username = str;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public String getPassword() {
                    return this.password;
                }

                @Override // com.venter.hopweb.GitHouse.CreditModel
                public void setPassword(String str) {
                    this.password = str;
                }
            });
            runAfterOK.run();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showLinkToGitHubDialog$lambda$1(GitHouse this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.openUrl(Vers.i.linkGitHubUrl, this$0.context);
    }

    /* JADX INFO: compiled from: GitHouse.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004¨\u0006\u0005"}, d2 = {"Lcom/venter/hopweb/GitHouse$LinkGitHubButton;", "Lcom/google/android/material/card/MaterialCardView;", d.R, "Landroid/content/Context;", "(Landroid/content/Context;)V", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class LinkGitHubButton extends MaterialCardView {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public LinkGitHubButton(Context context) {
            super(context);
            Intrinsics.checkNotNullParameter(context, "context");
            setRadius(Utils.dp2px(context, 20.0f));
            setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
            setClickable(true);
            setFocusable(true);
            setCardElevation(0.0f);
            setCardBackgroundColor(ContextCompat.getColor(context, R.color.ash));
            setContentPadding(Utils.dp2px(context, 10.0f), Utils.dp2px(context, 5.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 5.0f));
            ImageView imageView = new ImageView(context);
            imageView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(context, 20.0f), Utils.dp2px(context, 20.0f)));
            ImageView imageView2 = imageView;
            Utils.setMargin(imageView2, 0, 0, Utils.dp2px(context, 5.0f), 0);
            Drawable drawable = AppCompatResources.getDrawable(context, R.drawable.github);
            Intrinsics.checkNotNull(drawable);
            drawable.mutate();
            drawable.setTint(ContextCompat.getColor(context, R.color.opposition));
            imageView.setImageDrawable(drawable);
            TextView textView = new TextView(context);
            textView.setTextSize(13.0f);
            textView.setTextColor(ContextCompat.getColor(context, R.color.opposition));
            textView.setText(R.string.link_to_github);
            LinearLayout linearLayout = new LinearLayout(context);
            linearLayout.setOrientation(0);
            linearLayout.setGravity(17);
            linearLayout.addView(imageView2);
            linearLayout.addView(textView);
            addView(linearLayout);
        }
    }
}
