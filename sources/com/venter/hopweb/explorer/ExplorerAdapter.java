package com.venter.hopweb.explorer;

import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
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
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import androidx.recyclerview.widget.RecyclerView;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;
import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import textwarrior.common.Language;

/* JADX INFO: compiled from: ExplorerAdapter.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0018B+\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b¢\u0006\u0002\u0010\fJ\b\u0010\u000e\u001a\u00020\u000fH\u0016J\u0018\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00022\u0006\u0010\u0013\u001a\u00020\u000fH\u0016J\u0018\u0010\u0014\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u000fH\u0016R\u0016\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\rR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/venter/hopweb/explorer/ExplorerAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;", "isNightMode", "", "fileModelsArray", "", "Lcom/venter/hopweb/explorer/ExplorerFileModel;", "onItemClickListener", "Lcom/venter/hopweb/explorer/OnItemClickListener;", "onItemLongClickListener", "Lcom/venter/hopweb/explorer/OnItemLongClickListener;", "(Z[Lcom/venter/hopweb/explorer/ExplorerFileModel;Lcom/venter/hopweb/explorer/OnItemClickListener;Lcom/venter/hopweb/explorer/OnItemLongClickListener;)V", "[Lcom/venter/hopweb/explorer/ExplorerFileModel;", "getItemCount", "", "onBindViewHolder", "", "holder", "position", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "ViewHolder", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ExplorerAdapter extends RecyclerView.Adapter<ViewHolder> {
    private final ExplorerFileModel[] fileModelsArray;
    private final boolean isNightMode;
    private final OnItemClickListener onItemClickListener;
    private final OnItemLongClickListener onItemLongClickListener;

    /* JADX INFO: compiled from: ExplorerAdapter.kt */
    @Metadata(k = 3, mv = {1, 8, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[Language.Type.values().length];
            try {
                iArr[Language.Type.HTML.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[Language.Type.CSS.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[Language.Type.JS.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[Language.Type.PHP.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[Language.Type.JSON.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[Language.Type.XML.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[FileType.values().length];
            try {
                iArr2[FileType.TEXT.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr2[FileType.FOLDER.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr2[FileType.IMAGE.ordinal()] = 3;
            } catch (NoSuchFieldError unused9) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    /* JADX INFO: compiled from: ExplorerAdapter.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0007\n\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001fR\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\fR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0010\"\u0004\b\u0015\u0010\u0012R\u001a\u0010\u0016\u001a\u00020\u0017X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u0019\"\u0004\b\u001a\u0010\u001b¨\u0006 "}, d2 = {"Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/View;", "isNightMode", "", "(Landroid/view/View;Z)V", "containerLayout", "Landroid/widget/LinearLayout;", "getContainerLayout", "()Landroid/widget/LinearLayout;", "setContainerLayout", "(Landroid/widget/LinearLayout;)V", "fileDateTextView", "Landroid/widget/TextView;", "getFileDateTextView", "()Landroid/widget/TextView;", "setFileDateTextView", "(Landroid/widget/TextView;)V", "fileNameTextView", "getFileNameTextView", "setFileNameTextView", "iconView", "Landroid/widget/ImageView;", "getIconView", "()Landroid/widget/ImageView;", "setIconView", "(Landroid/widget/ImageView;)V", "dp2px", "", "dpValue", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class ViewHolder extends RecyclerView.ViewHolder {
        private LinearLayout containerLayout;
        private TextView fileDateTextView;
        private TextView fileNameTextView;
        private ImageView iconView;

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
            shapeDrawable.getPaint().setColor(ContextCompat.getColor(parent.getContext(), R.color.ash));
            shapeDrawable.getPaint().setStyle(Paint.Style.FILL);
            this.containerLayout.setBackground(new RippleDrawable(ColorStateList.valueOf(z ? -1 : ViewCompat.MEASURED_STATE_MASK), shapeDrawable, null));
            View viewFindViewById2 = parent.findViewById(R.id.icon_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "parent.findViewById(R.id.icon_view)");
            this.iconView = (ImageView) viewFindViewById2;
            View viewFindViewById3 = parent.findViewById(R.id.file_name_text_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "parent.findViewById(R.id.file_name_text_view)");
            this.fileNameTextView = (TextView) viewFindViewById3;
            View viewFindViewById4 = parent.findViewById(R.id.file_date_text_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "parent.findViewById(R.id.file_date_text_view)");
            this.fileDateTextView = (TextView) viewFindViewById4;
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

        public final TextView getFileNameTextView() {
            return this.fileNameTextView;
        }

        public final void setFileNameTextView(TextView textView) {
            Intrinsics.checkNotNullParameter(textView, "<set-?>");
            this.fileNameTextView = textView;
        }

        public final TextView getFileDateTextView() {
            return this.fileDateTextView;
        }

        public final void setFileDateTextView(TextView textView) {
            Intrinsics.checkNotNullParameter(textView, "<set-?>");
            this.fileDateTextView = textView;
        }

        public final int dp2px(float dpValue) {
            return (int) ((dpValue * this.itemView.getContext().getResources().getDisplayMetrics().density) + 0.5f);
        }
    }

    public ExplorerAdapter(boolean z, ExplorerFileModel[] fileModelsArray, OnItemClickListener onItemClickListener, OnItemLongClickListener onItemLongClickListener) {
        Intrinsics.checkNotNullParameter(fileModelsArray, "fileModelsArray");
        Intrinsics.checkNotNullParameter(onItemClickListener, "onItemClickListener");
        Intrinsics.checkNotNullParameter(onItemLongClickListener, "onItemLongClickListener");
        this.isNightMode = z;
        this.fileModelsArray = fileModelsArray;
        this.onItemClickListener = onItemClickListener;
        this.onItemLongClickListener = onItemLongClickListener;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View root = LayoutInflater.from(parent.getContext()).inflate(R.layout.explorer_item, parent, false);
        Intrinsics.checkNotNullExpressionValue(root, "root");
        return new ViewHolder(root, this.isNightMode);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.fileModelsArray.length;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(final ViewHolder holder, final int position) {
        Drawable drawable;
        Intrinsics.checkNotNullParameter(holder, "holder");
        if (Intrinsics.areEqual(this.fileModelsArray[position].getPath(), "..")) {
            Drawable drawable2 = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.up);
            Intrinsics.checkNotNull(drawable2);
            drawable2.mutate();
            drawable2.setTint(this.isNightMode ? -1 : -16777216);
            holder.getIconView().setImageDrawable(drawable2);
            holder.getFileNameTextView().setText(this.fileModelsArray[position].getName());
            holder.getFileDateTextView().setVisibility(8);
            holder.getContainerLayout().setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ExplorerAdapter.onBindViewHolder$lambda$0(this.f$0, position, view);
                }
            });
            holder.getContainerLayout().setOnLongClickListener(new View.OnLongClickListener() { // from class: com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda1
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return ExplorerAdapter.onBindViewHolder$lambda$1(this.f$0, position, view);
                }
            });
            return;
        }
        holder.getFileDateTextView().setVisibility(0);
        holder.getFileNameTextView().setText(this.fileModelsArray[position].getName());
        holder.getFileDateTextView().setText(Utils.getFileLastTime(new File(this.fileModelsArray[position].getPath())));
        int i = WhenMappings.$EnumSwitchMapping$1[this.fileModelsArray[position].getType().ordinal()];
        if (i == 1) {
            switch (WhenMappings.$EnumSwitchMapping$0[ExplorerFileModel.INSTANCE.getTextFileType(this.fileModelsArray[position].getPath()).ordinal()]) {
                case 1:
                    drawable = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.file_type_html);
                    break;
                case 2:
                    drawable = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.file_type_css);
                    break;
                case 3:
                    drawable = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.file_type_js);
                    break;
                case 4:
                    drawable = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.file_type_php);
                    break;
                case 5:
                    drawable = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.file_type_json);
                    break;
                case 6:
                    drawable = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.file_type_xml);
                    break;
                default:
                    drawable = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.file);
                    break;
            }
            Intrinsics.checkNotNull(drawable);
            drawable.mutate();
            drawable.setTint(this.isNightMode ? -1 : -16777216);
            holder.getIconView().setImageDrawable(drawable);
        } else if (i == 2) {
            Drawable drawable3 = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.folder);
            Intrinsics.checkNotNull(drawable3);
            drawable3.mutate();
            drawable3.setTint(this.isNightMode ? -1 : -16777216);
            holder.getIconView().setImageDrawable(drawable3);
        } else if (i == 3) {
            Drawable drawable4 = AppCompatResources.getDrawable(holder.itemView.getContext(), R.drawable.image);
            Intrinsics.checkNotNull(drawable4);
            drawable4.setTint(this.isNightMode ? -1 : -16777216);
            holder.getIconView().setImageDrawable(drawable4);
            new Thread(new Runnable() { // from class: com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    ExplorerAdapter.onBindViewHolder$lambda$3(this.f$0, position, holder);
                }
            }).start();
        }
        holder.getContainerLayout().setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExplorerAdapter.onBindViewHolder$lambda$4(this.f$0, position, view);
            }
        });
        holder.getContainerLayout().setOnLongClickListener(new View.OnLongClickListener() { // from class: com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda4
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return ExplorerAdapter.onBindViewHolder$lambda$5(this.f$0, position, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$0(ExplorerAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.onItemClickListener.onClick(this$0.fileModelsArray, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$1(ExplorerAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        return this$0.onItemLongClickListener.onLongClick(this$0.fileModelsArray, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$3(ExplorerAdapter this$0, int i, final ViewHolder holder) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(holder, "$holder");
        try {
            final Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(this$0.fileModelsArray[i].getPath());
            Intrinsics.checkNotNullExpressionValue(bitmapDecodeFile, "decodeFile(fileModelsArray[position].path)");
            if (bitmapDecodeFile.getByteCount() >= 104857600) {
                throw new Exception();
            }
            holder.getIconView().post(new Runnable() { // from class: com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    ExplorerAdapter.onBindViewHolder$lambda$3$lambda$2(holder, bitmapDecodeFile);
                }
            });
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$3$lambda$2(ViewHolder holder, Bitmap image) {
        Intrinsics.checkNotNullParameter(holder, "$holder");
        Intrinsics.checkNotNullParameter(image, "$image");
        holder.getIconView().setImageBitmap(image);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$4(ExplorerAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.onItemClickListener.onClick(this$0.fileModelsArray, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$5(ExplorerAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        return this$0.onItemLongClickListener.onLongClick(this$0.fileModelsArray, i);
    }
}
