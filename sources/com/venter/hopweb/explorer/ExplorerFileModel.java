package com.venter.hopweb.explorer;

import com.venter.hopweb.EditorManager;
import com.venter.hopweb.u.Vers;
import java.io.File;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import textwarrior.common.Language;

/* JADX INFO: compiled from: ExplorerFileModel.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\u0018\u0000 \r2\u00020\u0001:\u0001\rB\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u000e"}, d2 = {"Lcom/venter/hopweb/explorer/ExplorerFileModel;", "", "name", "", "path", "type", "Lcom/venter/hopweb/explorer/FileType;", "(Ljava/lang/String;Ljava/lang/String;Lcom/venter/hopweb/explorer/FileType;)V", "getName", "()Ljava/lang/String;", "getPath", "getType", "()Lcom/venter/hopweb/explorer/FileType;", "Companion", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ExplorerFileModel {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final String name;
    private final String path;
    private final FileType type;

    public ExplorerFileModel(String name, String path, FileType type) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(path, "path");
        Intrinsics.checkNotNullParameter(type, "type");
        this.name = name;
        this.path = path;
        this.type = type;
    }

    public final String getName() {
        return this.name;
    }

    public final String getPath() {
        return this.path;
    }

    public final FileType getType() {
        return this.type;
    }

    /* JADX INFO: compiled from: ExplorerFileModel.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ\u0010\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0005\u001a\u00020\u0006H\u0002¨\u0006\r"}, d2 = {"Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;", "", "()V", "getFileModel", "Lcom/venter/hopweb/explorer/ExplorerFileModel;", "file", "Ljava/io/File;", "getTextFileType", "Ltextwarrior/common/Language$Type;", "path", "", "isFileImage", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        private final boolean isFileImage(File file) {
            String[] strArr = Vers.i.imgType;
            Intrinsics.checkNotNullExpressionValue(strArr, "i.imgType");
            String[] strArr2 = Vers.i.webImgType;
            Intrinsics.checkNotNullExpressionValue(strArr2, "i.webImgType");
            for (String it : (String[]) ArraysKt.plus((Object[]) strArr, (Object[]) strArr2)) {
                String path = file.getPath();
                Intrinsics.checkNotNullExpressionValue(path, "file.path");
                String lowerCase = path.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                Intrinsics.checkNotNullExpressionValue(it, "it");
                if (StringsKt.endsWith$default(lowerCase, it, false, 2, (Object) null)) {
                    return true;
                }
            }
            return false;
        }

        public final ExplorerFileModel getFileModel(File file) {
            FileType fileType;
            Intrinsics.checkNotNullParameter(file, "file");
            if (file.isDirectory()) {
                fileType = FileType.FOLDER;
            } else {
                fileType = isFileImage(file) ? FileType.IMAGE : FileType.TEXT;
            }
            String name = file.getName();
            Intrinsics.checkNotNullExpressionValue(name, "file.name");
            String path = file.getPath();
            Intrinsics.checkNotNullExpressionValue(path, "file.path");
            return new ExplorerFileModel(name, path, fileType);
        }

        public final Language.Type getTextFileType(String path) {
            Intrinsics.checkNotNullParameter(path, "path");
            Language.Type mode = EditorManager.getMode(path);
            Intrinsics.checkNotNullExpressionValue(mode, "getMode(path)");
            return mode;
        }
    }
}
