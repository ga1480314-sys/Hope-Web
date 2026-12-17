package com.venter.hopweb.w;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.LinearLayout;
import androidx.core.content.ContextCompat;
import com.google.android.material.card.MaterialCardViewHelper;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.R;
import com.venter.hopweb.databinding.BottomSwitcherBinding;
import com.venter.hopweb.u.Utils;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: BottomSwitcher.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u0006\u0010\f\u001a\u00020\rJ\u0006\u0010\u000e\u001a\u00020\rJ\u000e\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u0011R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0012"}, d2 = {"Lcom/venter/hopweb/w/BottomSwitcher;", "Landroid/widget/LinearLayout;", d.R, "Landroid/content/Context;", "attrs", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "binding", "Lcom/venter/hopweb/databinding/BottomSwitcherBinding;", "drawable", "Landroid/graphics/drawable/Drawable;", "drawableTinted", "active", "", "inactive", "setIsClickable", "canClick", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class BottomSwitcher extends LinearLayout {
    private final BottomSwitcherBinding binding;
    private Drawable drawable;
    private Drawable drawableTinted;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public BottomSwitcher(Context context, AttributeSet attrs) {
        super(context, attrs);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(attrs, "attrs");
        BottomSwitcherBinding bottomSwitcherBindingInflate = BottomSwitcherBinding.inflate(LayoutInflater.from(context), this, true);
        Intrinsics.checkNotNullExpressionValue(bottomSwitcherBindingInflate, "inflate(LayoutInflater.from(context),this,true)");
        this.binding = bottomSwitcherBindingInflate;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attrs, R.styleable.BottomSwitcher);
        Intrinsics.checkNotNullExpressionValue(typedArrayObtainStyledAttributes, "context.obtainStyledAttr…styleable.BottomSwitcher)");
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(0);
        Intrinsics.checkNotNull(drawable);
        this.drawableTinted = drawable;
        drawable.mutate();
        this.drawableTinted.setTint(ContextCompat.getColor(context, R.color.activityForeground));
        BitmapDrawable bitmapDrawableFromVectorDrawable = Utils.getBitmapDrawableFromVectorDrawable(context, this.drawableTinted);
        Intrinsics.checkNotNullExpressionValue(bitmapDrawableFromVectorDrawable, "getBitmapDrawableFromVec…e(context,drawableTinted)");
        this.drawableTinted = bitmapDrawableFromVectorDrawable;
        Drawable drawable2 = typedArrayObtainStyledAttributes.getDrawable(0);
        Intrinsics.checkNotNull(drawable2);
        BitmapDrawable bitmapDrawableFromVectorDrawable2 = Utils.getBitmapDrawableFromVectorDrawable(context, drawable2);
        Intrinsics.checkNotNullExpressionValue(bitmapDrawableFromVectorDrawable2, "getBitmapDrawableFromVec…e.BottomSwitcher_icon)!!)");
        BitmapDrawable bitmapDrawable = bitmapDrawableFromVectorDrawable2;
        this.drawable = bitmapDrawable;
        bitmapDrawable.mutate();
        bottomSwitcherBindingInflate.imageView.setImageDrawable(this.drawableTinted);
        bottomSwitcherBindingInflate.textView.setText(typedArrayObtainStyledAttributes.getString(1));
        typedArrayObtainStyledAttributes.recycle();
        setIsClickable(true);
    }

    public final void setIsClickable(boolean canClick) {
        setClickable(canClick);
        setFocusable(canClick);
    }

    public final void active() {
        this.binding.imageView.setImageDrawable(Utils.getTransitionDrawable(this.drawableTinted, this.drawable, MaterialCardViewHelper.DEFAULT_FADE_ANIM_DURATION));
        setIsClickable(false);
    }

    public final void inactive() {
        this.binding.imageView.setImageDrawable(Utils.getTransitionDrawable(this.drawable, this.drawableTinted, MaterialCardViewHelper.DEFAULT_FADE_ANIM_DURATION));
        setIsClickable(true);
    }
}
