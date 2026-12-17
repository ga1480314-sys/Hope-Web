package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.widget.Toolbar;
import androidx.swiperefreshlayout.widget.SwipeRefreshLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.venter.hopweb.R;
import com.venter.hopweb.explorer.ExplorerView;

/* JADX INFO: loaded from: classes2.dex */
public final class EditorBinding implements ViewBinding {
    public final LinearLayout autoRunLayout;
    public final TextView autoRunMsgTextView;
    public final TextView autoRunTitleTextView;
    public final MaterialCardView backCardView;
    public final View blurBgView;
    public final LinearLayout charsadderCup;
    public final ImageView closeSearchImageView;
    public final TextView convertAppTextview;
    public final MaterialCardView convertAppTipCardview;
    public final MaterialCardView databaseTipCardview;
    public final LinearLayout editorCup;
    public final TextView editorNoFileTextview;
    public final LinearLayout explorer;
    public final ImageView explorerClose;
    public final LinearLayout explorerContentLayout;
    public final ImageView explorerGit;
    public final ImageView explorerImport;
    public final ImageView explorerNewfile;
    public final LinearLayout explorerNoFileLayout;
    public final TextView explorerPath;
    public final HorizontalScrollView explorerPathHsv;
    public final LinearLayout explorerProgressbarLayout;
    public final ImageView explorerSearch;
    public final TextView explorerTitle;
    public final ExplorerView explorerView;
    public final HorizontalScrollView filesListHsv;
    public final LinearLayout filesListLayout;
    public final Button findNextButton;
    public final EditText findTextEdittext;
    public final LinearLayout findandreplaceCup;
    public final MaterialCardView importFileMaterialCard;
    public final LinearLayout leftSideLayout;
    public final RelativeLayout noFileRelativeLayout;
    public final Button replaceAllButton;
    public final EditText replaceTextEdittext;
    public final LinearLayout rootContentLayout;
    private final LinearLayout rootView;
    public final LinearLayout searchBarLayout;
    public final MaterialCardView searchCardView;
    public final EditText searchEditText;
    public final LinearLayout serverInfLayout;
    public final LinearLayout shareLayout;
    public final MaterialCardView startAutoRunCardView;
    public final SwipeRefreshLayout swipeRefreshLayout;
    public final Toolbar toolbar;
    public final LinearLayout toolsBarLayout;

    private EditorBinding(LinearLayout linearLayout, LinearLayout linearLayout2, TextView textView, TextView textView2, MaterialCardView materialCardView, View view, LinearLayout linearLayout3, ImageView imageView, TextView textView3, MaterialCardView materialCardView2, MaterialCardView materialCardView3, LinearLayout linearLayout4, TextView textView4, LinearLayout linearLayout5, ImageView imageView2, LinearLayout linearLayout6, ImageView imageView3, ImageView imageView4, ImageView imageView5, LinearLayout linearLayout7, TextView textView5, HorizontalScrollView horizontalScrollView, LinearLayout linearLayout8, ImageView imageView6, TextView textView6, ExplorerView explorerView, HorizontalScrollView horizontalScrollView2, LinearLayout linearLayout9, Button button, EditText editText, LinearLayout linearLayout10, MaterialCardView materialCardView4, LinearLayout linearLayout11, RelativeLayout relativeLayout, Button button2, EditText editText2, LinearLayout linearLayout12, LinearLayout linearLayout13, MaterialCardView materialCardView5, EditText editText3, LinearLayout linearLayout14, LinearLayout linearLayout15, MaterialCardView materialCardView6, SwipeRefreshLayout swipeRefreshLayout, Toolbar toolbar, LinearLayout linearLayout16) {
        this.rootView = linearLayout;
        this.autoRunLayout = linearLayout2;
        this.autoRunMsgTextView = textView;
        this.autoRunTitleTextView = textView2;
        this.backCardView = materialCardView;
        this.blurBgView = view;
        this.charsadderCup = linearLayout3;
        this.closeSearchImageView = imageView;
        this.convertAppTextview = textView3;
        this.convertAppTipCardview = materialCardView2;
        this.databaseTipCardview = materialCardView3;
        this.editorCup = linearLayout4;
        this.editorNoFileTextview = textView4;
        this.explorer = linearLayout5;
        this.explorerClose = imageView2;
        this.explorerContentLayout = linearLayout6;
        this.explorerGit = imageView3;
        this.explorerImport = imageView4;
        this.explorerNewfile = imageView5;
        this.explorerNoFileLayout = linearLayout7;
        this.explorerPath = textView5;
        this.explorerPathHsv = horizontalScrollView;
        this.explorerProgressbarLayout = linearLayout8;
        this.explorerSearch = imageView6;
        this.explorerTitle = textView6;
        this.explorerView = explorerView;
        this.filesListHsv = horizontalScrollView2;
        this.filesListLayout = linearLayout9;
        this.findNextButton = button;
        this.findTextEdittext = editText;
        this.findandreplaceCup = linearLayout10;
        this.importFileMaterialCard = materialCardView4;
        this.leftSideLayout = linearLayout11;
        this.noFileRelativeLayout = relativeLayout;
        this.replaceAllButton = button2;
        this.replaceTextEdittext = editText2;
        this.rootContentLayout = linearLayout12;
        this.searchBarLayout = linearLayout13;
        this.searchCardView = materialCardView5;
        this.searchEditText = editText3;
        this.serverInfLayout = linearLayout14;
        this.shareLayout = linearLayout15;
        this.startAutoRunCardView = materialCardView6;
        this.swipeRefreshLayout = swipeRefreshLayout;
        this.toolbar = toolbar;
        this.toolsBarLayout = linearLayout16;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static EditorBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static EditorBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.editor, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static EditorBinding bind(View view) {
        int i = R.id.auto_run_layout;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.auto_run_layout);
        if (linearLayout != null) {
            i = R.id.auto_run_msg_text_view;
            TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.auto_run_msg_text_view);
            if (textView != null) {
                i = R.id.auto_run_title_text_view;
                TextView textView2 = (TextView) ViewBindings.findChildViewById(view, R.id.auto_run_title_text_view);
                if (textView2 != null) {
                    i = R.id.back_card_view;
                    MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.back_card_view);
                    if (materialCardView != null) {
                        i = R.id.blur_bg_view;
                        View viewFindChildViewById = ViewBindings.findChildViewById(view, R.id.blur_bg_view);
                        if (viewFindChildViewById != null) {
                            i = R.id.charsadder_cup;
                            LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.charsadder_cup);
                            if (linearLayout2 != null) {
                                i = R.id.close_search_image_view;
                                ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.close_search_image_view);
                                if (imageView != null) {
                                    i = R.id.convert_app_textview;
                                    TextView textView3 = (TextView) ViewBindings.findChildViewById(view, R.id.convert_app_textview);
                                    if (textView3 != null) {
                                        i = R.id.convert_app_tip_cardview;
                                        MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.convert_app_tip_cardview);
                                        if (materialCardView2 != null) {
                                            i = R.id.database_tip_cardview;
                                            MaterialCardView materialCardView3 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.database_tip_cardview);
                                            if (materialCardView3 != null) {
                                                i = R.id.editor_cup;
                                                LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.editor_cup);
                                                if (linearLayout3 != null) {
                                                    i = R.id.editor_no_file_textview;
                                                    TextView textView4 = (TextView) ViewBindings.findChildViewById(view, R.id.editor_no_file_textview);
                                                    if (textView4 != null) {
                                                        i = R.id.explorer;
                                                        LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.explorer);
                                                        if (linearLayout4 != null) {
                                                            i = R.id.explorer_close;
                                                            ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(view, R.id.explorer_close);
                                                            if (imageView2 != null) {
                                                                i = R.id.explorer_content_layout;
                                                                LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.explorer_content_layout);
                                                                if (linearLayout5 != null) {
                                                                    i = R.id.explorer_git;
                                                                    ImageView imageView3 = (ImageView) ViewBindings.findChildViewById(view, R.id.explorer_git);
                                                                    if (imageView3 != null) {
                                                                        i = R.id.explorer_import;
                                                                        ImageView imageView4 = (ImageView) ViewBindings.findChildViewById(view, R.id.explorer_import);
                                                                        if (imageView4 != null) {
                                                                            i = R.id.explorer_newfile;
                                                                            ImageView imageView5 = (ImageView) ViewBindings.findChildViewById(view, R.id.explorer_newfile);
                                                                            if (imageView5 != null) {
                                                                                i = R.id.explorer_no_file_layout;
                                                                                LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.explorer_no_file_layout);
                                                                                if (linearLayout6 != null) {
                                                                                    i = R.id.explorer_path;
                                                                                    TextView textView5 = (TextView) ViewBindings.findChildViewById(view, R.id.explorer_path);
                                                                                    if (textView5 != null) {
                                                                                        i = R.id.explorer_path_hsv;
                                                                                        HorizontalScrollView horizontalScrollView = (HorizontalScrollView) ViewBindings.findChildViewById(view, R.id.explorer_path_hsv);
                                                                                        if (horizontalScrollView != null) {
                                                                                            i = R.id.explorer_progressbar_layout;
                                                                                            LinearLayout linearLayout7 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.explorer_progressbar_layout);
                                                                                            if (linearLayout7 != null) {
                                                                                                i = R.id.explorer_search;
                                                                                                ImageView imageView6 = (ImageView) ViewBindings.findChildViewById(view, R.id.explorer_search);
                                                                                                if (imageView6 != null) {
                                                                                                    i = R.id.explorer_title;
                                                                                                    TextView textView6 = (TextView) ViewBindings.findChildViewById(view, R.id.explorer_title);
                                                                                                    if (textView6 != null) {
                                                                                                        i = R.id.explorer_view;
                                                                                                        ExplorerView explorerView = (ExplorerView) ViewBindings.findChildViewById(view, R.id.explorer_view);
                                                                                                        if (explorerView != null) {
                                                                                                            i = R.id.files_list_hsv;
                                                                                                            HorizontalScrollView horizontalScrollView2 = (HorizontalScrollView) ViewBindings.findChildViewById(view, R.id.files_list_hsv);
                                                                                                            if (horizontalScrollView2 != null) {
                                                                                                                i = R.id.files_list_layout;
                                                                                                                LinearLayout linearLayout8 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.files_list_layout);
                                                                                                                if (linearLayout8 != null) {
                                                                                                                    i = R.id.find_next_button;
                                                                                                                    Button button = (Button) ViewBindings.findChildViewById(view, R.id.find_next_button);
                                                                                                                    if (button != null) {
                                                                                                                        i = R.id.find_text_edittext;
                                                                                                                        EditText editText = (EditText) ViewBindings.findChildViewById(view, R.id.find_text_edittext);
                                                                                                                        if (editText != null) {
                                                                                                                            i = R.id.findandreplace_cup;
                                                                                                                            LinearLayout linearLayout9 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.findandreplace_cup);
                                                                                                                            if (linearLayout9 != null) {
                                                                                                                                i = R.id.import_file_material_card;
                                                                                                                                MaterialCardView materialCardView4 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.import_file_material_card);
                                                                                                                                if (materialCardView4 != null) {
                                                                                                                                    i = R.id.left_side_layout;
                                                                                                                                    LinearLayout linearLayout10 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.left_side_layout);
                                                                                                                                    if (linearLayout10 != null) {
                                                                                                                                        i = R.id.no_file_relative_layout;
                                                                                                                                        RelativeLayout relativeLayout = (RelativeLayout) ViewBindings.findChildViewById(view, R.id.no_file_relative_layout);
                                                                                                                                        if (relativeLayout != null) {
                                                                                                                                            i = R.id.replace_all_button;
                                                                                                                                            Button button2 = (Button) ViewBindings.findChildViewById(view, R.id.replace_all_button);
                                                                                                                                            if (button2 != null) {
                                                                                                                                                i = R.id.replace_text_edittext;
                                                                                                                                                EditText editText2 = (EditText) ViewBindings.findChildViewById(view, R.id.replace_text_edittext);
                                                                                                                                                if (editText2 != null) {
                                                                                                                                                    i = R.id.root_content_layout;
                                                                                                                                                    LinearLayout linearLayout11 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.root_content_layout);
                                                                                                                                                    if (linearLayout11 != null) {
                                                                                                                                                        i = R.id.search_bar_layout;
                                                                                                                                                        LinearLayout linearLayout12 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.search_bar_layout);
                                                                                                                                                        if (linearLayout12 != null) {
                                                                                                                                                            i = R.id.search_card_view;
                                                                                                                                                            MaterialCardView materialCardView5 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.search_card_view);
                                                                                                                                                            if (materialCardView5 != null) {
                                                                                                                                                                i = R.id.search_edit_text;
                                                                                                                                                                EditText editText3 = (EditText) ViewBindings.findChildViewById(view, R.id.search_edit_text);
                                                                                                                                                                if (editText3 != null) {
                                                                                                                                                                    i = R.id.server_inf_layout;
                                                                                                                                                                    LinearLayout linearLayout13 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.server_inf_layout);
                                                                                                                                                                    if (linearLayout13 != null) {
                                                                                                                                                                        i = R.id.share_layout;
                                                                                                                                                                        LinearLayout linearLayout14 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.share_layout);
                                                                                                                                                                        if (linearLayout14 != null) {
                                                                                                                                                                            i = R.id.start_auto_run_card_view;
                                                                                                                                                                            MaterialCardView materialCardView6 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.start_auto_run_card_view);
                                                                                                                                                                            if (materialCardView6 != null) {
                                                                                                                                                                                i = R.id.swipe_refresh_layout;
                                                                                                                                                                                SwipeRefreshLayout swipeRefreshLayout = (SwipeRefreshLayout) ViewBindings.findChildViewById(view, R.id.swipe_refresh_layout);
                                                                                                                                                                                if (swipeRefreshLayout != null) {
                                                                                                                                                                                    i = R.id.toolbar;
                                                                                                                                                                                    Toolbar toolbar = (Toolbar) ViewBindings.findChildViewById(view, R.id.toolbar);
                                                                                                                                                                                    if (toolbar != null) {
                                                                                                                                                                                        i = R.id.tools_bar_layout;
                                                                                                                                                                                        LinearLayout linearLayout15 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.tools_bar_layout);
                                                                                                                                                                                        if (linearLayout15 != null) {
                                                                                                                                                                                            return new EditorBinding((LinearLayout) view, linearLayout, textView, textView2, materialCardView, viewFindChildViewById, linearLayout2, imageView, textView3, materialCardView2, materialCardView3, linearLayout3, textView4, linearLayout4, imageView2, linearLayout5, imageView3, imageView4, imageView5, linearLayout6, textView5, horizontalScrollView, linearLayout7, imageView6, textView6, explorerView, horizontalScrollView2, linearLayout8, button, editText, linearLayout9, materialCardView4, linearLayout10, relativeLayout, button2, editText2, linearLayout11, linearLayout12, materialCardView5, editText3, linearLayout13, linearLayout14, materialCardView6, swipeRefreshLayout, toolbar, linearLayout15);
                                                                                                                                                                                        }
                                                                                                                                                                                    }
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
