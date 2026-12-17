package com.venter.filepicker;

import java.io.File;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: FileModel.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\u0018\u0000 \r2\u00020\u0001:\u0001\rB\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u000e"}, d2 = {"Lcom/venter/filepicker/FileModel;", "", "name", "", "path", "type", "Lcom/venter/filepicker/FileType;", "(Ljava/lang/String;Ljava/lang/String;Lcom/venter/filepicker/FileType;)V", "getName", "()Ljava/lang/String;", "getPath", "getType", "()Lcom/venter/filepicker/FileType;", "Companion", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class FileModel {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final String name;
    private final String path;
    private final FileType type;

    public FileModel(String name, String path, FileType type) {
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

    /* JADX INFO: compiled from: FileModel.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\b2\u0006\u0010\u0005\u001a\u00020\u0006¨\u0006\t"}, d2 = {"Lcom/venter/filepicker/FileModel$Companion;", "", "()V", "getFileModel", "Lcom/venter/filepicker/FileModel;", "file", "Ljava/io/File;", "isFileImage", "", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean isFileImage(File file) {
            Intrinsics.checkNotNullParameter(file, "file");
            for (String str : CollectionsKt.listOf((Object[]) new String[]{".png", ".jpg", ".jpeg", ".gif", "bmp", "webp", ".ico"})) {
                String path = file.getPath();
                Intrinsics.checkNotNullExpressionValue(path, "file.path");
                String lowerCase = path.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                if (StringsKt.endsWith$default(lowerCase, str, false, 2, (Object) null)) {
                    return true;
                }
            }
            return false;
        }

        public final FileModel getFileModel(File file) {
            FileType fileType;
            Intrinsics.checkNotNullParameter(file, "file");
            if (file.isDirectory()) {
                fileType = FileType.FOLDER;
            } else {
                fileType = isFileImage(file) ? FileType.IMAGE : FileType.FILE;
            }
            String name = file.getName();
            Intrinsics.checkNotNullExpressionValue(name, "file.name");
            String path = file.getPath();
            Intrinsics.checkNotNullExpressionValue(path, "file.path");
            return new FileModel(name, path, fileType);
        }
    }
}
