package com.venter.hopweb.u;

import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public class StyleTable {
    public static String[] FontListArr = {"color", "direction", "letter-spacing", "line-height", "text-align", "text-decoration", "text-indent", "text-transform", "unicode-bidi", "vertical-align", "white-space", "word-spacing", "text-emphasis", "hanging-punctuation", "punctuation-trim", "text-align-last", "text-justify", "text-outline", "text-overflow", "text-shadow", "text-wrap", "word-break", "word-wrap", "font", "font-family", "font-size", "font-style", "font-variant", "font-weight", "font-size-adjust", "font-stretch"};
    public static String[] BackgroonListArr = {"background", "background-attachment", "background-color", "background-image", "background-position", "background-repeat", "background-clip", "background-origin", "background-size"};
    public static String[] MarginListArr = {"margin", "margin-bottom", "margin-left", "margin-right", "margin-top", "padding", "padding-bottom", "padding-left", "padding-right", "padding-top"};
    public static String[] BoxListArr = {"overflow-x", "overflow-y", "overflow-style", "rotation", "rotation-point", "box-align", "box-direction", "box-flex", "box-flex-group", "box-lines", "box-ordinal-group", "box-orient", "box-pack", "border", "border-bottom", "border-bottom-color", "border-bottom-style", "border-bottom-width", "border-color", "border-left", "border-left-color", "border-left-style", "border-left-width", "border-right", "border-right-color", "border-right-style", "border-right-width", "border-style", "border-top", "border-top-color", "border-top-style", "border-top-width", "border-width", "outline", "outline-color", "outline-style", "outline-width", "border-bottom-left-radius", "border-bottom-right-radius", "border-image", "border-image-outset", "border-image-repeat", "border-image-slice", "border-image-source", "border-image-width", "border-radius", "border-top-left-radius", "border-top-right-radius", "box-decoration-break", "box-shadow"};
    public static String[] PositioningListArr = {"bottom", "clear", "clip", "cursor", "display", "float", "left", "overflow", "position", "right", "top", "vertical-align", "visibility", "z-index"};
    public static String[] AminListArr = {"animation", "animation-name", "animation-duration", "animation-timing-function", "animation-delay", "animation-iteration-count", "animation-direction", "animation-play-state", "animation-fill-mode", "marquee-direction", "marquee-play-count", "marquee-speed", "marquee-style"};
    public static String[] ColorListArr = {"color-profile", "opacity", "rendering-intent"};
    public static String[] PagedMediaListArr = {"bookmark-label", "bookmark-level", "bookmark-target", "float-offset", "hyphenate-after", "hyphenate-before", "hyphenate-character", "hyphenate-lines", "hyphenate-resource", "hyphens", "image-resolution", "marks", "string-set", "fit", "fit-position", "image-orientation", "page", "size"};
    public static String[] DimensionListArr = {"height", "max-height", "max-width", "min-height", "min-width", "width"};
    public static String[] ContentListArr = {"content", "counter-increment", "counter-reset", "quotes", "crop", "move-to", "page-policy"};
    public static String[] HyperlinkListArr = {"target", "target-name", "target-new", "target-position"};
    public static String[] PrintListArr = {"orphans", "page-break-after", "page-break-before", "page-break-inside", "widows"};
    public static String[] TableListArr = {"border-collapse", "border-spacing", "caption-side", "empty-cells", "table-layout", "grid-columns", "grid-rows", "list-style", "list-style-image", "list-style-position", "list-style-type", "marker-offset", "column-count", "column-fill", "column-gap", "column-rule", "column-rule-color", "column-rule-style", "column-rule-width", "column-span", "column-width", "columns"};
    public static String[] TransitionListArr = {"transition", "transition-property", "transition-duration", "transition-timing-function", "transition-delay", "transform", "transform-origin", "transform-style", "perspective", "perspective-origin", "backface-visibility"};
    public static String[] UserInterfaceListArr = {"appearance", "box-sizing", "icon", "nav-down", "nav-index", "nav-left", "nav-right", "nav-up", "outline-offset", "resize"};

    public static String[] getAll() {
        ArrayList arrayList = new ArrayList();
        for (String str : FontListArr) {
            arrayList.add(str);
        }
        for (String str2 : BackgroonListArr) {
            arrayList.add(str2);
        }
        for (String str3 : MarginListArr) {
            arrayList.add(str3);
        }
        for (String str4 : BoxListArr) {
            arrayList.add(str4);
        }
        for (String str5 : PositioningListArr) {
            arrayList.add(str5);
        }
        for (String str6 : AminListArr) {
            arrayList.add(str6);
        }
        for (String str7 : ColorListArr) {
            arrayList.add(str7);
        }
        for (String str8 : PagedMediaListArr) {
            arrayList.add(str8);
        }
        for (String str9 : DimensionListArr) {
            arrayList.add(str9);
        }
        for (String str10 : ContentListArr) {
            arrayList.add(str10);
        }
        for (String str11 : HyperlinkListArr) {
            arrayList.add(str11);
        }
        for (String str12 : PrintListArr) {
            arrayList.add(str12);
        }
        for (String str13 : TableListArr) {
            arrayList.add(str13);
        }
        for (String str14 : TransitionListArr) {
            arrayList.add(str14);
        }
        for (String str15 : UserInterfaceListArr) {
            arrayList.add(str15);
        }
        String[] strArr = new String[arrayList.size()];
        arrayList.toArray(strArr);
        Arrays.sort(strArr);
        return strArr;
    }

    public static void sortAll() {
        Arrays.sort(FontListArr);
        Arrays.sort(BackgroonListArr);
        Arrays.sort(MarginListArr);
        Arrays.sort(BoxListArr);
        Arrays.sort(PositioningListArr);
        Arrays.sort(AminListArr);
        Arrays.sort(ColorListArr);
        Arrays.sort(PagedMediaListArr);
        Arrays.sort(DimensionListArr);
        Arrays.sort(ContentListArr);
        Arrays.sort(HyperlinkListArr);
        Arrays.sort(PrintListArr);
        Arrays.sort(TableListArr);
        Arrays.sort(TransitionListArr);
        Arrays.sort(UserInterfaceListArr);
    }
}
