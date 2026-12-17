package com.venter.filepicker;

import android.content.DialogInterface;
import android.view.Window;
import androidx.appcompat.app.AlertDialog;
import java.io.File;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: FilePicker.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J#\u0010\u0002\u001a\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0007\u001a\u00020\bH\u0016¢\u0006\u0002\u0010\t¨\u0006\n"}, d2 = {"com/venter/filepicker/FilePicker$goto$fileAdapter$2", "Lcom/venter/filepicker/OnItemLongClickListener;", "onLongClick", "", "fileModelsArray", "", "Lcom/venter/filepicker/FileModel;", "position", "", "([Lcom/venter/filepicker/FileModel;I)Z", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class FilePicker$goto$fileAdapter$2 implements OnItemLongClickListener {
    final /* synthetic */ FilePicker this$0;

    FilePicker$goto$fileAdapter$2(FilePicker filePicker) {
        this.this$0 = filePicker;
    }

    @Override // com.venter.filepicker.OnItemLongClickListener
    public boolean onLongClick(final FileModel[] fileModelsArray, final int position) {
        Intrinsics.checkNotNullParameter(fileModelsArray, "fileModelsArray");
        if (fileModelsArray[position].getType() != FileType.FOLDER) {
            return false;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this.this$0.getContext());
        builder.setTitle(R.string.add_bookmark_alert);
        builder.setMessage(fileModelsArray[position].getPath());
        final FilePicker filePicker = this.this$0;
        builder.setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.filepicker.FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) throws IOException {
                FilePicker$goto$fileAdapter$2.onLongClick$lambda$0(filePicker, fileModelsArray, position, dialogInterface, i);
            }
        });
        builder.setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
        Window window = builder.show().getWindow();
        Intrinsics.checkNotNull(window);
        window.setBackgroundDrawableResource(this.this$0.getIsNightTheme() ? R.drawable.dialog_night : R.drawable.dialog);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onLongClick$lambda$0(FilePicker this$0, FileModel[] fileModelsArray, int i, DialogInterface dialogInterface, int i2) throws IOException {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(fileModelsArray, "$fileModelsArray");
        this$0.bookmarkManager.add(new File(fileModelsArray[i].getPath()));
    }
}
