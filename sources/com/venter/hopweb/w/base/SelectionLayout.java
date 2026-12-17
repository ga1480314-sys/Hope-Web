package com.venter.hopweb.w.base;

import android.content.Context;
import android.view.View;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.google.android.material.card.MaterialCardView;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import org.eclipse.jgit.lib.ConfigConstants;

/* JADX INFO: compiled from: SelectionLayout.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\b\u0007\u0018\u00002\u00020\u0001:\u0002\u001a\u001bB1\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000e\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\n¢\u0006\u0002\u0010\u000bB/\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\n¢\u0006\u0002\u0010\u000eB\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u000f\u001a\u00020\b¢\u0006\u0002\u0010\u0010J\u0006\u0010\u0015\u001a\u00020\rJ\u0006\u0010\u0016\u001a\u00020\u0017J\u000e\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\rR\u0018\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005X\u0082.¢\u0006\u0004\n\u0002\u0010\u0011R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00140\u0013X\u0082.¢\u0006\u0002\n\u0000¨\u0006\u001c"}, d2 = {"Lcom/venter/hopweb/w/base/SelectionLayout;", "Landroid/widget/LinearLayout;", d.R, "Landroid/content/Context;", "arr", "", "", "onSelectRunnable", "Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;", "isAutoSplitLines", "", "(Landroid/content/Context;[Ljava/lang/String;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;Z)V", "idArr", "", "(Landroid/content/Context;[Ljava/lang/Integer;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;Z)V", "onSelectedListener", "(Landroid/content/Context;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;)V", "[Ljava/lang/String;", "selectItemList", "", "Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;", "getSelectionIndex", ConfigConstants.CONFIG_INIT_SECTION, "", "setSelection", "wid", "OnSelectedListener", "SelectItem", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class SelectionLayout extends LinearLayout {
    private String[] arr;
    private boolean isAutoSplitLines;
    private final OnSelectedListener onSelectedListener;
    private List<SelectItem> selectItemList;

    /* JADX INFO: compiled from: SelectionLayout.kt */
    @Metadata(d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0000\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\u0006"}, d2 = {"Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;", "", "onSelect", "", "wid", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public interface OnSelectedListener {
        void onSelect(int wid);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SelectionLayout(Context context, OnSelectedListener onSelectedListener) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(onSelectedListener, "onSelectedListener");
        this.onSelectedListener = onSelectedListener;
    }

    public /* synthetic */ SelectionLayout(Context context, String[] strArr, OnSelectedListener onSelectedListener, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, strArr, onSelectedListener, (i & 8) != 0 ? false : z);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public SelectionLayout(Context context, String[] arr, OnSelectedListener onSelectRunnable, boolean z) {
        this(context, onSelectRunnable);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(arr, "arr");
        Intrinsics.checkNotNullParameter(onSelectRunnable, "onSelectRunnable");
        this.isAutoSplitLines = z;
        this.arr = arr;
        init();
    }

    public /* synthetic */ SelectionLayout(Context context, Integer[] numArr, OnSelectedListener onSelectedListener, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, numArr, onSelectedListener, (i & 8) != 0 ? false : z);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public SelectionLayout(Context context, Integer[] idArr, OnSelectedListener onSelectRunnable, boolean z) {
        this(context, onSelectRunnable);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(idArr, "idArr");
        Intrinsics.checkNotNullParameter(onSelectRunnable, "onSelectRunnable");
        this.isAutoSplitLines = z;
        this.arr = new String[idArr.length];
        int length = idArr.length;
        int i = 0;
        int i2 = 0;
        while (i < length) {
            int iIntValue = idArr[i].intValue();
            String[] strArr = this.arr;
            if (strArr == null) {
                Intrinsics.throwUninitializedPropertyAccessException("arr");
                strArr = null;
            }
            strArr[i2] = context.getString(iIntValue);
            i++;
            i2++;
        }
        init();
    }

    public final void init() {
        LinearLayout linearLayout;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        setLayoutParams(layoutParams);
        if (this.isAutoSplitLines) {
            linearLayout = new AutoLinefeedLayout(getContext());
            linearLayout.setLayoutParams(layoutParams);
            addView(linearLayout);
        } else {
            HorizontalScrollView horizontalScrollView = new HorizontalScrollView(getContext());
            horizontalScrollView.setLayoutParams(layoutParams);
            horizontalScrollView.setFillViewport(true);
            addView(horizontalScrollView);
            RelativeLayout relativeLayout = new RelativeLayout(getContext());
            relativeLayout.setLayoutParams(layoutParams);
            horizontalScrollView.addView(relativeLayout);
            linearLayout = new LinearLayout(getContext());
            LinearLayout linearLayout2 = linearLayout;
            linearLayout2.setLayoutParams(layoutParams);
            linearLayout2.setOrientation(0);
            relativeLayout.addView(linearLayout);
            linearLayout2.setGravity(8388627);
        }
        this.selectItemList = new ArrayList();
        String[] strArr = this.arr;
        if (strArr == null) {
            Intrinsics.throwUninitializedPropertyAccessException("arr");
            strArr = null;
        }
        int length = strArr.length;
        for (int i = 0; i < length; i++) {
            String str = strArr[i];
            LinearLayout linearLayout3 = new LinearLayout(getContext());
            LinearLayout linearLayout4 = linearLayout3;
            int iDp2px = Utils.dp2px(getContext(), 5.0f);
            linearLayout4.setPadding(iDp2px, iDp2px, iDp2px, iDp2px);
            Context context = getContext();
            Intrinsics.checkNotNullExpressionValue(context, "context");
            Intrinsics.checkNotNull(str);
            SelectItem selectItem = new SelectItem(context, str);
            selectItem.setWid(i);
            selectItem.unselect();
            selectItem.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.w.base.SelectionLayout$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SelectionLayout.init$lambda$1(this.f$0, view);
                }
            });
            linearLayout3.addView(selectItem);
            linearLayout.addView(linearLayout4);
            List<SelectItem> list = this.selectItemList;
            if (list == null) {
                Intrinsics.throwUninitializedPropertyAccessException("selectItemList");
                list = null;
            }
            list.add(selectItem);
        }
        setSelection(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void init$lambda$1(SelectionLayout this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNull(view, "null cannot be cast to non-null type com.venter.hopweb.w.base.SelectionLayout.SelectItem");
        this$0.setSelection(((SelectItem) view).getWid());
    }

    public final int getSelectionIndex() {
        List<SelectItem> list = this.selectItemList;
        if (list == null) {
            Intrinsics.throwUninitializedPropertyAccessException("selectItemList");
            list = null;
        }
        for (SelectItem selectItem : list) {
            if (selectItem.getSelectionState()) {
                return selectItem.getWid();
            }
        }
        return -1;
    }

    public final void setSelection(int wid) {
        List<SelectItem> list = this.selectItemList;
        List<SelectItem> list2 = null;
        if (list == null) {
            Intrinsics.throwUninitializedPropertyAccessException("selectItemList");
            list = null;
        }
        Iterator<SelectItem> it = list.iterator();
        while (it.hasNext()) {
            it.next().unselect();
        }
        List<SelectItem> list3 = this.selectItemList;
        if (list3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("selectItemList");
        } else {
            list2 = list3;
        }
        list2.get(wid).select();
        this.onSelectedListener.onSelect(wid);
    }

    /* JADX INFO: compiled from: SelectionLayout.kt */
    @Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u0006\u0010\u0019\u001a\u00020\u001aJ\u0006\u0010\u001b\u001a\u00020\u001aR\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\fR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u0014X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018¨\u0006\u001c"}, d2 = {"Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;", "Lcom/google/android/material/card/MaterialCardView;", d.R, "Landroid/content/Context;", "text", "", "(Landroid/content/Context;Ljava/lang/String;)V", "selectionState", "", "getSelectionState", "()Z", "setSelectionState", "(Z)V", "textView", "Landroid/widget/TextView;", "getTextView", "()Landroid/widget/TextView;", "setTextView", "(Landroid/widget/TextView;)V", "wid", "", "getWid", "()I", "setWid", "(I)V", "select", "", "unselect", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class SelectItem extends MaterialCardView {
        private boolean selectionState;
        private TextView textView;
        private int wid;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public SelectItem(Context context, String text) {
            super(context);
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(text, "text");
            setStrokeColor(ContextCompat.getColor(context, R.color.ripple_ash));
            setStrokeWidth(Utils.dp2px(context, 2.0f));
            setRadius(Utils.dp2px(context, 20.0f));
            setClickable(true);
            setFocusable(true);
            setCardElevation(0.0f);
            setCardBackgroundColor(ContextCompat.getColor(context, R.color.activityBackground));
            setContentPadding(Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f));
            TextView textView = new TextView(context);
            this.textView = textView;
            textView.setTextSize(13.0f);
            this.textView.setTextColor(ContextCompat.getColor(context, R.color.ripple_ash));
            this.textView.setText(text);
            addView(this.textView);
        }

        public final TextView getTextView() {
            return this.textView;
        }

        public final void setTextView(TextView textView) {
            Intrinsics.checkNotNullParameter(textView, "<set-?>");
            this.textView = textView;
        }

        public final boolean getSelectionState() {
            return this.selectionState;
        }

        public final void setSelectionState(boolean z) {
            this.selectionState = z;
        }

        public final int getWid() {
            return this.wid;
        }

        public final void setWid(int i) {
            this.wid = i;
        }

        public final void select() {
            setClickable(false);
            this.textView.setTextColor(-1);
            setCardBackgroundColor(ContextCompat.getColor(getContext(), R.color.colorPrimary));
            setStrokeColor(ContextCompat.getColor(getContext(), R.color.colorPrimary));
            this.selectionState = true;
        }

        public final void unselect() {
            setClickable(true);
            this.textView.setTextColor(ContextCompat.getColor(getContext(), R.color.ripple_ash));
            setCardBackgroundColor(ContextCompat.getColor(getContext(), R.color.activityBackground));
            setStrokeColor(ContextCompat.getColor(getContext(), R.color.ripple_ash));
            this.selectionState = false;
        }
    }
}
