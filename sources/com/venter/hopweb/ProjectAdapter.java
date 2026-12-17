package com.venter.hopweb;

import android.graphics.Bitmap;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import org.bouncycastle.i18n.MessageBundle;

/* JADX INFO: compiled from: ProjectAdapter.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\t\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0003\u001b\u001c\u001dB-\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007\u0012\b\b\u0002\u0010\t\u001a\u00020\n¢\u0006\u0002\u0010\u000bJ\b\u0010\u0012\u001a\u00020\nH\u0016J\u0018\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00022\u0006\u0010\u0016\u001a\u00020\nH\u0016J\u0018\u0010\u0017\u001a\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\nH\u0016R\u0019\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004¢\u0006\n\n\u0002\u0010\u000e\u001a\u0004\b\f\u0010\rR\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010¨\u0006\u001e"}, d2 = {"Lcom/venter/hopweb/ProjectAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/venter/hopweb/ProjectAdapter$ViewHolder;", "dataBeanArray", "", "Lcom/venter/hopweb/ProjectAdapter$DataBean;", "onItemClickListener", "Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;", "onItemLongClickListener", "itemLayout", "", "([Lcom/venter/hopweb/ProjectAdapter$DataBean;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;I)V", "getDataBeanArray", "()[Lcom/venter/hopweb/ProjectAdapter$DataBean;", "[Lcom/venter/hopweb/ProjectAdapter$DataBean;", "getOnItemClickListener", "()Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;", "getOnItemLongClickListener", "getItemCount", "onBindViewHolder", "", "holder", "position", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "DataBean", "OnItemClickListener", "ViewHolder", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ProjectAdapter extends RecyclerView.Adapter<ViewHolder> {
    private final DataBean[] dataBeanArray;
    private final int itemLayout;
    private final OnItemClickListener onItemClickListener;
    private final OnItemClickListener onItemLongClickListener;

    /* JADX INFO: compiled from: ProjectAdapter.kt */
    @Metadata(d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\u0006"}, d2 = {"Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;", "", "onClick", "", "file", "Ljava/io/File;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public interface OnItemClickListener {
        void onClick(File file);
    }

    public /* synthetic */ ProjectAdapter(DataBean[] dataBeanArr, OnItemClickListener onItemClickListener, OnItemClickListener onItemClickListener2, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(dataBeanArr, onItemClickListener, onItemClickListener2, (i2 & 8) != 0 ? R.layout.project_panel : i);
    }

    public final DataBean[] getDataBeanArray() {
        return this.dataBeanArray;
    }

    public final OnItemClickListener getOnItemClickListener() {
        return this.onItemClickListener;
    }

    public final OnItemClickListener getOnItemLongClickListener() {
        return this.onItemLongClickListener;
    }

    public ProjectAdapter(DataBean[] dataBeanArray, OnItemClickListener onItemClickListener, OnItemClickListener onItemLongClickListener, int i) {
        Intrinsics.checkNotNullParameter(dataBeanArray, "dataBeanArray");
        Intrinsics.checkNotNullParameter(onItemClickListener, "onItemClickListener");
        Intrinsics.checkNotNullParameter(onItemLongClickListener, "onItemLongClickListener");
        this.dataBeanArray = dataBeanArray;
        this.onItemClickListener = onItemClickListener;
        this.onItemLongClickListener = onItemLongClickListener;
        this.itemLayout = i;
    }

    /* JADX INFO: compiled from: ProjectAdapter.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\b\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u00020\u0012X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u0014\"\u0004\b\u0015\u0010\u0016R\u001a\u0010\u0017\u001a\u00020\u0012X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u0014\"\u0004\b\u0019\u0010\u0016¨\u0006\u001a"}, d2 = {"Lcom/venter/hopweb/ProjectAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "(Landroid/view/View;)V", "iconImageView", "Landroid/widget/ImageView;", "getIconImageView", "()Landroid/widget/ImageView;", "setIconImageView", "(Landroid/widget/ImageView;)V", "rootLinearLayout", "Landroid/widget/LinearLayout;", "getRootLinearLayout", "()Landroid/widget/LinearLayout;", "setRootLinearLayout", "(Landroid/widget/LinearLayout;)V", "timeTextView", "Landroid/widget/TextView;", "getTimeTextView", "()Landroid/widget/TextView;", "setTimeTextView", "(Landroid/widget/TextView;)V", "titleTextView", "getTitleTextView", "setTitleTextView", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class ViewHolder extends RecyclerView.ViewHolder {
        private ImageView iconImageView;
        private LinearLayout rootLinearLayout;
        private TextView timeTextView;
        private TextView titleTextView;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            View viewFindViewById = itemView.findViewById(R.id.icon_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById, "itemView.findViewById(R.id.icon_view)");
            this.iconImageView = (ImageView) viewFindViewById;
            View viewFindViewById2 = itemView.findViewById(R.id.title_text_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "itemView.findViewById(R.id.title_text_view)");
            this.titleTextView = (TextView) viewFindViewById2;
            View viewFindViewById3 = itemView.findViewById(R.id.time_text_view);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "itemView.findViewById(R.id.time_text_view)");
            this.timeTextView = (TextView) viewFindViewById3;
            View viewFindViewById4 = itemView.findViewById(R.id.root_linear_layout);
            Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "itemView.findViewById(R.id.root_linear_layout)");
            this.rootLinearLayout = (LinearLayout) viewFindViewById4;
        }

        public final LinearLayout getRootLinearLayout() {
            return this.rootLinearLayout;
        }

        public final void setRootLinearLayout(LinearLayout linearLayout) {
            Intrinsics.checkNotNullParameter(linearLayout, "<set-?>");
            this.rootLinearLayout = linearLayout;
        }

        public final ImageView getIconImageView() {
            return this.iconImageView;
        }

        public final void setIconImageView(ImageView imageView) {
            Intrinsics.checkNotNullParameter(imageView, "<set-?>");
            this.iconImageView = imageView;
        }

        public final TextView getTitleTextView() {
            return this.titleTextView;
        }

        public final void setTitleTextView(TextView textView) {
            Intrinsics.checkNotNullParameter(textView, "<set-?>");
            this.titleTextView = textView;
        }

        public final TextView getTimeTextView() {
            return this.timeTextView;
        }

        public final void setTimeTextView(TextView textView) {
            Intrinsics.checkNotNullParameter(textView, "<set-?>");
            this.timeTextView = textView;
        }
    }

    /* JADX INFO: compiled from: ProjectAdapter.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\t\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0002\u0010\tR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000f¨\u0006\u0011"}, d2 = {"Lcom/venter/hopweb/ProjectAdapter$DataBean;", "", "icon", "Landroid/graphics/Bitmap;", MessageBundle.TITLE_ENTRY, "", "time", "file", "Ljava/io/File;", "(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V", "getFile", "()Ljava/io/File;", "getIcon", "()Landroid/graphics/Bitmap;", "getTime", "()Ljava/lang/String;", "getTitle", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class DataBean {
        private final File file;
        private final Bitmap icon;
        private final String time;
        private final String title;

        public DataBean(Bitmap icon, String title, String time, File file) {
            Intrinsics.checkNotNullParameter(icon, "icon");
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(time, "time");
            Intrinsics.checkNotNullParameter(file, "file");
            this.icon = icon;
            this.title = title;
            this.time = time;
            this.file = file;
        }

        public final File getFile() {
            return this.file;
        }

        public final Bitmap getIcon() {
            return this.icon;
        }

        public final String getTime() {
            return this.time;
        }

        public final String getTitle() {
            return this.title;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        View root = LayoutInflater.from(parent.getContext()).inflate(this.itemLayout, parent, false);
        Intrinsics.checkNotNullExpressionValue(root, "root");
        return new ViewHolder(root);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder holder, final int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        holder.getIconImageView().setImageBitmap(this.dataBeanArray[position].getIcon());
        holder.getTitleTextView().setText(this.dataBeanArray[position].getTitle());
        holder.getTimeTextView().setText(this.dataBeanArray[position].getTime());
        holder.getRootLinearLayout().setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ProjectAdapter$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ProjectAdapter.onBindViewHolder$lambda$0(this.f$0, position, view);
            }
        });
        holder.getRootLinearLayout().setOnLongClickListener(new View.OnLongClickListener() { // from class: com.venter.hopweb.ProjectAdapter$$ExternalSyntheticLambda1
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return ProjectAdapter.onBindViewHolder$lambda$1(this.f$0, position, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$0(ProjectAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.onItemClickListener.onClick(this$0.dataBeanArray[i].getFile());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onBindViewHolder$lambda$1(ProjectAdapter this$0, int i, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.onItemLongClickListener.onClick(this$0.dataBeanArray[i].getFile());
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.dataBeanArray.length;
    }
}
