package com.venter.hopweb.explorer;

import android.content.Context;
import android.os.Handler;
import android.util.AttributeSet;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.umeng.analytics.pro.d;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.MutablePropertyReference1Impl;
import kotlin.jvm.internal.Reflection;
import kotlin.properties.Delegates;
import kotlin.properties.ReadWriteProperty;
import kotlin.reflect.KProperty;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ExplorerView.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0004\b\u0016\u0018\u00002\u00020\u0001B\u000f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004B\u0017\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007B\u001f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0002\u0010\nJ\u001e\u0010,\u001a\u00020-2\b\b\u0002\u0010.\u001a\u00020\u001c2\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0016JP\u0010/\u001a\u00020-2\u0006\u0010+\u001a\u00020\u001c2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010!\u001a\u00020\"2\u0006\u0010*\u001a\u00020(2\u0006\u0010)\u001a\u00020(2\u0006\u0010'\u001a\u00020(2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\u000eH\u0016J\b\u00100\u001a\u00020-H\u0016R\u000e\u0010\u000b\u001a\u00020\fX\u0082.¢\u0006\u0002\n\u0000R+\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\r\u001a\u00020\u000e8B@BX\u0082\u008e\u0002¢\u0006\u0012\n\u0004\b\u0013\u0010\u0014\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001c\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0017\u0010\u0018\"\u0004\b\u0019\u0010\u001aR\u001a\u0010\u001b\u001a\u00020\u001cX\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u001d\u0010\u001e\"\u0004\b\u001f\u0010 R\u000e\u0010!\u001a\u00020\"X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020$X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020(X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020(X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020(X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u001cX\u0082.¢\u0006\u0002\n\u0000¨\u00061"}, d2 = {"Lcom/venter/hopweb/explorer/ExplorerView;", "Landroidx/recyclerview/widget/RecyclerView;", d.R, "Landroid/content/Context;", "(Landroid/content/Context;)V", "attributeSet", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "int", "", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "handler", "Landroid/os/Handler;", "<set-?>", "", "isNightTheme", "()Z", "setNightTheme", "(Z)V", "isNightTheme$delegate", "Lkotlin/properties/ReadWriteProperty;", "nameFilter", "", "getNameFilter", "()Ljava/lang/String;", "setNameFilter", "(Ljava/lang/String;)V", "nowDirectoryFile", "Ljava/io/File;", "getNowDirectoryFile", "()Ljava/io/File;", "setNowDirectoryFile", "(Ljava/io/File;)V", "onExplorerNavigateListener", "Lcom/venter/hopweb/explorer/OnExplorerNavigateListener;", "onItemClickListener", "Lcom/venter/hopweb/explorer/OnItemClickListener;", "onItemLongClickListener", "Lcom/venter/hopweb/explorer/OnItemLongClickListener;", "onLoadFinishButNoFilesRunnable", "Ljava/lang/Runnable;", "onLoadFinishRunnable", "onLoadingFilesRunnable", "projectRootDirectory", "go", "", "targetFolder", "initialize", "refresh", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public class ExplorerView extends RecyclerView {
    static final /* synthetic */ KProperty<Object>[] $$delegatedProperties = {Reflection.mutableProperty1(new MutablePropertyReference1Impl(ExplorerView.class, "isNightTheme", "isNightTheme()Z", 0))};
    private Handler handler;

    /* JADX INFO: renamed from: isNightTheme$delegate, reason: from kotlin metadata */
    private final ReadWriteProperty isNightTheme;
    private String nameFilter;
    public File nowDirectoryFile;
    private OnExplorerNavigateListener onExplorerNavigateListener;
    private OnItemClickListener onItemClickListener;
    private OnItemLongClickListener onItemLongClickListener;
    private Runnable onLoadFinishButNoFilesRunnable;
    private Runnable onLoadFinishRunnable;
    private Runnable onLoadingFilesRunnable;
    private File projectRootDirectory;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ExplorerView(Context context) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        this.isNightTheme = Delegates.INSTANCE.notNull();
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ExplorerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(attributeSet, "attributeSet");
        this.isNightTheme = Delegates.INSTANCE.notNull();
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ExplorerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(attributeSet, "attributeSet");
        this.isNightTheme = Delegates.INSTANCE.notNull();
    }

    public final String getNameFilter() {
        return this.nameFilter;
    }

    public final void setNameFilter(String str) {
        this.nameFilter = str;
    }

    private final boolean isNightTheme() {
        return ((Boolean) this.isNightTheme.getValue(this, $$delegatedProperties[0])).booleanValue();
    }

    private final void setNightTheme(boolean z) {
        this.isNightTheme.setValue(this, $$delegatedProperties[0], Boolean.valueOf(z));
    }

    public final File getNowDirectoryFile() {
        File file = this.nowDirectoryFile;
        if (file != null) {
            return file;
        }
        Intrinsics.throwUninitializedPropertyAccessException("nowDirectoryFile");
        return null;
    }

    public final void setNowDirectoryFile(File file) {
        Intrinsics.checkNotNullParameter(file, "<set-?>");
        this.nowDirectoryFile = file;
    }

    public void initialize(File projectRootDirectory, OnItemClickListener onItemClickListener, OnItemLongClickListener onItemLongClickListener, OnExplorerNavigateListener onExplorerNavigateListener, Runnable onLoadingFilesRunnable, Runnable onLoadFinishRunnable, Runnable onLoadFinishButNoFilesRunnable, Handler handler, boolean isNightTheme) {
        Intrinsics.checkNotNullParameter(projectRootDirectory, "projectRootDirectory");
        Intrinsics.checkNotNullParameter(onItemClickListener, "onItemClickListener");
        Intrinsics.checkNotNullParameter(onItemLongClickListener, "onItemLongClickListener");
        Intrinsics.checkNotNullParameter(onExplorerNavigateListener, "onExplorerNavigateListener");
        Intrinsics.checkNotNullParameter(onLoadingFilesRunnable, "onLoadingFilesRunnable");
        Intrinsics.checkNotNullParameter(onLoadFinishRunnable, "onLoadFinishRunnable");
        Intrinsics.checkNotNullParameter(onLoadFinishButNoFilesRunnable, "onLoadFinishButNoFilesRunnable");
        Intrinsics.checkNotNullParameter(handler, "handler");
        this.projectRootDirectory = projectRootDirectory;
        this.onItemClickListener = onItemClickListener;
        this.onItemLongClickListener = onItemLongClickListener;
        this.onExplorerNavigateListener = onExplorerNavigateListener;
        this.onLoadingFilesRunnable = onLoadingFilesRunnable;
        this.onLoadFinishRunnable = onLoadFinishRunnable;
        this.onLoadFinishButNoFilesRunnable = onLoadFinishButNoFilesRunnable;
        this.handler = handler;
        setNightTheme(isNightTheme);
        setLayoutManager(new LinearLayoutManager(getContext()));
        go$default(this, null, null, 3, null);
    }

    public static /* synthetic */ void go$default(ExplorerView explorerView, File file, String str, int i, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: go");
        }
        if ((i & 1) != 0 && (file = explorerView.projectRootDirectory) == null) {
            Intrinsics.throwUninitializedPropertyAccessException("projectRootDirectory");
            file = null;
        }
        if ((i & 2) != 0) {
            str = null;
        }
        explorerView.go(file, str);
    }

    public synchronized void go(final File targetFolder, final String nameFilter) {
        Intrinsics.checkNotNullParameter(targetFolder, "targetFolder");
        this.nameFilter = nameFilter;
        setNowDirectoryFile(targetFolder);
        OnExplorerNavigateListener onExplorerNavigateListener = this.onExplorerNavigateListener;
        Runnable runnable = null;
        if (onExplorerNavigateListener == null) {
            Intrinsics.throwUninitializedPropertyAccessException("onExplorerNavigateListener");
            onExplorerNavigateListener = null;
        }
        onExplorerNavigateListener.onSkip(targetFolder);
        Runnable runnable2 = this.onLoadingFilesRunnable;
        if (runnable2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("onLoadingFilesRunnable");
        } else {
            runnable = runnable2;
        }
        runnable.run();
        new Thread(new Runnable() { // from class: com.venter.hopweb.explorer.ExplorerView$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ExplorerView.go$lambda$2(targetFolder, nameFilter, this);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:17:0x008a  */
    /* JADX WARN: Code duplicated, block: B:19:0x009d  */
    /* JADX WARN: Code duplicated, block: B:20:0x00a1  */
    public static final void go$lambda$2(File targetFolder, String str, final ExplorerView this$0) {
        ExplorerFileModel[] explorerFileModelArr;
        ExplorerFileModel fileModel;
        Intrinsics.checkNotNullParameter(targetFolder, "$targetFolder");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        List listListOf = CollectionsKt.listOf(new ExplorerFileModel("..", "..", FileType.TEXT));
        File[] fileArrListFiles = targetFolder.listFiles();
        if (fileArrListFiles != null && fileArrListFiles.length > 1) {
            ArraysKt.sortWith(fileArrListFiles, new Comparator() { // from class: com.venter.hopweb.explorer.ExplorerView$go$lambda$2$$inlined$sortBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(((File) t).getName(), ((File) t2).getName());
                }
            });
        }
        final ArrayList arrayList = new ArrayList();
        final ArrayList arrayList2 = new ArrayList();
        if (fileArrListFiles != null) {
            for (File file : fileArrListFiles) {
                if (str != null && !Intrinsics.areEqual(StringsKt.trim((CharSequence) str).toString(), "")) {
                    String name = file.getName();
                    Intrinsics.checkNotNullExpressionValue(name, "file.name");
                    String lowerCase = name.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                    String str2 = lowerCase;
                    String lowerCase2 = str.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                    if (StringsKt.indexOf$default((CharSequence) str2, lowerCase2, 0, false, 6, (Object) null) != -1) {
                        ExplorerFileModel.Companion companion = ExplorerFileModel.INSTANCE;
                        Intrinsics.checkNotNullExpressionValue(file, "file");
                        fileModel = companion.getFileModel(file);
                        if (fileModel.getType() == FileType.FOLDER) {
                            arrayList.add(fileModel);
                        } else {
                            arrayList2.add(fileModel);
                        }
                    }
                } else {
                    ExplorerFileModel.Companion companion2 = ExplorerFileModel.INSTANCE;
                    Intrinsics.checkNotNullExpressionValue(file, "file");
                    fileModel = companion2.getFileModel(file);
                    if (fileModel.getType() == FileType.FOLDER) {
                        arrayList.add(fileModel);
                    } else {
                        arrayList2.add(fileModel);
                    }
                }
            }
        }
        String path = this$0.getNowDirectoryFile().getPath();
        File file2 = this$0.projectRootDirectory;
        Handler handler = null;
        if (file2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("projectRootDirectory");
            file2 = null;
        }
        if (Intrinsics.areEqual(path, file2.getPath())) {
            explorerFileModelArr = (ExplorerFileModel[]) CollectionsKt.plus((Collection) arrayList, (Iterable) arrayList2).toArray(new ExplorerFileModel[0]);
        } else {
            explorerFileModelArr = (ExplorerFileModel[]) CollectionsKt.plus((Collection) CollectionsKt.plus((Collection) listListOf, (Iterable) arrayList), (Iterable) arrayList2).toArray(new ExplorerFileModel[0]);
        }
        boolean zIsNightTheme = this$0.isNightTheme();
        OnItemClickListener onItemClickListener = new OnItemClickListener() { // from class: com.venter.hopweb.explorer.ExplorerView$go$1$fileAdapter$1
            @Override // com.venter.hopweb.explorer.OnItemClickListener
            public void onClick(ExplorerFileModel[] fileModelsArray, int position) {
                Intrinsics.checkNotNullParameter(fileModelsArray, "fileModelsArray");
                OnItemClickListener onItemClickListener2 = null;
                if (fileModelsArray[position].getType() != FileType.FOLDER) {
                    OnItemClickListener onItemClickListener3 = this.this$0.onItemClickListener;
                    if (onItemClickListener3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("onItemClickListener");
                    } else {
                        onItemClickListener2 = onItemClickListener3;
                    }
                    onItemClickListener2.onClick(fileModelsArray, position);
                    return;
                }
                ExplorerView.go$default(this.this$0, new File(fileModelsArray[position].getPath()), null, 2, null);
            }
        };
        OnItemLongClickListener onItemLongClickListener = this$0.onItemLongClickListener;
        if (onItemLongClickListener == null) {
            Intrinsics.throwUninitializedPropertyAccessException("onItemLongClickListener");
            onItemLongClickListener = null;
        }
        final ExplorerAdapter explorerAdapter = new ExplorerAdapter(zIsNightTheme, explorerFileModelArr, onItemClickListener, onItemLongClickListener);
        Handler handler2 = this$0.handler;
        if (handler2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("handler");
        } else {
            handler = handler2;
        }
        handler.post(new Runnable() { // from class: com.venter.hopweb.explorer.ExplorerView$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ExplorerView.go$lambda$2$lambda$1(this.f$0, explorerAdapter, arrayList, arrayList2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void go$lambda$2$lambda$1(ExplorerView this$0, ExplorerAdapter fileAdapter, List foldersList, List filesList) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(fileAdapter, "$fileAdapter");
        Intrinsics.checkNotNullParameter(foldersList, "$foldersList");
        Intrinsics.checkNotNullParameter(filesList, "$filesList");
        this$0.setAdapter(fileAdapter);
        int size = foldersList.size() + filesList.size();
        Runnable runnable = null;
        if (size == 0) {
            Runnable runnable2 = this$0.onLoadFinishButNoFilesRunnable;
            if (runnable2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("onLoadFinishButNoFilesRunnable");
            } else {
                runnable = runnable2;
            }
            runnable.run();
            return;
        }
        Runnable runnable3 = this$0.onLoadFinishRunnable;
        if (runnable3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("onLoadFinishRunnable");
        } else {
            runnable = runnable3;
        }
        runnable.run();
    }

    public void refresh() {
        go(getNowDirectoryFile(), this.nameFilter);
    }
}
