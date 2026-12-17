package com.venter.hopweb.ideasky;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.LayoutInflater;
import androidx.core.content.ContextCompat;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.target.SimpleTarget;
import com.bumptech.glide.request.transition.Transition;
import com.google.android.material.card.MaterialCardView;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.R;
import com.venter.hopweb.databinding.IdeaCardBinding;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.bouncycastle.i18n.MessageBundle;
import org.eclipse.jgit.lib.ConfigConstants;

/* JADX INFO: compiled from: IdeaCard.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\b\u0007\u0018\u00002\u00020\u0001B/\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0002\u0010\nB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u000bJ&\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00052\u0006\u0010\b\u001a\u00020\tR\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\b\u001a\u00020\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011¨\u0006\u0014"}, d2 = {"Lcom/venter/hopweb/ideasky/IdeaCard;", "Lcom/google/android/material/card/MaterialCardView;", d.R, "Landroid/content/Context;", "posterUrl", "", MessageBundle.TITLE_ENTRY, "description", "rid", "", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V", "(Landroid/content/Context;)V", "binding", "Lcom/venter/hopweb/databinding/IdeaCardBinding;", "getRid", "()I", "setRid", "(I)V", ConfigConstants.CONFIG_INIT_SECTION, "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class IdeaCard extends MaterialCardView {
    private final IdeaCardBinding binding;
    private int rid;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public IdeaCard(Context context) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        IdeaCardBinding ideaCardBindingInflate = IdeaCardBinding.inflate(LayoutInflater.from(context), this, false);
        Intrinsics.checkNotNullExpressionValue(ideaCardBindingInflate, "inflate(LayoutInflater.f…ext),this,\n        false)");
        this.binding = ideaCardBindingInflate;
        this.rid = -1;
        setStrokeColor(ContextCompat.getColor(context, R.color.sub_theme_color));
        setStrokeWidth(Utils.dp2px(context, 1.0f));
        setRadius(Utils.dp2px(context, 20.0f));
        setClickable(true);
        setFocusable(true);
        setCardElevation(0.0f);
        setCardBackgroundColor(ContextCompat.getColor(context, R.color.activityBackground));
        addView(ideaCardBindingInflate.getRoot());
    }

    public final int getRid() {
        return this.rid;
    }

    public final void setRid(int i) {
        this.rid = i;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public IdeaCard(Context context, String posterUrl, String title, String description, int i) {
        this(context);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(posterUrl, "posterUrl");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(description, "description");
        init(posterUrl, title, description, i);
    }

    public final void init(final String posterUrl, String title, String description, int rid) {
        Intrinsics.checkNotNullParameter(posterUrl, "posterUrl");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(description, "description");
        this.rid = rid;
        this.binding.titleTextView.setText(title);
        this.binding.descriptionTextView.setText(description);
        this.binding.view.setVisibility(0);
        this.binding.infLayout.setVisibility(0);
        if (Vers.ideaSkyDownloadMap != null && Vers.ideaSkyDownloadMap.containsKey(Integer.valueOf(rid))) {
            this.binding.downloadTextView.setText(String.valueOf(Vers.ideaSkyDownloadMap.get(Integer.valueOf(rid))));
            this.binding.downloadLayout.setVisibility(0);
        }
        this.binding.imageView.post(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaCard$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                IdeaCard.init$lambda$0(this.f$0, posterUrl);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void init$lambda$0(final IdeaCard this$0, String posterUrl) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(posterUrl, "$posterUrl");
        try {
            Glide.with(this$0.getContext()).load(posterUrl).override(this$0.binding.imageView.getWidth(), this$0.binding.imageView.getHeight()).into(new SimpleTarget<Drawable>() { // from class: com.venter.hopweb.ideasky.IdeaCard$init$1$1
                @Override // com.bumptech.glide.request.target.Target
                public /* bridge */ /* synthetic */ void onResourceReady(Object obj, Transition transition) {
                    onResourceReady((Drawable) obj, (Transition<? super Drawable>) transition);
                }

                public void onResourceReady(Drawable resource, Transition<? super Drawable> transition) {
                    Intrinsics.checkNotNullParameter(resource, "resource");
                    this.this$0.binding.imageView.setImageDrawable(resource);
                    this.this$0.binding.imageView.setVisibility(0);
                    this.this$0.binding.loadingLayout.setVisibility(8);
                }
            });
        } catch (Exception unused) {
        }
    }
}
