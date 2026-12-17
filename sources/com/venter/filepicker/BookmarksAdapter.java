package com.venter.filepicker;

import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.RoundRectShape;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: BookmarksAdapter.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0018B+\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b¢\u0006\u0002\u0010\fJ\b\u0010\u000e\u001a\u00020\u000fH\u0016J\u0018\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00022\u0006\u0010\u0013\u001a\u00020\u000fH\u0016J\u0018\u0010\u0014\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u000fH\u0016R\u0016\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\rR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/venter/filepicker/BookmarksAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;", "fileModelsArray", "", "Lcom/venter/filepicker/FileModel;", "isNightMode", "", "onItemClickListener", "Lcom/venter/filepicker/OnItemClickListener;", "onItemLongClickListener", "Lcom/venter/filepicker/OnItemLongClickListener;", "([Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;)V", "[Lcom/venter/filepicker/FileModel;", "getItemCount", "", "onBindViewHolder", "", "holder", "position", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "ViewHolder", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class BookmarksAdapter extends RecyclerView.Adapter<ViewHolder> {
    private final FileModel[] fileModelsArray;
    private final boolean isNightMode;
    private final OnItemClickListener onItemClickListener;
    private final OnItemLongClickListener onItemLongClickListener;

    public BookmarksAdapter(FileModel[] fileModelsArray, boolean z, OnItemClickListener onItemClickListener, OnItemLongClickListener onItemLongClickListener) {
        Intrinsics.checkNotNullParameter(fileModelsArray, "fileModelsArray");
        Intrinsics.checkNotNullParameter(onItemClickListener, "onItemClickListener");
        Intrinsics.checkNotNullParameter(onItemLongClickListener, "onItemLongClickListener");
        this.fileModelsArray = fileModelsArray;
        this.isNightMode = z;
        this.onItemClickListener = onItemClickListener;
        this.onItemLongClickListener = onItemLongClickListener;
    }

    /* JADX INFO: compiled from: BookmarksAdapter.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0007\n\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019R\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\fR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0010\"\u0004\b\u0015\u0010\u0012¨\u0006\u001a"}, d2 = {"Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/View;", "isNightMode", "", "(Landroid/view/View;Z)V", "containerLayout", "Landroid/widget/LinearLayout;", "getContainerLayout", "()Landroid/widget/LinearLayout;", "setContainerLayout", "(Landroid/widget/LinearLayout;)V", "pathView", "Landroid/widget/TextView;", "getPathView", "()Landroid/widget/TextView;", "setPathView", "(Landroid/widget/TextView;)V", "textView", "getTextView", "setTextView", "dp2px", "", "dpValue", "", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class ViewHolder extends RecyclerView.ViewHolder {
        private LinearLayout containerLayout;
        private TextView pathView;
        private TextView textView;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(View parent, boolean z) {
            super(parent);
            Intrinsics.checkNotNullParameter(parent, "parent");
            View viewFindViewById = parent.findViewById(R.id.root);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "parent.findViewById(R.id.root)");
            this.containerLayout = (LinearLayout) viewFindViewById;
            float fDp2px = dp2px(20.0f);
            RoundRectShape roundRectShape = new RoundRectShape(new float[]{fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px}, null, null);
            ShapeDrawable shapeDrawable = new ShapeDrawable();
            shapeDrawable.setShape(roundRectShape);
            shapeDrawable.getPaint().setColor(z ? Color.parseColor("#232323") : -1);
            shapeDrawable.getPaint().setStyle(Paint.Style.FILL);
            this.containerLayout.setBackground(new RippleDrawable(ColorStateList.valueOf(z ? -1 : -16777216), shapeDrawable, null));
            View viewFindViewById2 = parent.findViewById(R.id.text_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "parent.findViewById(R.id.text_view)");
            TextView textView = (TextView) viewFindViewById2;
            this.textView = textView;
            textView.setTextColor(z ? -1 : -16777216);
            View viewFindViewById3 = parent.findViewById(R.id.path_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "parent.findViewById(R.id.path_view)");
            TextView textView2 = (TextView) viewFindViewById3;
            this.pathView = textView2;
            textView2.setTextColor(-7829368);
        }

        public final LinearLayout getContainerLayout() {
            return this.containerLayout;
        }

        public final void setContainerLayout(LinearLayout linearLayout) {
            Intrinsics.checkNotNullParameter(linearLayout, "<set-?>");
            this.containerLayout = linearLayout;
        }

        public final TextView getTextView() {
            return this.textView;
        }

        public final void setTextView(TextView textView) {
            Intrinsics.checkNotNullParameter(textView, "<set-?>");
            this.textView = textView;
        }

        public final TextView getPathView() {
            return this.pathView;
        }

        public final void setPathView(TextView textView) {
            Intrinsics.checkNotNullParameter(textView, "<set-?>");
            this.pathView = textView;
        }

        public final int dp2px(float dpValue) {
            return (int) ((dpValue * this.itemView.getContext().getResources().getDisplayMetrics().density) + 0.5f);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View root = LayoutInflater.from(parent.getContext()).inflate(R.layout.bookmark_item, parent, false);
        Intrinsics.checkNotNullExpressionValue(root, "root");
        return new ViewHolder(root, this.isNightMode);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder holder, final int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.getTextView().setText(this.fileModelsArray[position].getName());
        holder.getPathView().setText(this.fileModelsArray[position].getPath());
        holder.getContainerLayout().setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.BookmarksAdapter$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BookmarksAdapter.onBindViewHolder$lambda$0(this.f$0, position, view);
            }
        });
        holder.getContainerLayout().setOnLongClickListener(new View.OnLongClickListener() { // from class: com.venter.filepicker.BookmarksAdapter$$ExternalSyntheticLambda1
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return BookmarksAdapter.onBindViewHolder$lambda$1(this.f$0, position, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$0(BookmarksAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.onItemClickListener.onClick(this$0.fileModelsArray, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$1(BookmarksAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        return this$0.onItemLongClickListener.onLongClick(this$0.fileModelsArray, i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.fileModelsArray.length;
    }
}
