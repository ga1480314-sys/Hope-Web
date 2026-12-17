package com.venter.filepicker;

import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.RoundRectShape;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.recyclerview.widget.RecyclerView;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: FileAdapter.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0019B5\u0012\b\b\u0002\u0010\u0003\u001a\u00020\u0004\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0006\u0010\b\u001a\u00020\u0004\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\f¢\u0006\u0002\u0010\rJ\b\u0010\u000f\u001a\u00020\u0010H\u0016J\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\u0010H\u0016J\u0018\u0010\u0015\u001a\u00020\u00022\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0010H\u0016R\u0016\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u000eR\u000e\u0010\b\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001a"}, d2 = {"Lcom/venter/filepicker/FileAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/venter/filepicker/FileAdapter$ViewHolder;", "isStaggeredGrid", "", "fileModelsArray", "", "Lcom/venter/filepicker/FileModel;", "isNightMode", "onItemClickListener", "Lcom/venter/filepicker/OnItemClickListener;", "onItemLongClickListener", "Lcom/venter/filepicker/OnItemLongClickListener;", "(Z[Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;)V", "[Lcom/venter/filepicker/FileModel;", "getItemCount", "", "onBindViewHolder", "", "holder", "position", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "ViewHolder", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class FileAdapter extends RecyclerView.Adapter<ViewHolder> {
    private final FileModel[] fileModelsArray;
    private final boolean isNightMode;
    private final boolean isStaggeredGrid;
    private final OnItemClickListener onItemClickListener;
    private final OnItemLongClickListener onItemLongClickListener;

    /* JADX INFO: compiled from: FileAdapter.kt */
    @Metadata(k = 3, mv = {1, 8, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[FileType.values().length];
            try {
                iArr[FileType.FILE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[FileType.FOLDER.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[FileType.IMAGE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public /* synthetic */ FileAdapter(boolean z, FileModel[] fileModelArr, boolean z2, OnItemClickListener onItemClickListener, OnItemLongClickListener onItemLongClickListener, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? false : z, fileModelArr, z2, onItemClickListener, onItemLongClickListener);
    }

    public FileAdapter(boolean z, FileModel[] fileModelsArray, boolean z2, OnItemClickListener onItemClickListener, OnItemLongClickListener onItemLongClickListener) {
        Intrinsics.checkNotNullParameter(fileModelsArray, "fileModelsArray");
        Intrinsics.checkNotNullParameter(onItemClickListener, "onItemClickListener");
        Intrinsics.checkNotNullParameter(onItemLongClickListener, "onItemLongClickListener");
        this.isStaggeredGrid = z;
        this.fileModelsArray = fileModelsArray;
        this.isNightMode = z2;
        this.onItemClickListener = onItemClickListener;
        this.onItemLongClickListener = onItemLongClickListener;
    }

    /* JADX INFO: compiled from: FileAdapter.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0007\n\u0000\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0002\u0010\u0007J\u000e\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dR\u001a\u0010\b\u001a\u00020\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u000b\"\u0004\b\f\u0010\rR\u001a\u0010\u000e\u001a\u00020\u000fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0010\u0010\u0011\"\u0004\b\u0012\u0010\u0013R\u001a\u0010\u0014\u001a\u00020\u0015X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u0017\"\u0004\b\u0018\u0010\u0019¨\u0006\u001e"}, d2 = {"Lcom/venter/filepicker/FileAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/View;", "isStaggeredGrid", "", "isNightMode", "(Landroid/view/View;ZZ)V", "containerLayout", "Landroid/widget/LinearLayout;", "getContainerLayout", "()Landroid/widget/LinearLayout;", "setContainerLayout", "(Landroid/widget/LinearLayout;)V", "iconView", "Landroid/widget/ImageView;", "getIconView", "()Landroid/widget/ImageView;", "setIconView", "(Landroid/widget/ImageView;)V", "textView", "Landroid/widget/TextView;", "getTextView", "()Landroid/widget/TextView;", "setTextView", "(Landroid/widget/TextView;)V", "dp2px", "", "dpValue", "", "VenterFilePicker_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class ViewHolder extends RecyclerView.ViewHolder {
        private LinearLayout containerLayout;
        private ImageView iconView;
        private TextView textView;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(View parent, boolean z, boolean z2) {
            super(parent);
            Intrinsics.checkNotNullParameter(parent, "parent");
            View viewFindViewById = parent.findViewById(R.id.root);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "parent.findViewById(R.id.root)");
            LinearLayout linearLayout = (LinearLayout) viewFindViewById;
            this.containerLayout = linearLayout;
            linearLayout.setOrientation(z ? 1 : 0);
            float fDp2px = dp2px(20.0f);
            RoundRectShape roundRectShape = new RoundRectShape(new float[]{fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px}, null, null);
            ShapeDrawable shapeDrawable = new ShapeDrawable();
            shapeDrawable.setShape(roundRectShape);
            shapeDrawable.getPaint().setColor(z2 ? Color.parseColor("#232323") : -1);
            shapeDrawable.getPaint().setStyle(Paint.Style.FILL);
            this.containerLayout.setBackground(new RippleDrawable(ColorStateList.valueOf(z2 ? -1 : -16777216), shapeDrawable, null));
            View viewFindViewById2 = parent.findViewById(R.id.icon_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "parent.findViewById(R.id.icon_view)");
            ImageView imageView = (ImageView) viewFindViewById2;
            this.iconView = imageView;
            if (z) {
                imageView.setLayoutParams(new LinearLayout.LayoutParams(dp2px(80.0f), dp2px(80.0f)));
            }
            View viewFindViewById3 = parent.findViewById(R.id.text_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "parent.findViewById(R.id.text_view)");
            TextView textView = (TextView) viewFindViewById3;
            this.textView = textView;
            textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
            this.textView.setTextColor(z2 ? -1 : -16777216);
        }

        public final LinearLayout getContainerLayout() {
            return this.containerLayout;
        }

        public final void setContainerLayout(LinearLayout linearLayout) {
            Intrinsics.checkNotNullParameter(linearLayout, "<set-?>");
            this.containerLayout = linearLayout;
        }

        public final ImageView getIconView() {
            return this.iconView;
        }

        public final void setIconView(ImageView imageView) {
            Intrinsics.checkNotNullParameter(imageView, "<set-?>");
            this.iconView = imageView;
        }

        public final TextView getTextView() {
            return this.textView;
        }

        public final void setTextView(TextView textView) {
            Intrinsics.checkNotNullParameter(textView, "<set-?>");
            this.textView = textView;
        }

        public final int dp2px(float dpValue) {
            return (int) ((dpValue * this.itemView.getContext().getResources().getDisplayMetrics().density) + 0.5f);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View root = LayoutInflater.from(parent.getContext()).inflate(R.layout.file_item, parent, false);
        Intrinsics.checkNotNullExpressionValue(root, "root");
        return new ViewHolder(root, this.isStaggeredGrid, this.isNightMode);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(final ViewHolder holder, final int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.getTextView().setText(this.fileModelsArray[position].getName());
        int i = WhenMappings.$EnumSwitchMapping$0[this.fileModelsArray[position].getType().ordinal()];
        if (i == 1) {
            Drawable drawable = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.file);
            Intrinsics.checkNotNull(drawable);
            drawable.setTint(this.isNightMode ? -1 : -16777216);
            holder.getIconView().setImageDrawable(drawable);
        } else if (i == 2) {
            Drawable drawable2 = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.folder);
            Intrinsics.checkNotNull(drawable2);
            drawable2.setTint(this.isNightMode ? -1 : -16777216);
            holder.getIconView().setImageDrawable(drawable2);
        } else if (i == 3) {
            Drawable drawable3 = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.image);
            Intrinsics.checkNotNull(drawable3);
            drawable3.setTint(this.isNightMode ? -1 : -16777216);
            holder.getIconView().setImageDrawable(drawable3);
            new Thread(new Runnable() { // from class: com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    FileAdapter.onBindViewHolder$lambda$1(this.f$0, position, holder);
                }
            }).start();
        }
        holder.getContainerLayout().setOnClickListener(new View.OnClickListener() { // from class: com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FileAdapter.onBindViewHolder$lambda$2(this.f$0, position, view);
            }
        });
        holder.getContainerLayout().setOnLongClickListener(new View.OnLongClickListener() { // from class: com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda3
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return FileAdapter.onBindViewHolder$lambda$3(this.f$0, position, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$1(FileAdapter this$0, int i, final ViewHolder holder) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(holder, "$holder");
        try {
            final Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(this$0.fileModelsArray[i].getPath());
            Intrinsics.checkNotNullExpressionValue(bitmapDecodeFile, "decodeFile(fileModelsArray[position].path)");
            if (bitmapDecodeFile.getByteCount() >= 104857600) {
                throw new Exception();
            }
            holder.getIconView().post(new Runnable() { // from class: com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    FileAdapter.onBindViewHolder$lambda$1$lambda$0(holder, bitmapDecodeFile);
                }
            });
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$1$lambda$0(ViewHolder holder, Bitmap image) {
        Intrinsics.checkNotNullParameter(holder, "$holder");
        Intrinsics.checkNotNullParameter(image, "$image");
        holder.getIconView().setImageBitmap(image);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$2(FileAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.onItemClickListener.onClick(this$0.fileModelsArray, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$3(FileAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        return this$0.onItemLongClickListener.onLongClick(this$0.fileModelsArray, i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.fileModelsArray.length;
    }
}
