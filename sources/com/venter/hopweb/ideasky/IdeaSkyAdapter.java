package com.venter.hopweb.ideasky;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.recyclerview.widget.RecyclerView;
import com.google.gson.JsonArray;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.IdeaSkyDetailActivity;
import com.venter.hopweb.R;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: IdeaSkyAdapter.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\t\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u001cB-\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0006\u0010\t\u001a\u00020\b\u0012\u0006\u0010\n\u001a\u00020\u000b¢\u0006\u0002\u0010\fJ\b\u0010\u0013\u001a\u00020\bH\u0016J\u0018\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u0010\u0017\u001a\u00020\bH\u0016J\u0018\u0010\u0018\u001a\u00020\u00022\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\bH\u0016R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u0011R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010¨\u0006\u001d"}, d2 = {"Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;", "activity", "Landroid/app/Activity;", "ridJsonArray", "Lcom/google/gson/JsonArray;", "width", "", "height", "isGlobal", "", "(Landroid/app/Activity;Lcom/google/gson/JsonArray;IIZ)V", "getActivity", "()Landroid/app/Activity;", "getHeight", "()I", "()Z", "getWidth", "getItemCount", "onBindViewHolder", "", "holder", "position", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "ViewHolder", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class IdeaSkyAdapter extends RecyclerView.Adapter<ViewHolder> {
    private final Activity activity;
    private final int height;
    private final boolean isGlobal;
    private final JsonArray ridJsonArray;
    private final int width;

    public final Activity getActivity() {
        return this.activity;
    }

    public final int getWidth() {
        return this.width;
    }

    public final int getHeight() {
        return this.height;
    }

    /* JADX INFO: renamed from: isGlobal, reason: from getter */
    public final boolean getIsGlobal() {
        return this.isGlobal;
    }

    public IdeaSkyAdapter(Activity activity, JsonArray ridJsonArray, int i, int i2, boolean z) {
        Intrinsics.checkNotNullParameter(activity, "activity");
        Intrinsics.checkNotNullParameter(ridJsonArray, "ridJsonArray");
        this.activity = activity;
        this.ridJsonArray = ridJsonArray;
        this.width = i;
        this.height = i2;
        this.isGlobal = z;
    }

    /* JADX INFO: compiled from: IdeaSkyAdapter.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\n\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007¢\u0006\u0002\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\r¨\u0006\u0011"}, d2 = {"Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", d.R, "Landroid/content/Context;", "view", "Landroid/view/View;", "width", "", "height", "(Landroid/content/Context;Landroid/view/View;II)V", "getContext", "()Landroid/content/Context;", "getHeight", "()I", "getView", "()Landroid/view/View;", "getWidth", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class ViewHolder extends RecyclerView.ViewHolder {
        private final Context context;
        private final int height;
        private final View view;
        private final int width;

        public final Context getContext() {
            return this.context;
        }

        public final View getView() {
            return this.view;
        }

        public final int getWidth() {
            return this.width;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(Context context, View view, int i, int i2) {
            super(view);
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(view, "view");
            this.context = context;
            this.view = view;
            this.width = i;
            this.height = i2;
            ((LinearLayout) view.findViewById(R.id.container_layout)).setLayoutParams(new LinearLayout.LayoutParams(i, i2));
        }

        public final int getHeight() {
            return this.height;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        Context context = parent.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "parent.context");
        View viewInflate = LayoutInflater.from(parent.getContext()).inflate(R.layout.idea_sky_item, parent, false);
        Intrinsics.checkNotNullExpressionValue(viewInflate, "from(parent.context)\n   …ea_sky_item,parent,false)");
        return new ViewHolder(context, viewInflate, this.width, this.height);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(final ViewHolder holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        final IdeaCard ideaCard = new IdeaCard(holder.getContext());
        ideaCard.setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
        ((LinearLayout) holder.getView().findViewById(R.id.container_layout)).removeAllViews();
        ((LinearLayout) holder.getView().findViewById(R.id.container_layout)).addView(ideaCard);
        final int asInt = this.ridJsonArray.get(position).getAsInt();
        new Thread(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyAdapter$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyAdapter.onBindViewHolder$lambda$2(asInt, this, ideaCard, holder);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$2(final int i, final IdeaSkyAdapter this$0, final IdeaCard ideaCard, final ViewHolder holder) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(ideaCard, "$ideaCard");
        Intrinsics.checkNotNullParameter(holder, "$holder");
        try {
            final ShortInfModel itemShortInf = ServerHelper.INSTANCE.getItemShortInf(i);
            this$0.activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyAdapter$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyAdapter.onBindViewHolder$lambda$2$lambda$1(ideaCard, i, this$0, itemShortInf, holder);
                }
            });
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$2$lambda$1(IdeaCard ideaCard, final int i, IdeaSkyAdapter this$0, ShortInfModel shortInfModel, final ViewHolder holder) {
        Intrinsics.checkNotNullParameter(ideaCard, "$ideaCard");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(shortInfModel, "$shortInfModel");
        Intrinsics.checkNotNullParameter(holder, "$holder");
        ideaCard.init(ServerHelper.INSTANCE.getPosterUrl(i, this$0.isGlobal), shortInfModel.getTitle(), shortInfModel.getDescription(), i);
        ideaCard.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ideasky.IdeaSkyAdapter$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyAdapter.onBindViewHolder$lambda$2$lambda$1$lambda$0(holder, i, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$2$lambda$1$lambda$0(ViewHolder holder, int i, View view) {
        Intrinsics.checkNotNullParameter(holder, "$holder");
        Intent intent = new Intent(holder.getContext(), (Class<?>) IdeaSkyDetailActivity.class);
        intent.putExtra("rid", i);
        holder.getContext().startActivity(intent);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.ridJsonArray.size();
    }
}
