package com.venter.hopweb;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.view.Menu;
import android.view.MenuItem;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.content.ContextCompat;
import androidx.recyclerview.widget.GridLayoutManager;
import com.google.android.material.tabs.TabLayout;
import com.google.gson.JsonArray;
import com.venter.hopweb.databinding.IdeaSkyItemsActivityBinding;
import com.venter.hopweb.ideasky.IdeaSkyAdapter;
import com.venter.hopweb.ideasky.ServerHelper;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.base.ComplementTextLayout;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: IdeaSkyItemsActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0006\u0010\u0012\u001a\u00020\u0013J\u0006\u0010\u0014\u001a\u00020\u0013J\u0006\u0010\u0015\u001a\u00020\u0013J\u0012\u0010\u0016\u001a\u00020\u00132\b\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u0014J\u0012\u0010\u0019\u001a\u00020\u001a2\b\u0010\u001b\u001a\u0004\u0018\u00010\rH\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010\f\u001a\u0004\u0018\u00010\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011¨\u0006\u001c"}, d2 = {"Lcom/venter/hopweb/IdeaSkyItemsActivity;", "Lcom/venter/hopweb/BaseActivity;", "()V", "binding", "Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;)V", "cardHeight", "", "cardWidth", "optionsMenu", "Landroid/view/Menu;", "getOptionsMenu", "()Landroid/view/Menu;", "setOptionsMenu", "(Landroid/view/Menu;)V", "loadGlobalItems", "", "loadHotItems", "loadNewItems", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onCreateOptionsMenu", "", "menu", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class IdeaSkyItemsActivity extends BaseActivity {
    public IdeaSkyItemsActivityBinding binding;
    private int cardHeight;
    private int cardWidth;
    private Menu optionsMenu;

    public final IdeaSkyItemsActivityBinding getBinding() {
        IdeaSkyItemsActivityBinding ideaSkyItemsActivityBinding = this.binding;
        if (ideaSkyItemsActivityBinding != null) {
            return ideaSkyItemsActivityBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(IdeaSkyItemsActivityBinding ideaSkyItemsActivityBinding) {
        Intrinsics.checkNotNullParameter(ideaSkyItemsActivityBinding, "<set-?>");
        this.binding = ideaSkyItemsActivityBinding;
    }

    public final Menu getOptionsMenu() {
        return this.optionsMenu;
    }

    public final void setOptionsMenu(Menu menu) {
        this.optionsMenu = menu;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        IdeaSkyItemsActivityBinding ideaSkyItemsActivityBindingInflate = IdeaSkyItemsActivityBinding.inflate(getLayoutInflater());
        Intrinsics.checkNotNullExpressionValue(ideaSkyItemsActivityBindingInflate, "inflate(layoutInflater)");
        setBinding(ideaSkyItemsActivityBindingInflate);
        setContentView(getBinding().getRoot());
        setSupportActionBar(getBinding().toolbar);
        getBinding().toolbar.setPadding(0, this.statusBarHeight, 0, 0);
        setTitle((CharSequence) null);
        TabLayout.Tab tag = getBinding().tabLayout.newTab().setText(R.string.hot).setTag("HOT");
        Intrinsics.checkNotNullExpressionValue(tag, "binding.tabLayout.newTab…string.hot).setTag(\"HOT\")");
        TabLayout.Tab tag2 = getBinding().tabLayout.newTab().setText(R.string.new_).setTag("NEW");
        Intrinsics.checkNotNullExpressionValue(tag2, "binding.tabLayout.newTab…tring.new_).setTag(\"NEW\")");
        TabLayout.Tab tag3 = getBinding().tabLayout.newTab().setText(R.string.global_).setTag("GLOBAL");
        Intrinsics.checkNotNullExpressionValue(tag3, "binding.tabLayout.newTab…global_).setTag(\"GLOBAL\")");
        if (!Vers.isGlobal) {
            getBinding().tabLayout.addTab(tag2, 0, true);
            getBinding().tabLayout.addTab(tag, 1, false);
            getBinding().tabLayout.addTab(tag3, 2, false);
        } else {
            getBinding().tabLayout.setVisibility(8);
        }
        ServerHelper.INSTANCE.applyDownloadMap(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyItemsActivity.onCreate$lambda$1(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$1(final IdeaSkyItemsActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().relativeLayout.post(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyItemsActivity.onCreate$lambda$1$lambda$0(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$1$lambda$0(final IdeaSkyItemsActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.cardWidth = this$0.getBinding().relativeLayout.getWidth();
        this$0.cardHeight = this$0.getBinding().relativeLayout.getHeight();
        IdeaSkyItemsActivity ideaSkyItemsActivity = this$0;
        if (Utils.isScreenPotrait(ideaSkyItemsActivity)) {
            this$0.getBinding().recycleView.setLayoutManager(new GridLayoutManager(ideaSkyItemsActivity, 2));
            int iDp2px = (this$0.cardWidth / 2) - Utils.dp2px(ideaSkyItemsActivity, 20.0f);
            this$0.cardWidth = iDp2px;
            this$0.cardHeight = iDp2px * 2;
        } else {
            this$0.getBinding().recycleView.setLayoutManager(new GridLayoutManager((Context) ideaSkyItemsActivity, 2, 0, false));
            int iDp2px2 = (this$0.cardHeight / 2) - Utils.dp2px(ideaSkyItemsActivity, 20.0f);
            this$0.cardHeight = iDp2px2;
            this$0.cardWidth = iDp2px2 / 2;
        }
        if (Vers.isGlobal) {
            this$0.loadGlobalItems();
        } else {
            this$0.loadNewItems();
            this$0.getBinding().tabLayout.addOnTabSelectedListener(new TabLayout.OnTabSelectedListener() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$onCreate$1$1$1
                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabReselected(TabLayout.Tab tab) {
                }

                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabUnselected(TabLayout.Tab tab) {
                }

                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabSelected(TabLayout.Tab tab) {
                    Intrinsics.checkNotNull(tab);
                    Object tag = tab.getTag();
                    if (Intrinsics.areEqual(tag, "HOT")) {
                        this.this$0.loadHotItems();
                    } else if (Intrinsics.areEqual(tag, "NEW")) {
                        this.this$0.loadNewItems();
                    } else if (Intrinsics.areEqual(tag, "GLOBAL")) {
                        this.this$0.loadGlobalItems();
                    }
                }
            });
        }
    }

    public final void loadNewItems() {
        MenuItem menuItemFindItem;
        Menu menu = this.optionsMenu;
        if (menu != null && (menuItemFindItem = menu.findItem(0)) != null) {
            menuItemFindItem.setVisible(false);
        }
        getBinding().progressBar.setVisibility(0);
        getBinding().recycleView.setVisibility(8);
        getBinding().accidentLayout.setVisibility(8);
        getBinding().tabLayout.setVisibility(8);
        new Thread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyItemsActivity.loadNewItems$lambda$4(this.f$0);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadNewItems$lambda$4(final IdeaSkyItemsActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            final JsonArray allItemsJsonArray = ServerHelper.INSTANCE.getAllItemsJsonArray(false);
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyItemsActivity.loadNewItems$lambda$4$lambda$2(this.f$0, allItemsJsonArray);
                }
            });
        } catch (Exception unused) {
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyItemsActivity.loadNewItems$lambda$4$lambda$3(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadNewItems$lambda$4$lambda$2(IdeaSkyItemsActivity this$0, JsonArray itemsJsonArray) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(itemsJsonArray, "$itemsJsonArray");
        this$0.getBinding().recycleView.setAdapter(new IdeaSkyAdapter(this$0, itemsJsonArray, this$0.cardWidth, this$0.cardHeight, false));
        this$0.getBinding().progressBar.setVisibility(8);
        this$0.getBinding().recycleView.setVisibility(0);
        this$0.getBinding().tabLayout.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadNewItems$lambda$4$lambda$3(IdeaSkyItemsActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().progressBar.setVisibility(8);
        this$0.getBinding().recycleView.setVisibility(8);
        this$0.getBinding().accidentLayout.setVisibility(0);
        this$0.getBinding().tabLayout.setVisibility(0);
    }

    public final void loadGlobalItems() {
        MenuItem menuItemFindItem;
        MenuItem menuItemFindItem2;
        if (Vers.isGlobal) {
            Menu menu = this.optionsMenu;
            if (menu != null && (menuItemFindItem2 = menu.findItem(0)) != null) {
                menuItemFindItem2.setVisible(false);
            }
        } else {
            Menu menu2 = this.optionsMenu;
            if (menu2 != null && (menuItemFindItem = menu2.findItem(0)) != null) {
                menuItemFindItem.setVisible(true);
            }
        }
        getBinding().progressBar.setVisibility(0);
        getBinding().recycleView.setVisibility(8);
        getBinding().accidentLayout.setVisibility(8);
        getBinding().tabLayout.setVisibility(8);
        new Thread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyItemsActivity.loadGlobalItems$lambda$7(this.f$0);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadGlobalItems$lambda$7(final IdeaSkyItemsActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            final JsonArray allItemsJsonArray = ServerHelper.INSTANCE.getAllItemsJsonArray(true);
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyItemsActivity.loadGlobalItems$lambda$7$lambda$5(this.f$0, allItemsJsonArray);
                }
            });
        } catch (Exception unused) {
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyItemsActivity.loadGlobalItems$lambda$7$lambda$6(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadGlobalItems$lambda$7$lambda$5(IdeaSkyItemsActivity this$0, JsonArray itemsJsonArray) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(itemsJsonArray, "$itemsJsonArray");
        this$0.getBinding().recycleView.setAdapter(new IdeaSkyAdapter(this$0, itemsJsonArray, this$0.cardWidth, this$0.cardHeight, true));
        this$0.getBinding().progressBar.setVisibility(8);
        this$0.getBinding().recycleView.setVisibility(0);
        if (Vers.isGlobal) {
            return;
        }
        this$0.getBinding().tabLayout.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadGlobalItems$lambda$7$lambda$6(IdeaSkyItemsActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().progressBar.setVisibility(8);
        this$0.getBinding().recycleView.setVisibility(8);
        this$0.getBinding().accidentLayout.setVisibility(0);
        if (Vers.isGlobal) {
            return;
        }
        this$0.getBinding().tabLayout.setVisibility(0);
    }

    public final void loadHotItems() {
        MenuItem menuItemFindItem;
        Menu menu = this.optionsMenu;
        if (menu != null && (menuItemFindItem = menu.findItem(0)) != null) {
            menuItemFindItem.setVisible(false);
        }
        getBinding().progressBar.setVisibility(0);
        getBinding().recycleView.setVisibility(8);
        getBinding().accidentLayout.setVisibility(8);
        getBinding().tabLayout.setVisibility(8);
        new Thread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyItemsActivity.loadHotItems$lambda$11(this.f$0);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadHotItems$lambda$11(final IdeaSkyItemsActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            final JsonArray jsonArray = new JsonArray();
            if (Vers.ideaSkyDownloadSortArray == null) {
                throw new Exception();
            }
            int[] ideaSkyDownloadSortArray = Vers.ideaSkyDownloadSortArray;
            Intrinsics.checkNotNullExpressionValue(ideaSkyDownloadSortArray, "ideaSkyDownloadSortArray");
            for (int i : ideaSkyDownloadSortArray) {
                jsonArray.add(Integer.valueOf(i));
            }
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyItemsActivity.loadHotItems$lambda$11$lambda$9(this.f$0, jsonArray);
                }
            });
        } catch (Exception unused) {
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyItemsActivity.loadHotItems$lambda$11$lambda$10(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadHotItems$lambda$11$lambda$9(IdeaSkyItemsActivity this$0, JsonArray itemsJsonArray) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(itemsJsonArray, "$itemsJsonArray");
        this$0.getBinding().recycleView.setAdapter(new IdeaSkyAdapter(this$0, itemsJsonArray, this$0.cardWidth, this$0.cardHeight, false));
        this$0.getBinding().progressBar.setVisibility(8);
        this$0.getBinding().recycleView.setVisibility(0);
        this$0.getBinding().tabLayout.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadHotItems$lambda$11$lambda$10(IdeaSkyItemsActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().progressBar.setVisibility(8);
        this$0.getBinding().recycleView.setVisibility(8);
        this$0.getBinding().accidentLayout.setVisibility(0);
        this$0.getBinding().tabLayout.setVisibility(0);
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        this.optionsMenu = menu;
        Intrinsics.checkNotNull(menu);
        MenuItem menuItemAdd = menu.add(0, 0, 0, R.string.information);
        MenuItem menuItemAdd2 = menu.add(0, 1, 1, R.string.find);
        IdeaSkyItemsActivity ideaSkyItemsActivity = this;
        Drawable drawable = AppCompatResources.getDrawable(ideaSkyItemsActivity, R.drawable.search);
        Intrinsics.checkNotNull(drawable);
        drawable.mutate();
        drawable.setTint(ContextCompat.getColor(ideaSkyItemsActivity, R.color.activityForeground));
        menuItemAdd2.setIcon(drawable);
        menuItemAdd2.setShowAsAction(1);
        menuItemAdd2.setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda9
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return IdeaSkyItemsActivity.onCreateOptionsMenu$lambda$13(this.f$0, menuItem);
            }
        });
        Drawable drawable2 = AppCompatResources.getDrawable(ideaSkyItemsActivity, R.drawable.info_outline);
        Intrinsics.checkNotNull(drawable2);
        drawable2.mutate();
        drawable2.setTint(ContextCompat.getColor(ideaSkyItemsActivity, R.color.activityForeground));
        menuItemAdd.setIcon(drawable2);
        menuItemAdd.setShowAsAction(1);
        menuItemAdd.setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda10
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return IdeaSkyItemsActivity.onCreateOptionsMenu$lambda$14(this.f$0, menuItem);
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onCreateOptionsMenu$lambda$13(final IdeaSkyItemsActivity this$0, MenuItem it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(it, "it");
        IdeaSkyItemsActivity ideaSkyItemsActivity = this$0;
        String string = this$0.getString(R.string.input_rid_to_find);
        Intrinsics.checkNotNullExpressionValue(string, "getString(R.string.input_rid_to_find)");
        final ComplementTextLayout complementTextLayout = new ComplementTextLayout(ideaSkyItemsActivity, string, "IDEA-", null, 8, null);
        complementTextLayout.getEditText().setInputType(2);
        Dl dl = new Dl(ideaSkyItemsActivity);
        dl.builder.setTitle(R.string.find).setView(complementTextLayout).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                IdeaSkyItemsActivity.onCreateOptionsMenu$lambda$13$lambda$12(complementTextLayout, this$0, dialogInterface, i);
            }
        });
        dl.show();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateOptionsMenu$lambda$13$lambda$12(ComplementTextLayout complementTextLayout, IdeaSkyItemsActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(complementTextLayout, "$complementTextLayout");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (Intrinsics.areEqual(StringsKt.trim((CharSequence) complementTextLayout.getText()).toString(), "")) {
            return;
        }
        Intent intent = new Intent(this$0, (Class<?>) IdeaSkyDetailActivity.class);
        intent.putExtra("rid", Integer.parseInt(complementTextLayout.getText()));
        this$0.startActivity(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onCreateOptionsMenu$lambda$14(IdeaSkyItemsActivity this$0, MenuItem it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(it, "it");
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.about_ideasky_global).setMessage(R.string.about_ideasky_global_des).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
        return true;
    }
}
