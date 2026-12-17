###### Class com.venter.hopweb.u.StyleTable (com.venter.hopweb.u.StyleTable)
.class public Lcom/venter/hopweb/u/StyleTable;
.super Ljava/lang/Object;
.source "StyleTable.java"


# static fields
.field public static AminListArr:[Ljava/lang/String;

.field public static BackgroonListArr:[Ljava/lang/String;

.field public static BoxListArr:[Ljava/lang/String;

.field public static ColorListArr:[Ljava/lang/String;

.field public static ContentListArr:[Ljava/lang/String;

.field public static DimensionListArr:[Ljava/lang/String;

.field public static FontListArr:[Ljava/lang/String;

.field public static HyperlinkListArr:[Ljava/lang/String;

.field public static MarginListArr:[Ljava/lang/String;

.field public static PagedMediaListArr:[Ljava/lang/String;

.field public static PositioningListArr:[Ljava/lang/String;

.field public static PrintListArr:[Ljava/lang/String;

.field public static TableListArr:[Ljava/lang/String;

.field public static TransitionListArr:[Ljava/lang/String;

.field public static UserInterfaceListArr:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 51

    const-string v0, "color"

    const-string v1, "direction"

    const-string v2, "letter-spacing"

    const-string v3, "line-height"

    const-string v4, "text-align"

    const-string v5, "text-decoration"

    const-string v6, "text-indent"

    const-string v7, "text-transform"

    const-string v8, "unicode-bidi"

    const-string/jumbo v9, "vertical-align"

    const-string/jumbo v10, "white-space"

    const-string/jumbo v11, "word-spacing"

    const-string v12, "text-emphasis"

    const-string v13, "hanging-punctuation"

    const-string v14, "punctuation-trim"

    const-string v15, "text-align-last"

    const-string v16, "text-justify"

    const-string v17, "text-outline"

    const-string v18, "text-overflow"

    const-string v19, "text-shadow"

    const-string v20, "text-wrap"

    const-string/jumbo v21, "word-break"

    const-string/jumbo v22, "word-wrap"

    const-string v23, "font"

    const-string v24, "font-family"

    const-string v25, "font-size"

    const-string v26, "font-style"

    const-string v27, "font-variant"

    const-string v28, "font-weight"

    const-string v29, "font-size-adjust"

    const-string v30, "font-stretch"

    .line 97
    filled-new-array/range {v0 .. v30}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->FontListArr:[Ljava/lang/String;

    const-string v1, "background"

    const-string v2, "background-attachment"

    const-string v3, "background-color"

    const-string v4, "background-image"

    const-string v5, "background-position"

    const-string v6, "background-repeat"

    const-string v7, "background-clip"

    const-string v8, "background-origin"

    const-string v9, "background-size"

    .line 131
    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->BackgroonListArr:[Ljava/lang/String;

    const-string v1, "margin"

    const-string v2, "margin-bottom"

    const-string v3, "margin-left"

    const-string v4, "margin-right"

    const-string v5, "margin-top"

    const-string v6, "padding"

    const-string v7, "padding-bottom"

    const-string v8, "padding-left"

    const-string v9, "padding-right"

    const-string v10, "padding-top"

    .line 143
    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->MarginListArr:[Ljava/lang/String;

    const-string v1, "overflow-x"

    const-string v2, "overflow-y"

    const-string v3, "overflow-style"

    const-string v4, "rotation"

    const-string v5, "rotation-point"

    const-string v6, "box-align"

    const-string v7, "box-direction"

    const-string v8, "box-flex"

    const-string v9, "box-flex-group"

    const-string v10, "box-lines"

    const-string v11, "box-ordinal-group"

    const-string v12, "box-orient"

    const-string v13, "box-pack"

    const-string v14, "border"

    const-string v15, "border-bottom"

    const-string v16, "border-bottom-color"

    const-string v17, "border-bottom-style"

    const-string v18, "border-bottom-width"

    const-string v19, "border-color"

    const-string v20, "border-left"

    const-string v21, "border-left-color"

    const-string v22, "border-left-style"

    const-string v23, "border-left-width"

    const-string v24, "border-right"

    const-string v25, "border-right-color"

    const-string v26, "border-right-style"

    const-string v27, "border-right-width"

    const-string v28, "border-style"

    const-string v29, "border-top"

    const-string v30, "border-top-color"

    const-string v31, "border-top-style"

    const-string v32, "border-top-width"

    const-string v33, "border-width"

    const-string v34, "outline"

    const-string v35, "outline-color"

    const-string v36, "outline-style"

    const-string v37, "outline-width"

    const-string v38, "border-bottom-left-radius"

    const-string v39, "border-bottom-right-radius"

    const-string v40, "border-image"

    const-string v41, "border-image-outset"

    const-string v42, "border-image-repeat"

    const-string v43, "border-image-slice"

    const-string v44, "border-image-source"

    const-string v45, "border-image-width"

    const-string v46, "border-radius"

    const-string v47, "border-top-left-radius"

    const-string v48, "border-top-right-radius"

    const-string v49, "box-decoration-break"

    const-string v50, "box-shadow"

    .line 156
    filled-new-array/range {v1 .. v50}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->BoxListArr:[Ljava/lang/String;

    const-string v1, "bottom"

    const-string v2, "clear"

    const-string v3, "clip"

    const-string v4, "cursor"

    const-string v5, "display"

    const-string v6, "float"

    const-string v7, "left"

    const-string v8, "overflow"

    const-string v9, "position"

    const-string v10, "right"

    const-string v11, "top"

    const-string/jumbo v12, "vertical-align"

    const-string/jumbo v13, "visibility"

    const-string/jumbo v14, "z-index"

    .line 209
    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->PositioningListArr:[Ljava/lang/String;

    const-string v1, "animation"

    const-string v2, "animation-name"

    const-string v3, "animation-duration"

    const-string v4, "animation-timing-function"

    const-string v5, "animation-delay"

    const-string v6, "animation-iteration-count"

    const-string v7, "animation-direction"

    const-string v8, "animation-play-state"

    const-string v9, "animation-fill-mode"

    const-string v10, "marquee-direction"

    const-string v11, "marquee-play-count"

    const-string v12, "marquee-speed"

    const-string v13, "marquee-style"

    .line 226
    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->AminListArr:[Ljava/lang/String;

    const-string v0, "opacity"

    const-string v1, "rendering-intent"

    const-string v2, "color-profile"

    .line 242
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->ColorListArr:[Ljava/lang/String;

    const-string v1, "bookmark-label"

    const-string v2, "bookmark-level"

    const-string v3, "bookmark-target"

    const-string v4, "float-offset"

    const-string v5, "hyphenate-after"

    const-string v6, "hyphenate-before"

    const-string v7, "hyphenate-character"

    const-string v8, "hyphenate-lines"

    const-string v9, "hyphenate-resource"

    const-string v10, "hyphens"

    const-string v11, "image-resolution"

    const-string v12, "marks"

    const-string v13, "string-set"

    const-string v14, "fit"

    const-string v15, "fit-position"

    const-string v16, "image-orientation"

    const-string v17, "page"

    const-string v18, "size"

    .line 248
    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->PagedMediaListArr:[Ljava/lang/String;

    const-string v1, "height"

    const-string v2, "max-height"

    const-string v3, "max-width"

    const-string v4, "min-height"

    const-string v5, "min-width"

    const-string/jumbo v6, "width"

    .line 269
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->DimensionListArr:[Ljava/lang/String;

    const-string v1, "content"

    const-string v2, "counter-increment"

    const-string v3, "counter-reset"

    const-string v4, "quotes"

    const-string v5, "crop"

    const-string v6, "move-to"

    const-string v7, "page-policy"

    .line 278
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->ContentListArr:[Ljava/lang/String;

    const-string v0, "target-new"

    const-string v1, "target-position"

    const-string v2, "target"

    const-string v3, "target-name"

    .line 288
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->HyperlinkListArr:[Ljava/lang/String;

    const-string v0, "page-break-inside"

    const-string/jumbo v1, "widows"

    const-string v2, "orphans"

    const-string v3, "page-break-after"

    const-string v4, "page-break-before"

    .line 295
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->PrintListArr:[Ljava/lang/String;

    const-string v1, "border-collapse"

    const-string v2, "border-spacing"

    const-string v3, "caption-side"

    const-string v4, "empty-cells"

    const-string v5, "table-layout"

    const-string v6, "grid-columns"

    const-string v7, "grid-rows"

    const-string v8, "list-style"

    const-string v9, "list-style-image"

    const-string v10, "list-style-position"

    const-string v11, "list-style-type"

    const-string v12, "marker-offset"

    const-string v13, "column-count"

    const-string v14, "column-fill"

    const-string v15, "column-gap"

    const-string v16, "column-rule"

    const-string v17, "column-rule-color"

    const-string v18, "column-rule-style"

    const-string v19, "column-rule-width"

    const-string v20, "column-span"

    const-string v21, "column-width"

    const-string v22, "columns"

    .line 303
    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->TableListArr:[Ljava/lang/String;

    const-string v1, "transition"

    const-string v2, "transition-property"

    const-string v3, "transition-duration"

    const-string v4, "transition-timing-function"

    const-string v5, "transition-delay"

    const-string v6, "transform"

    const-string v7, "transform-origin"

    const-string v8, "transform-style"

    const-string v9, "perspective"

    const-string v10, "perspective-origin"

    const-string v11, "backface-visibility"

    .line 328
    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->TransitionListArr:[Ljava/lang/String;

    const-string v1, "appearance"

    const-string v2, "box-sizing"

    const-string v3, "icon"

    const-string v4, "nav-down"

    const-string v5, "nav-index"

    const-string v6, "nav-left"

    const-string v7, "nav-right"

    const-string v8, "nav-up"

    const-string v9, "outline-offset"

    const-string v10, "resize"

    .line 342
    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/StyleTable;->UserInterfaceListArr:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAll()[Ljava/lang/String;
    .registers 6

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 11
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->FontListArr:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_a
    if-ge v4, v2, :cond_14

    aget-object v5, v1, v4

    .line 13
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 15
    :cond_14
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->BackgroonListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_18
    if-ge v4, v2, :cond_22

    aget-object v5, v1, v4

    .line 17
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 19
    :cond_22
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->MarginListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_26
    if-ge v4, v2, :cond_30

    aget-object v5, v1, v4

    .line 21
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    .line 23
    :cond_30
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->BoxListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_34
    if-ge v4, v2, :cond_3e

    aget-object v5, v1, v4

    .line 25
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    .line 27
    :cond_3e
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->PositioningListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_42
    if-ge v4, v2, :cond_4c

    aget-object v5, v1, v4

    .line 29
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_42

    .line 31
    :cond_4c
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->AminListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_50
    if-ge v4, v2, :cond_5a

    aget-object v5, v1, v4

    .line 33
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_50

    .line 35
    :cond_5a
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->ColorListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_5e
    if-ge v4, v2, :cond_68

    aget-object v5, v1, v4

    .line 37
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_5e

    .line 39
    :cond_68
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->PagedMediaListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_6c
    if-ge v4, v2, :cond_76

    aget-object v5, v1, v4

    .line 41
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_6c

    .line 43
    :cond_76
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->DimensionListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_7a
    if-ge v4, v2, :cond_84

    aget-object v5, v1, v4

    .line 45
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_7a

    .line 47
    :cond_84
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->ContentListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_88
    if-ge v4, v2, :cond_92

    aget-object v5, v1, v4

    .line 49
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_88

    .line 51
    :cond_92
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->HyperlinkListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_96
    if-ge v4, v2, :cond_a0

    aget-object v5, v1, v4

    .line 53
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_96

    .line 55
    :cond_a0
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->PrintListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_a4
    if-ge v4, v2, :cond_ae

    aget-object v5, v1, v4

    .line 57
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_a4

    .line 59
    :cond_ae
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->TableListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_b2
    if-ge v4, v2, :cond_bc

    aget-object v5, v1, v4

    .line 61
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_b2

    .line 63
    :cond_bc
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->TransitionListArr:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_c0
    if-ge v4, v2, :cond_ca

    aget-object v5, v1, v4

    .line 65
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_c0

    .line 67
    :cond_ca
    sget-object v1, Lcom/venter/hopweb/u/StyleTable;->UserInterfaceListArr:[Ljava/lang/String;

    array-length v2, v1

    :goto_cd
    if-ge v3, v2, :cond_d7

    aget-object v4, v1, v3

    .line 69
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_cd

    .line 72
    :cond_d7
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 73
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 74
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    return-object v1
.end method

.method public static sortAll()V
    .registers 1

    .line 80
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->FontListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 81
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->BackgroonListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 82
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->MarginListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 83
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->BoxListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 84
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->PositioningListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 85
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->AminListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 86
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->ColorListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 87
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->PagedMediaListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 88
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->DimensionListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 89
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->ContentListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 90
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->HyperlinkListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 91
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->PrintListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 92
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->TableListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 93
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->TransitionListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 94
    sget-object v0, Lcom/venter/hopweb/u/StyleTable;->UserInterfaceListArr:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    return-void
.end method
