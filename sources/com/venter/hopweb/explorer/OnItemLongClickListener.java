package com.venter.hopweb.explorer;

import kotlin.Metadata;

/* JADX INFO: compiled from: OnExplorerItemClickListener.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\bf\u0018\u00002\u00020\u0001J#\u0010\u0002\u001a\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0007\u001a\u00020\bH&¢\u0006\u0002\u0010\t¨\u0006\n"}, d2 = {"Lcom/venter/hopweb/explorer/OnItemLongClickListener;", "", "onLongClick", "", "fileModelsArray", "", "Lcom/venter/hopweb/explorer/ExplorerFileModel;", "position", "", "([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)Z", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public interface OnItemLongClickListener {
    boolean onLongClick(ExplorerFileModel[] fileModelsArray, int position);
}
