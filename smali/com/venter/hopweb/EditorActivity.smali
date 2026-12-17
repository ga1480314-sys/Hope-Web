###### Class com.venter.hopweb.EditorActivity (com.venter.hopweb.EditorActivity)
.class public Lcom/venter/hopweb/EditorActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "EditorActivity.java"


# instance fields
.field public binding:Lcom/venter/hopweb/databinding/EditorBinding;

.field private explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

.field private importMediaFileResultLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private initialExplorerDirectoryFile:Ljava/io/File;

.field private projectFile:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$-T-7d3nBIeIeXxSMzk2RIUBGQak(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$explorerOnClick$28(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$03DaGGMw9idc5fxatYkiLoot5UE(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPushDialog$38(Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$13XJMEx20-_KHR4dOz9jRbbw8Lk(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$25(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1i2q_lpdKzlu7WCs5lE1F3N-6WI(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/venter/hopweb/EditorActivity;->lambda$createGitRemote$48(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$34WD6Xj5M6WIhX-QBh81xYtfm84(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$12(Lcom/venter/hopweb/w/base/FeedButton;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4TBTrD1_h01HBh-R3dXAP9Q2YGQ(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 9

    invoke-direct/range {p0 .. p8}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPushDialog$40(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$57qd3zkutxc3DpbXseoiQQM-ZBA(Lcom/venter/hopweb/EditorActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$3(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$5JQI9uT35m9gHt0S9j5KK3Onj3A(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPullDialog$42(Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

.method public static synthetic $r8$lambda$60Zpg3Y8pLzEDbdcZoMxDlXB6Ms(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$7(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6bBEtQSTXKUbYGaZN52-eW7qf4M(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPullDialog$43(Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7EPEWA2zO2NndMxnscriZxlnXFA(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->lambda$exitAndClean$53()V

    return-void
.end method

.method public static synthetic $r8$lambda$7YGOoHlC-X2wUSpiBNNkEJk3JKk(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$explorerOnClick$31(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7w6UpJhmwoWP6h90q6UZwowMjY0(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->lambda$explorerOnClick$26()V

    return-void
.end method

.method public static synthetic $r8$lambda$82JpIwJxecXa2Cad8nCsYJEpIG0(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$23()V

    return-void
.end method

.method public static synthetic $r8$lambda$8ousuO2fjyq-u_XcE5ASzsiSEEI(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$91FJES-gZJhZgEY9D8KNtxMfQ7s(Lcom/venter/hopweb/EditorActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$4(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$AvpnUgtR9feaphqgRy3CjZrZoO4(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$explorerOnClick$27(Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BvEHXeh3vCewwsXTWtkv7N875WU(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$explorerOnClick$30(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$C0Hf6scPHRQjXJS5OH9E41Ub0wg(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->lambda$receiveIntent$51()V

    return-void
.end method

.method public static synthetic $r8$lambda$DEotfqtHWrpUYonvQDDpiEji2ok(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$8(Lcom/venter/hopweb/w/base/FeedButton;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EPoGrz9xnDT6DbywGjcwnhCdNrM(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPullDialog$41(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EftehKulvcouL9vVhdphE0uJk-k(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$6()V

    return-void
.end method

.method public static synthetic $r8$lambda$Fi7jkmfNpxp2Fd4qWxGWyD3Y4y0(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->showGitPullDialog()V

    return-void
.end method

.method public static synthetic $r8$lambda$H3Q80Nkw3OctwFVtDBv-cSQhUj4(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPushDialog$35(Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KVNNCPbbYc3kNXzAOdBX0jac8O8(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->showGitPushDialog()V

    return-void
.end method

.method public static synthetic $r8$lambda$MKkaZMRLGGjSuUkomwex5pRoCV8(Lcom/venter/hopweb/EditorActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onKeyDown$55(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$NtjavIQxuMBAcxw0XQDdBK37iH8(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$18(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PENGfpfVlJXCoDG_wo4i03Iwcns(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$9(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QCrdA9YJBNjHry-SM2OXpMe1zMI(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$24(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QQkqTsve_WQHN9H28772ljFq-3U(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->lambda$receiveIntent$49()V

    return-void
.end method

.method public static synthetic $r8$lambda$RrPd26hImIJeLnFPz4xbdcmUfWE(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPullDialog$44(Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$S-sXKwlrRmASfWRxw2oYy8faySg(Lcom/venter/hopweb/EditorActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$explorerOnClick$33(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$T1tqenSdPnD1CYV8ar5pU0UdVxI(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/EditorActivity;->lambda$explorerOnClick$29(Lcom/venter/hopweb/w/base/TextLayout;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZhtCWySgevzY4FffE_kLQMGdUT0(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPushDialog$37(Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aCPCAJPL5xzSGPSADdl22BtfZ_c(Lcom/venter/hopweb/EditorActivity;Ljava/io/InputStream;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$0(Ljava/io/InputStream;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$aOs5cGOSD6kCI-dHscK2ESbRmjs(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$14(Landroidx/appcompat/app/AlertDialog;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ab-WvCUVjGBwcnYhinfbquokeos(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPushDialog$39(Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bD8yT8u6DS-wlfGehK1fGubnFIw(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPushDialog$34(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bxwQkgc3rFL9aoXAKojfXZ6jpMs(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$explorerOnClick$32(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dT2rgR5w_d_iG1AnXO8o2XdmSpY(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPullDialog$45(Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dUKgavRxkWHx3Z5elSXYqvHiXRc(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$10(Lcom/venter/hopweb/w/base/FeedButton;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dl_LNU9s6cIgcHHvHByNTDq1WoI(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->lambda$exitAndClean$54()V

    return-void
.end method

.method public static synthetic $r8$lambda$dvhM57dxlP7Gw165h9RRWgZqjlU(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$22(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$j7OxnqZNjqzTE99vK6ZVkXV5_wQ(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$11(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$k_lGw2_psYU63GczUObssX1fm0U(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$17(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$klJws2iG3f7ODHOW6QAhL06JXjo(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$20(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$krbmztwYyBaNhgkQBG_u-Wh113E(Lcom/venter/hopweb/EditorActivity;Landroidx/activity/result/ActivityResult;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$1(Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lHruuE8Vjion8wFBE3AOuZmwh4k(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPullDialog$46(Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qE1Q9nf8pWMUyiYqZC18RmAZ6zk(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$16(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uRoAmXT-u_qmFdBerr7rH6UYZvM(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$15(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$v3dO5doRsOCuW-cPx06LtKunyxY(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 8

    invoke-direct/range {p0 .. p7}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPullDialog$47(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$w2clxHmKlIteBU1DR3T_-lI0VWc(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$21(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xlUH6eFsUsvNwgN2irLt0GI1it4(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$showGitPushDialog$36(Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ypuv1IxNspfXfqVNOwW_-JFnLuE(Lcom/venter/hopweb/EditorActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->lambda$receiveIntent$50()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;
    .registers 1

    iget-object p0, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetprojectFile(Lcom/venter/hopweb/EditorActivity;)Ljava/io/File;
    .registers 1

    iget-object p0, p0, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 69
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lcom/venter/hopweb/EditorActivity;->initialExplorerDirectoryFile:Ljava/io/File;

    return-void
.end method

.method private createGitRemote(Ljava/lang/Runnable;)V
    .registers 15

    .line 928
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 929
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 931
    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 932
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 934
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 935
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 936
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 937
    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 939
    new-instance v9, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v9, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10022b

    const/4 v2, 0x0

    .line 940
    invoke-virtual {v9, v6, v2, v1, v2}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 941
    iget-object v1, v9, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    const-string v4, "origin"

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 943
    new-instance v10, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v10, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10022c

    .line 944
    invoke-virtual {v10, v6, v2, v1, v2}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 946
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 947
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 949
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 950
    iget-object v3, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v4, 0x7f10024c

    invoke-virtual {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 951
    invoke-virtual {v3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v3, 0x104000a

    .line 952
    invoke-virtual {v0, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 953
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v11

    .line 954
    invoke-virtual {v11, v6}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;

    move-object v7, v1

    move-object v8, p0

    move-object v12, p1

    invoke-direct/range {v7 .. v12}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;-><init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private exitAndClean()V
    .registers 3

    const/4 v0, 0x0

    .line 1499
    sput-object v0, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    .line 1501
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda12;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    const/4 v1, 0x0

    invoke-static {v1, p0, v0}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$createGitRemote$48(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 7

    const-string p5, "$"

    .line 955
    invoke-virtual {p1, p5}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 956
    invoke-virtual {p2, p5}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_42

    if-nez p2, :cond_f

    goto :goto_42

    .line 962
    :cond_f
    :try_start_f
    new-instance p5, Lcom/venter/hopweb/GitHouse;

    invoke-direct {p5, p0}, Lcom/venter/hopweb/GitHouse;-><init>(Landroid/content/Context;)V

    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p5, v0, p1, p2}, Lcom/venter/hopweb/GitHouse;->addRemote(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 963
    invoke-virtual {p3}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 964
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1f} :catch_20

    goto :goto_41

    :catch_20
    move-exception p1

    .line 966
    new-instance p2, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p2, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 967
    iget-object p3, p2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const p4, 0x7f100105

    invoke-virtual {p3, p4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p3

    .line 968
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const p3, 0x104000a

    const/4 p4, 0x0

    .line 969
    invoke-virtual {p1, p3, p4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 970
    invoke-virtual {p2}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    :goto_41
    return-void

    :cond_42
    :goto_42
    const p1, 0x7f100067

    .line 958
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    return-void
.end method

.method private synthetic lambda$exitAndClean$53()V
    .registers 1

    .line 1516
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 1517
    invoke-virtual {p0}, Lcom/venter/hopweb/EditorActivity;->finish()V

    return-void
.end method

.method private synthetic lambda$exitAndClean$54()V
    .registers 4

    .line 1502
    sget-object v0, Lcom/venter/hopweb/u/Vers;->phpServerHelper:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_12

    .line 1504
    sget-object v0, Lcom/venter/hopweb/u/Vers;->phpServerHelper:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->setRunning(Z)V

    .line 1505
    sget-object v0, Lcom/venter/hopweb/u/Vers;->phpServerHelper:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->stopServer()V

    .line 1506
    sput-object v1, Lcom/venter/hopweb/u/Vers;->phpServerHelper:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    .line 1509
    :cond_12
    sget-object v0, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    if-eqz v0, :cond_22

    .line 1511
    sget-object v0, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->setRunning(Z)V

    .line 1512
    sget-object v0, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->stopServer()V

    .line 1513
    sput-object v1, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    .line 1515
    :cond_22
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda19;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$explorerOnClick$26()V
    .registers 2

    const v0, 0x7f10011c

    .line 626
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    .line 627
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    return-void
.end method

.method private synthetic lambda$explorerOnClick$27(Ljava/lang/Exception;)V
    .registers 5

    .line 631
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 632
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100105

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 633
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v1, 0x104000a

    const/4 v2, 0x0

    .line 634
    invoke-virtual {p1, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 635
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    .line 636
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    return-void
.end method

.method private synthetic lambda$explorerOnClick$28(Ljava/lang/String;)V
    .registers 4

    .line 624
    :try_start_0
    new-instance v0, Lcom/venter/hopweb/GitHouse;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/GitHouse;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v0, v1, p1}, Lcom/venter/hopweb/GitHouse;->addAllAndCommit(Ljava/io/File;Ljava/lang/String;)V

    .line 625
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda15;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    goto :goto_1c

    :catch_13
    move-exception p1

    .line 630
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda16;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1c
    return-void
.end method

.method private synthetic lambda$explorerOnClick$29(Lcom/venter/hopweb/w/base/TextLayout;Landroid/content/DialogInterface;I)V
    .registers 4

    const-string p2, "$"

    .line 618
    invoke-virtual {p1, p2}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_12

    .line 620
    iget-object p1, p1, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getHint()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 622
    :cond_12
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0, p2}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda20;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-static {p2, p0, p1}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$explorerOnClick$30(Landroid/view/View;)V
    .registers 5

    .line 610
    new-instance p1, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    const v1, 0x7f1000c2

    const/4 v2, -0x1

    .line 611
    invoke-virtual {p1, v2, v0, v1, v0}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 612
    iget-object v0, p1, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-static {}, Lcom/venter/hopweb/u/Utils;->getTimeText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 614
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 615
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f1000c1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 616
    invoke-virtual {v1, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda53;

    invoke-direct {v2, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda53;-><init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;)V

    const p1, 0x104000a

    .line 617
    invoke-virtual {v1, p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 641
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$explorerOnClick$31(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 3

    .line 645
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 646
    new-instance p1, Lcom/venter/hopweb/GitHouse;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/GitHouse;-><init>(Landroid/content/Context;)V

    sget-object p2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/GitHouse;->getRemoteSize(Ljava/io/File;)I

    move-result p1

    if-nez p1, :cond_19

    .line 647
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda23;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda23;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->createGitRemote(Ljava/lang/Runnable;)V

    goto :goto_1c

    .line 649
    :cond_19
    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->showGitPushDialog()V

    :goto_1c
    return-void
.end method

.method private synthetic lambda$explorerOnClick$32(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 3

    .line 654
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 655
    new-instance p1, Lcom/venter/hopweb/GitHouse;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/GitHouse;-><init>(Landroid/content/Context;)V

    sget-object p2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/GitHouse;->getRemoteSize(Ljava/io/File;)I

    move-result p1

    if-nez p1, :cond_19

    .line 656
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->createGitRemote(Ljava/lang/Runnable;)V

    goto :goto_1c

    .line 658
    :cond_19
    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->showGitPullDialog()V

    :goto_1c
    return-void
.end method

.method private synthetic lambda$explorerOnClick$33(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 667
    new-instance p1, Lcom/venter/hopweb/GitHouse;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/GitHouse;-><init>(Landroid/content/Context;)V

    sget-object p2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/GitHouse;->initRepo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_14

    const p1, 0x7f10011c

    .line 668
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    goto :goto_1a

    :cond_14
    const p1, 0x7f100151

    .line 670
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    .line 672
    :goto_1a
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Ljava/io/InputStream;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 127
    :try_start_0
    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->write(Ljava/io/InputStream;Ljava/io/File;)V

    const p1, 0x7f10014d

    .line 128
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_e

    :catch_a
    move-exception p1

    .line 130
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    .line 132
    :goto_e
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    return-void
.end method

.method private synthetic lambda$onCreate$1(Landroidx/activity/result/ActivityResult;)V
    .registers 7

    .line 106
    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getData()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_8a

    .line 109
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_8a

    .line 114
    :try_start_c
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->getInputStreamFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    .line 115
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v2, v2, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    .line 116
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->getFileRealNameFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 118
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_70

    .line 119
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 120
    iget-object v2, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f10021d

    .line 121
    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f100130

    .line 122
    invoke-virtual {p0, v4}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const v4, 0x7f100287

    .line 124
    invoke-virtual {p0, v4}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 122
    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda36;

    invoke-direct {v3, p0, v0, v1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda36;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/io/InputStream;Ljava/io/File;)V

    const v0, 0x1040013

    .line 125
    invoke-virtual {v2, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 134
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 135
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_6f} :catch_84
    .catch Ljava/lang/AssertionError; {:try_start_c .. :try_end_6f} :catch_84

    goto :goto_8a

    .line 139
    :cond_70
    :try_start_70
    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->write(Ljava/io/InputStream;Ljava/io/File;)V

    const p1, 0x7f10014d

    .line 140
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_79} :catch_7a
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_79} :catch_84
    .catch Ljava/lang/AssertionError; {:try_start_70 .. :try_end_79} :catch_84

    goto :goto_7e

    :catch_7a
    move-exception p1

    .line 142
    :try_start_7b
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    .line 144
    :goto_7e
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_7b .. :try_end_83} :catch_84
    .catch Ljava/lang/AssertionError; {:try_start_7b .. :try_end_83} :catch_84

    goto :goto_8a

    :catch_84
    const p1, 0x7f100148

    .line 147
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    :cond_8a
    :goto_8a
    return-void
.end method

.method private synthetic lambda$onCreate$10(Lcom/venter/hopweb/w/base/FeedButton;)V
    .registers 7

    const/4 v0, 0x0

    .line 242
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    .line 245
    :try_start_7
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/EditorActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "php_error"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_16} :catch_17

    goto :goto_19

    :catch_17
    const-string v1, "Unknown error."

    .line 249
    :goto_19
    iget-object v2, p1, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    const v3, 0x7f0700a8

    invoke-static {p0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 250
    iget-object v2, p1, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    const v3, 0x7f10020a

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 251
    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v3, v4, v0, v2}, Lcom/venter/hopweb/w/base/FeedButton;->setPadding(IIII)V

    const/high16 v0, -0x1000000

    .line 252
    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/base/FeedButton;->setForegroundColor(I)V

    const-string v2, "#EBCB00"

    .line 253
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {p0, v2, v0}, Lcom/venter/hopweb/u/Utils;->getRippleDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/base/FeedButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 256
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, v1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda13;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private synthetic lambda$onCreate$11(Ljava/lang/String;Landroid/view/View;)V
    .registers 7

    .line 287
    new-instance p2, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p2, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 288
    iget-object v0, p2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f1000e7

    .line 289
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 291
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_3e

    .line 292
    :cond_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f100108

    invoke-virtual {p0, v3}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\n\n"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_3e
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v1, 0x7f1000e8

    .line 293
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 290
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x104000a

    const/4 v1, 0x0

    .line 294
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 295
    invoke-virtual {p2}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$onCreate$12(Lcom/venter/hopweb/w/base/FeedButton;)V
    .registers 7

    .line 269
    sget-object v0, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_60

    .line 271
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/EditorActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "database_err_flag"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 273
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 275
    :try_start_1a
    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1e} :catch_1f

    goto :goto_21

    :catch_1f
    :cond_1f
    const-string v0, ""

    .line 279
    :goto_21
    iget-object v2, p1, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    const v3, 0x7f0700a8

    invoke-static {p0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 280
    iget-object v2, p1, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    const v3, 0x7f1000e7

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 281
    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v3, v4, v1, v2}, Lcom/venter/hopweb/w/base/FeedButton;->setPadding(IIII)V

    const/high16 v2, -0x1000000

    .line 282
    invoke-virtual {p1, v2}, Lcom/venter/hopweb/w/base/FeedButton;->setForegroundColor(I)V

    const-string v3, "#EBCB00"

    .line 283
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-static {p0, v3, v2}, Lcom/venter/hopweb/u/Utils;->getRippleDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/venter/hopweb/w/base/FeedButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 286
    new-instance v2, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda57;

    invoke-direct {v2, p0, v0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda57;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    :cond_60
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    sput-object p1, Lcom/venter/hopweb/EditorManager;->isRunningDatabase:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic lambda$onCreate$13(Lcom/venter/hopweb/w/base/FeedButton;)V
    .registers 2

    .line 301
    sget-object v0, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 303
    iget-object p0, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    const v0, 0x7f100209

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    const/4 p0, 0x1

    .line 304
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lcom/venter/hopweb/EditorManager;->isRunningDatabase:Ljava/lang/Boolean;

    :cond_17
    return-void
.end method

.method private synthetic lambda$onCreate$14(Landroidx/appcompat/app/AlertDialog;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 4

    .line 377
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    const-string p1, "application/zip"

    .line 378
    invoke-static {p3, p1, p0}, Lcom/venter/hopweb/u/Utils;->shareFile(Ljava/io/File;Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$onCreate$15(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 5

    .line 375
    sget-object p2, Lcom/venter/hopweb/ExplorerManager;->title:Ljava/lang/String;

    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    new-instance v1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda18;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-static {p0, p2, v0, v1}, Lcom/venter/hopweb/u/Utils;->exportProjToZip(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;Lcom/venter/filepicker/OnSelectedListener;)V

    return-void
.end method

.method private synthetic lambda$onCreate$16(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 4

    .line 384
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 385
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 386
    const-class p2, Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {p1, p0, p2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 387
    sget-object p2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    const-string v0, "projectPath"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 388
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$onCreate$17(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 4

    .line 392
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 393
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 394
    sget-object p2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    const-string v0, "projPath"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 395
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$onCreate$18(Landroid/view/View;)V
    .registers 12

    .line 333
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    const v0, 0x7f07015a

    .line 335
    invoke-static {p0, v0}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 336
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    const v1, 0x7f0502d9

    .line 337
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    const v2, 0x7f07007e

    .line 339
    invoke-static {p0, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 340
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 341
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    const v3, 0x7f0700d2

    .line 343
    invoke-static {p0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 344
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 345
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 347
    new-instance v1, Lcom/venter/hopweb/w/base/FeedButton;

    const v4, 0x7f1001f9

    const/4 v5, -0x1

    invoke-direct {v1, p0, v4, v5, v0}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    .line 349
    new-instance v0, Lcom/venter/hopweb/w/base/FeedButton;

    const v4, 0x7f1001f8

    invoke-direct {v0, p0, v4, v5, v2}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    .line 351
    new-instance v2, Lcom/venter/hopweb/w/base/FeedButton;

    const v4, 0x7f10026e

    invoke-direct {v2, p0, v4, v5, v3}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    .line 354
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 355
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 357
    new-instance v6, Landroid/widget/RelativeLayout;

    invoke-direct {v6, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 358
    invoke-virtual {v3, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 360
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 361
    new-instance v8, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v5, v9}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 363
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 364
    sget-boolean v4, Lcom/venter/hopweb/u/Vers;->isArm:Z

    if-eqz v4, :cond_80

    .line 365
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 367
    :cond_80
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 368
    invoke-virtual {v6, v7}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 370
    iget-object v4, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v5, 0x7f10021f

    invoke-virtual {v4, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v4

    .line 371
    invoke-virtual {v4, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 372
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 374
    new-instance v3, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda27;

    invoke-direct {v3, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda27;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v3}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 382
    new-instance v1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda28;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 391
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda29;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v2, v0}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string p1, "convert_app_tip_new"

    .line 397
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/TipsManager;->create(Ljava/lang/String;Landroid/content/Context;)V

    .line 398
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->convertAppTipCardview:Lcom/google/android/material/card/MaterialCardView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$onCreate$19(Landroid/view/View;)V
    .registers 1

    const/4 p0, 0x0

    .line 440
    invoke-static {p0}, Lcom/venter/hopweb/ExplorerManager;->showExplorer(Z)V

    return-void
.end method

.method static synthetic lambda$onCreate$2()V
    .registers 3

    .line 166
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    sget-object v1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    const-string v2, "editingLine"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/Editor;->gotoLine(I)V

    return-void
.end method

.method private synthetic lambda$onCreate$20(Landroid/view/View;)V
    .registers 5

    .line 448
    :try_start_0
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->findTextEdittext:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    .line 449
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4c

    .line 452
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {v0}, Lcom/venter/hopweb/w/Editor;->getString()Ljava/lang/String;

    move-result-object v0

    .line 453
    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {v1}, Lcom/venter/hopweb/w/Editor;->getSelectionEnd()I

    move-result v1

    .line 454
    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_42

    .line 456
    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v2, :cond_33

    .line 458
    new-instance p1, Lcom/venter/hopweb/EditorActivity$1FindDone;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$1FindDone;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    throw p1

    .line 460
    :cond_33
    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/venter/hopweb/w/Editor;->setSelection(II)V

    .line 461
    new-instance p1, Lcom/venter/hopweb/EditorActivity$1FindDone;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$1FindDone;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    throw p1

    .line 464
    :cond_42
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/venter/hopweb/w/Editor;->setSelection(II)V

    goto :goto_58

    .line 450
    :cond_4c
    new-instance p1, Lcom/venter/hopweb/EditorActivity$1FindDone;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$1FindDone;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    throw p1
    :try_end_52
    .catch Lcom/venter/hopweb/EditorActivity$1FindDone; {:try_start_0 .. :try_end_52} :catch_52

    :catch_52
    const p1, 0x7f100119

    .line 466
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    :goto_58
    return-void
.end method

.method private synthetic lambda$onCreate$21(Landroid/view/View;)V
    .registers 4

    .line 472
    :try_start_0
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lcom/venter/hopweb/w/Editor;->setSelection(II)V

    .line 473
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->findTextEdittext:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 474
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->replaceTextEdittext:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 475
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    .line 478
    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {v1}, Lcom/venter/hopweb/w/Editor;->getString()Ljava/lang/String;

    move-result-object v1

    .line 480
    invoke-virtual {v1, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 481
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {v0, p1}, Lcom/venter/hopweb/w/Editor;->replaceAll(Ljava/lang/String;)V

    .line 482
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    iget-object p1, p1, Lcom/venter/hopweb/w/Editor;->otce:Ltextwarrior/onTextChangeEvent;

    invoke-interface {p1}, Ltextwarrior/onTextChangeEvent;->run()V

    const p1, 0x7f100232

    .line 483
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    goto :goto_4f

    .line 476
    :cond_43
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    throw p1
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_49} :catch_49

    :catch_49
    const p1, 0x7f100098

    .line 485
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    :goto_4f
    return-void
.end method

.method private synthetic lambda$onCreate$22(Landroid/view/View;)V
    .registers 3

    .line 490
    invoke-static {}, Lcom/venter/hopweb/ExplorerManager;->importFile()V

    const-string p1, "import_button_text"

    .line 491
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/TipsManager;->create(Ljava/lang/String;Landroid/content/Context;)V

    .line 492
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->importFileMaterialCard:Lcom/google/android/material/card/MaterialCardView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 493
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->explorerImport:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method private synthetic lambda$onCreate$23()V
    .registers 3

    .line 503
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {v0}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    .line 504
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method

.method private synthetic lambda$onCreate$24(Landroid/view/View;)V
    .registers 4

    .line 528
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->searchEditText:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 529
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->searchBarLayout:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 530
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->toolsBarLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 531
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCreate$25(Landroid/view/View;)V
    .registers 4

    .line 535
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object p1, p1, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    const p1, 0x7f10010c

    .line 536
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    return-void

    .line 539
    :cond_1b
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCreate$3(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 202
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 203
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "http://"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/venter/hopweb/u/Utils;->getIpAddressString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object v0, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v0, v0, Lcom/venter/hopweb/u/Settings;->phpPort:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "url"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 204
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$onCreate$4(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 207
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "http://"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/venter/hopweb/u/Utils;->getIpAddressString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object p2, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget p2, p2, Lcom/venter/hopweb/u/Settings;->phpPort:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->copyText(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCreate$5()V
    .registers 2

    .line 221
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {v0}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    .line 222
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    const v0, 0x7f100101

    .line 223
    invoke-static {p0, v0}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void
.end method

.method private synthetic lambda$onCreate$6()V
    .registers 5

    .line 217
    sget-object v0, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v0}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->initDatabase()V

    .line 218
    sget-object v0, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sget-object v2, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    const/4 v3, 0x1

    .line 219
    invoke-virtual {v2, v3}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->createAndGetCnfPath(Z)Ljava/lang/String;

    move-result-object v2

    .line 218
    invoke-virtual {v0, v1, v2}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->startServerSafely(Landroid/os/Handler;Ljava/lang/String;)V

    .line 220
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda14;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$onCreate$7(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 3

    .line 215
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 216
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda22;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda22;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    const/4 p2, 0x0

    invoke-static {p2, p0, p1}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$onCreate$8(Lcom/venter/hopweb/w/base/FeedButton;Landroid/view/View;)V
    .registers 8

    .line 182
    new-instance p2, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p2, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 184
    new-instance v0, Lcom/venter/hopweb/w/base/FeedButton;

    const v1, 0x7f07012a

    .line 186
    invoke-static {p0, v1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const v2, 0x7f100153

    const v3, 0x7f100150

    invoke-direct {v0, p0, v2, v3, v1}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    const v1, 0x7f05001c

    .line 187
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/base/FeedButton;->setForegroundColor(I)V

    .line 188
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42a00000    # 80.0f

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1}, Lcom/venter/hopweb/w/base/FeedButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 190
    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->setPaddings(Landroid/view/View;I)V

    .line 191
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    iget-object v2, p2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object p1, p1, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 194
    sget-object v2, Lcom/venter/hopweb/EditorManager;->isRunningDatabase:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const-string v3, ":"

    const v4, 0x7f1000b7

    if-eqz v2, :cond_91

    .line 195
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 196
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->getIpAddressString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v3, v3, Lcom/venter/hopweb/u/Settings;->phpPort:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const v3, 0x7f1000e6

    .line 197
    invoke-virtual {p0, v3}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_bc

    .line 198
    :cond_91
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 199
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->getIpAddressString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v3, v3, Lcom/venter/hopweb/u/Settings;->phpPort:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 194
    :goto_bc
    invoke-virtual {p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v2, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda58;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda58;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    const v3, 0x7f10027c

    .line 201
    invoke-virtual {p1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v2, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    const v3, 0x7f1000d0

    .line 206
    invoke-virtual {p1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 210
    sget-object p1, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {p1}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->checkDatabase()Z

    move-result p1

    if-nez p1, :cond_ec

    sget-object p1, Lcom/venter/hopweb/EditorManager;->isRunningDatabase:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_ec

    .line 211
    iget-object p1, p2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 213
    :cond_ec
    invoke-virtual {p2}, Lcom/venter/hopweb/w/Dl;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 214
    new-instance p2, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v0, p2}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 228
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    const-string p1, "database_tip"

    .line 230
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/TipsManager;->create(Ljava/lang/String;Landroid/content/Context;)V

    .line 231
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->databaseTipCardview:Lcom/google/android/material/card/MaterialCardView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    return-void
.end method

.method private synthetic lambda$onCreate$9(Ljava/lang/String;Landroid/view/View;)V
    .registers 6

    .line 257
    new-instance p2, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p2, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 258
    iget-object v0, p2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f10020a

    .line 259
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f100108

    .line 260
    invoke-virtual {p0, v2}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v1, 0x7f10020e

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x104000a

    const/4 v1, 0x0

    .line 261
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 262
    invoke-virtual {p2}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$onKeyDown$55(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1538
    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->exitAndClean()V

    return-void
.end method

.method static synthetic lambda$onResume$56(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1568
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p1, p0}, Lcom/venter/hopweb/w/Editor;->setText(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$receiveIntent$49()V
    .registers 4

    .line 1412
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {v0}, Lcom/venter/hopweb/explorer/ExplorerView;->getNameFilter()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-nez v0, :cond_19

    .line 1414
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->searchBarLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1415
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->toolsBarLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1417
    :cond_19
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, v2}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setVisibility(I)V

    .line 1418
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerNoFileLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1419
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerProgressbarLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private synthetic lambda$receiveIntent$50()V
    .registers 3

    .line 1422
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setVisibility(I)V

    .line 1423
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerNoFileLayout:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1424
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerProgressbarLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private synthetic lambda$receiveIntent$51()V
    .registers 5

    .line 1427
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setVisibility(I)V

    .line 1428
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerNoFileLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1429
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerProgressbarLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1430
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v0, v0, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1432
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->backCardView:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    goto :goto_3b

    .line 1436
    :cond_34
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->backCardView:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0, v2}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    :goto_3b
    return-void
.end method

.method static synthetic lambda$receiveIntent$52(ZLjava/io/File;Landroid/view/View;)V
    .registers 3

    if-eqz p0, :cond_12

    .line 1473
    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/io/File;)Ltextwarrior/common/Language$Type;

    move-result-object p0

    sget-object p2, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    if-ne p0, p2, :cond_e

    .line 1475
    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->previewPHP(Ljava/io/File;)V

    goto :goto_15

    .line 1479
    :cond_e
    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->previewHTML(Ljava/io/File;)V

    goto :goto_15

    .line 1484
    :cond_12
    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->setFile(Ljava/io/File;)V

    :goto_15
    return-void
.end method

.method private synthetic lambda$showGitPullDialog$41(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V
    .registers 4

    .line 862
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 863
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/GitHouse;->showLinkToGitHubDialog(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showGitPullDialog$42(Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    const v0, 0x7f10011c

    .line 905
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    .line 906
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 907
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    .line 908
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    return-void
.end method

.method private synthetic lambda$showGitPullDialog$43(Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    .line 904
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda24;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showGitPullDialog$44(Ljava/lang/Exception;)V
    .registers 5

    .line 913
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 914
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100105

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 915
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v1, 0x104000a

    const/4 v2, 0x0

    .line 916
    invoke-virtual {p1, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 917
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    .line 918
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    return-void
.end method

.method private synthetic lambda$showGitPullDialog$45(Ljava/lang/Exception;)V
    .registers 3

    .line 912
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda7;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showGitPullDialog$46(Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)V
    .registers 7

    .line 901
    :try_start_0
    iget v0, p0, Lcom/venter/hopweb/EditorActivity;->taskNum:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/venter/hopweb/EditorActivity;->taskNum:I

    .line 902
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p1, v0, p2, p3, p4}, Lcom/venter/hopweb/GitHouse;->pull(Ljava/io/File;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;)V

    .line 903
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda25;

    invoke-direct {p1, p0, p5}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda25;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->runAndIfNotFrontRunWhenResume(Ljava/lang/Runnable;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_14

    goto :goto_1d

    :catch_14
    move-exception p1

    .line 911
    new-instance p2, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda26;

    invoke-direct {p2, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda26;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lcom/venter/hopweb/EditorActivity;->runAndIfNotFrontRunWhenResume(Ljava/lang/Runnable;)V

    :goto_1d
    return-void
.end method

.method private synthetic lambda$showGitPullDialog$47(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 15

    const-string p7, "$"

    .line 866
    invoke-virtual {p1, p7}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 867
    invoke-virtual {p2, p7}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 868
    invoke-virtual {p3, p7}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 869
    invoke-virtual {p4, p7}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz p1, :cond_31

    if-eqz p2, :cond_31

    if-eqz v5, :cond_31

    if-nez v4, :cond_1b

    goto :goto_31

    .line 874
    :cond_1b
    new-instance v3, Lcom/venter/hopweb/EditorActivity$4;

    invoke-direct {v3, p0, p1, p2}, Lcom/venter/hopweb/EditorActivity$4;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 897
    invoke-virtual {p5, v3}, Lcom/venter/hopweb/GitHouse;->saveCredentialsProvider(Lcom/venter/hopweb/GitHouse$CreditModel;)V

    .line 899
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;

    move-object v0, p1

    move-object v1, p0

    move-object v2, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;-><init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)V

    const/4 p2, 0x1

    invoke-static {p2, p0, p1}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    goto :goto_37

    :cond_31
    :goto_31
    const p1, 0x7f100067

    .line 872
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    :goto_37
    return-void
.end method

.method private synthetic lambda$showGitPushDialog$34(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V
    .registers 4

    .line 743
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 744
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda23;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda23;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/GitHouse;->showLinkToGitHubDialog(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showGitPushDialog$35(Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    const v0, 0x7f10011c

    .line 786
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    .line 787
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 788
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    return-void
.end method

.method private synthetic lambda$showGitPushDialog$36(Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    .line 785
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda17;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showGitPushDialog$37(Ljava/lang/Exception;)V
    .registers 5

    .line 793
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 794
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100105

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 795
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v1, 0x104000a

    const/4 v2, 0x0

    .line 796
    invoke-virtual {p1, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 797
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    .line 798
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    return-void
.end method

.method private synthetic lambda$showGitPushDialog$38(Ljava/lang/Exception;)V
    .registers 3

    .line 792
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda8;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showGitPushDialog$39(Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;)V
    .registers 14

    .line 782
    :try_start_0
    iget v0, p0, Lcom/venter/hopweb/EditorActivity;->taskNum:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/venter/hopweb/EditorActivity;->taskNum:I

    .line 783
    sget-object v2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p5}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v6

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v1 .. v6}, Lcom/venter/hopweb/GitHouse;->push(Ljava/io/File;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 785
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda55;

    invoke-direct {p1, p0, p6}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda55;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->runAndIfNotFrontRunWhenResume(Ljava/lang/Runnable;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1b} :catch_1c

    goto :goto_25

    :catch_1c
    move-exception p1

    .line 791
    new-instance p2, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda56;

    invoke-direct {p2, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda56;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lcom/venter/hopweb/EditorActivity;->runAndIfNotFrontRunWhenResume(Ljava/lang/Runnable;)V

    :goto_25
    return-void
.end method

.method private synthetic lambda$showGitPushDialog$40(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 19

    move-object v8, p0

    const-string v0, "$"

    move-object v1, p1

    .line 747
    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v2, p2

    .line 748
    invoke-virtual {p2, v0}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v3, p3

    .line 749
    invoke-virtual {p3, v0}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v3, p4

    .line 750
    invoke-virtual {p4, v0}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_39

    if-eqz v2, :cond_39

    if-eqz v5, :cond_39

    if-nez v4, :cond_20

    goto :goto_39

    .line 755
    :cond_20
    new-instance v3, Lcom/venter/hopweb/EditorActivity$3;

    invoke-direct {v3, p0, v1, v2}, Lcom/venter/hopweb/EditorActivity$3;-><init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, p5

    .line 778
    invoke-virtual {p5, v3}, Lcom/venter/hopweb/GitHouse;->saveCredentialsProvider(Lcom/venter/hopweb/GitHouse$CreditModel;)V

    .line 780
    new-instance v9, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;

    move-object v0, v9

    move-object v1, p0

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;-><init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;)V

    const/4 v0, 0x1

    invoke-static {v0, p0, v9}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    goto :goto_3f

    :cond_39
    :goto_39
    const v0, 0x7f100067

    .line 753
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    :goto_3f
    return-void
.end method

.method private receiveIntent(Landroid/content/Intent;)V
    .registers 23

    move-object/from16 v10, p0

    .line 1012
    new-instance v0, Ljava/io/File;

    const-string v1, "projectPath"

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, v10, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    .line 1013
    iput-object v0, v10, Lcom/venter/hopweb/EditorActivity;->initialExplorerDirectoryFile:Ljava/io/File;

    .line 1015
    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->editorCup:Landroid/widget/LinearLayout;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v2, v0, Lcom/venter/hopweb/databinding/EditorBinding;->toolbar:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v3, v0, Lcom/venter/hopweb/databinding/EditorBinding;->charsadderCup:Landroid/widget/LinearLayout;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v4, v0, Lcom/venter/hopweb/databinding/EditorBinding;->filesListLayout:Landroid/widget/LinearLayout;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v5, v0, Lcom/venter/hopweb/databinding/EditorBinding;->filesListHsv:Landroid/widget/HorizontalScrollView;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v6, v0, Lcom/venter/hopweb/databinding/EditorBinding;->findandreplaceCup:Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/venter/hopweb/EditorManager;->init(Lcom/venter/hopweb/EditorActivity;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/Toolbar;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;)V

    .line 1017
    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerTitle:Landroid/widget/TextView;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v2, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerPath:Landroid/widget/TextView;

    iget-object v3, v10, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v4, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorer:Landroid/widget/LinearLayout;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v5, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerPathHsv:Landroid/widget/HorizontalScrollView;

    iget-object v6, v10, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v7, v0, Lcom/venter/hopweb/databinding/EditorBinding;->blurBgView:Landroid/view/View;

    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v8, v0, Lcom/venter/hopweb/databinding/EditorBinding;->rootContentLayout:Landroid/widget/LinearLayout;

    iget-object v9, v10, Lcom/venter/hopweb/EditorActivity;->importMediaFileResultLauncher:Landroidx/activity/result/ActivityResultLauncher;

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v9}, Lcom/venter/hopweb/ExplorerManager;->init(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/io/File;Landroid/widget/LinearLayout;Landroid/widget/HorizontalScrollView;Lcom/venter/hopweb/explorer/ExplorerView;Landroid/view/View;Landroid/view/ViewGroup;Landroidx/activity/result/ActivityResultLauncher;)V

    .line 1023
    iget-object v11, v10, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v12, v10, Lcom/venter/hopweb/EditorActivity;->initialExplorerDirectoryFile:Ljava/io/File;

    new-instance v13, Lcom/venter/hopweb/EditorActivity$5;

    invoke-direct {v13, v10}, Lcom/venter/hopweb/EditorActivity$5;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    new-instance v14, Lcom/venter/hopweb/EditorActivity$6;

    invoke-direct {v14, v10}, Lcom/venter/hopweb/EditorActivity$6;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    new-instance v15, Lcom/venter/hopweb/EditorActivity$7;

    invoke-direct {v15, v10}, Lcom/venter/hopweb/EditorActivity$7;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, v10}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    new-instance v1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, v10}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda4;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    new-instance v2, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, v10}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda5;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    new-instance v3, Landroid/os/Handler;

    .line 1438
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/EditorActivity;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-boolean v4, v10, Lcom/venter/hopweb/EditorActivity;->isNightMode:Z

    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    move-object/from16 v19, v3

    move/from16 v20, v4

    .line 1023
    invoke-virtual/range {v11 .. v20}, Lcom/venter/hopweb/explorer/ExplorerView;->initialize(Ljava/io/File;Lcom/venter/hopweb/explorer/OnItemClickListener;Lcom/venter/hopweb/explorer/OnItemLongClickListener;Lcom/venter/hopweb/explorer/OnExplorerNavigateListener;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/os/Handler;Z)V

    .line 1441
    new-instance v0, Ljava/io/File;

    iget-object v1, v10, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    const-string v2, ".hopweb/autorun.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v1, 0x8

    const/4 v2, 0x0

    .line 1443
    :try_start_99
    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    check-cast v0, Lcom/google/gson/JsonObject;

    const-string v3, "title"

    .line 1444
    invoke-virtual {v0, v3}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "message"

    .line 1445
    invoke-virtual {v0, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "target"

    .line 1446
    invoke-virtual {v0, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "previewability"

    .line 1447
    invoke-virtual {v0, v6}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v0

    .line 1449
    new-instance v6, Ljava/io/File;

    iget-object v7, v10, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1450
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_119

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_119

    if-eqz v0, :cond_ed

    .line 1457
    invoke-static {v6}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/io/File;)Ltextwarrior/common/Language$Type;

    move-result-object v5

    .line 1459
    sget-object v7, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    if-eq v5, v7, :cond_ed

    sget-object v7, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    if-eq v5, v7, :cond_ed

    move v0, v2

    .line 1467
    :cond_ed
    iget-object v5, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v5, v5, Lcom/venter/hopweb/databinding/EditorBinding;->autoRunTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1468
    iget-object v3, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v3, v3, Lcom/venter/hopweb/databinding/EditorBinding;->autoRunMsgTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1470
    iget-object v3, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v3, v3, Lcom/venter/hopweb/databinding/EditorBinding;->startAutoRunCardView:Lcom/google/android/material/card/MaterialCardView;

    new-instance v4, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda6;

    invoke-direct {v4, v0, v6}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda6;-><init>(ZLjava/io/File;)V

    invoke-virtual {v3, v4}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1487
    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->editorNoFileTextview:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1488
    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->autoRunLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1489
    invoke-static {v2}, Lcom/venter/hopweb/ExplorerManager;->hideExplorer(Z)V

    goto :goto_12d

    .line 1452
    :cond_119
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
    :try_end_11f
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_11f} :catch_11f

    .line 1493
    :catch_11f
    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->editorNoFileTextview:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1494
    iget-object v0, v10, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->autoRunLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_12d
    return-void
.end method

.method private showGitPullDialog()V
    .registers 14

    .line 807
    new-instance v6, Lcom/venter/hopweb/GitHouse;

    invoke-direct {v6, p0}, Lcom/venter/hopweb/GitHouse;-><init>(Landroid/content/Context;)V

    .line 809
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 810
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 812
    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 813
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 815
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 816
    invoke-static {p0, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v3, v5}, Lcom/venter/hopweb/u/Utils;->setPaddings(Landroid/view/View;I)V

    .line 817
    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x1

    invoke-direct {v5, v8, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 818
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 819
    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 821
    new-instance v1, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;-><init>(Landroid/content/Context;)V

    .line 822
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 823
    invoke-static {p0, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->setMargins(Landroid/view/View;I)V

    .line 825
    new-instance v2, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v4, 0x7f100273

    const/4 v5, 0x0

    .line 826
    invoke-virtual {v2, v8, v5, v4, v5}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 828
    new-instance v4, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v4, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v7, 0x7f1001fb

    .line 829
    invoke-virtual {v4, v8, v5, v7, v5}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 831
    new-instance v7, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v7, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v9, 0x7f100090

    .line 832
    invoke-virtual {v7, v8, v5, v9, v5}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 834
    :try_start_65
    iget-object v9, v7, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    sget-object v10, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v6, v10}, Lcom/venter/hopweb/GitHouse;->getBranchFirst(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_70} :catch_70

    .line 838
    :catch_70
    new-instance v9, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v9, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v10, 0x7f10022b

    .line 839
    invoke-virtual {v9, v8, v5, v10, v5}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 841
    :try_start_7b
    iget-object v10, v9, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    sget-object v11, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v6, v11}, Lcom/venter/hopweb/GitHouse;->getRemoteNameFirst(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_86} :catch_86

    .line 845
    :catch_86
    invoke-virtual {v6}, Lcom/venter/hopweb/GitHouse;->readCredentialsProvider()Lcom/venter/hopweb/GitHouse$CreditModel;

    move-result-object v10

    if-eqz v10, :cond_9e

    .line 847
    iget-object v11, v2, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v10}, Lcom/venter/hopweb/GitHouse$CreditModel;->getUsername()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 848
    iget-object v11, v4, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v10}, Lcom/venter/hopweb/GitHouse$CreditModel;->getPassword()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 851
    :cond_9e
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 852
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 853
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 854
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 856
    new-instance v3, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v3, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 857
    iget-object v10, v3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v11, 0x7f100222

    invoke-virtual {v10, v11}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v10

    .line 858
    invoke-virtual {v10, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v10, 0x104000a

    .line 859
    invoke-virtual {v0, v10, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 860
    invoke-virtual {v3}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v10

    .line 861
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0, v10, v6}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda33;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;)V

    invoke-virtual {v1, v0}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 865
    invoke-virtual {v10, v8}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v8

    new-instance v11, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;

    move-object v0, v11

    move-object v1, p0

    move-object v3, v4

    move-object v4, v7

    move-object v5, v9

    move-object v7, v10

    invoke-direct/range {v0 .. v7}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;-><init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v8, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showGitPushDialog()V
    .registers 15

    .line 682
    new-instance v6, Lcom/venter/hopweb/GitHouse;

    invoke-direct {v6, p0}, Lcom/venter/hopweb/GitHouse;-><init>(Landroid/content/Context;)V

    .line 684
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 685
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 687
    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 688
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 690
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 691
    invoke-static {p0, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v3, v5}, Lcom/venter/hopweb/u/Utils;->setPaddings(Landroid/view/View;I)V

    .line 692
    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x1

    invoke-direct {v5, v8, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 693
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 695
    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 697
    new-instance v1, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;-><init>(Landroid/content/Context;)V

    .line 698
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 699
    invoke-static {p0, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->setMargins(Landroid/view/View;I)V

    .line 701
    new-instance v2, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v4, 0x7f100273

    const/4 v5, 0x0

    .line 702
    invoke-virtual {v2, v8, v5, v4, v5}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 704
    new-instance v4, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v4, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v7, 0x7f1001fb

    .line 705
    invoke-virtual {v4, v8, v5, v7, v5}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 707
    new-instance v7, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v7, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v9, 0x7f100090

    .line 708
    invoke-virtual {v7, v8, v5, v9, v5}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 710
    :try_start_65
    iget-object v9, v7, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    sget-object v10, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v6, v10}, Lcom/venter/hopweb/GitHouse;->getBranchFirst(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_70} :catch_70

    .line 714
    :catch_70
    new-instance v9, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v9, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v10, 0x7f10022b

    .line 715
    invoke-virtual {v9, v8, v5, v10, v5}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 717
    :try_start_7b
    iget-object v10, v9, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    sget-object v11, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v6, v11}, Lcom/venter/hopweb/GitHouse;->getRemoteNameFirst(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_86} :catch_86

    .line 721
    :catch_86
    new-instance v10, Landroid/widget/CheckBox;

    invoke-direct {v10, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const v11, 0x7f100121

    .line 722
    invoke-virtual {v10, v11}, Landroid/widget/CheckBox;->setText(I)V

    const/4 v11, 0x0

    .line 723
    invoke-virtual {v10, v11}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 725
    invoke-virtual {v6}, Lcom/venter/hopweb/GitHouse;->readCredentialsProvider()Lcom/venter/hopweb/GitHouse$CreditModel;

    move-result-object v11

    if-eqz v11, :cond_ad

    .line 727
    iget-object v12, v2, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v11}, Lcom/venter/hopweb/GitHouse$CreditModel;->getUsername()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 728
    iget-object v12, v4, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v11}, Lcom/venter/hopweb/GitHouse$CreditModel;->getPassword()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 731
    :cond_ad
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 732
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 733
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 734
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 735
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 737
    new-instance v3, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v3, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 738
    iget-object v11, v3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v12, 0x7f100223

    invoke-virtual {v11, v12}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v11

    .line 739
    invoke-virtual {v11, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v11, 0x104000a

    .line 740
    invoke-virtual {v0, v11, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 741
    invoke-virtual {v3}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v11

    .line 742
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, v11, v6}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda9;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;)V

    invoke-virtual {v1, v0}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 746
    invoke-virtual {v11, v8}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v12

    new-instance v13, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;

    move-object v0, v13

    move-object v1, p0

    move-object v3, v4

    move-object v4, v7

    move-object v5, v9

    move-object v7, v10

    move-object v8, v11

    invoke-direct/range {v0 .. v8}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;-><init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public explorerOnClick(Landroid/view/View;)V
    .registers 12

    .line 547
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0800ca

    const/4 v1, 0x0

    if-eq p1, v0, :cond_131

    const v0, 0x7f0800d3

    if-eq p1, v0, :cond_117

    packed-switch p1, :pswitch_data_136

    goto/16 :goto_134

    .line 558
    :pswitch_14
    invoke-static {}, Lcom/venter/hopweb/ExplorerManager;->createNewFile()V

    goto/16 :goto_134

    .line 561
    :pswitch_19
    invoke-static {}, Lcom/venter/hopweb/ExplorerManager;->importFile()V

    goto/16 :goto_134

    .line 564
    :pswitch_1e
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-ge p1, v0, :cond_2e

    .line 565
    new-instance p1, Lcom/venter/hopweb/GitHouse;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/GitHouse;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/venter/hopweb/GitHouse;->showAndroidLowVersionDialog()V

    goto/16 :goto_134

    .line 569
    :cond_2e
    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    const-string v1, ".git"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_ec

    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 570
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_ec

    .line 571
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    const v0, 0x7f070097

    .line 573
    invoke-static {p0, v0}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const v1, 0x7f0502d9

    .line 574
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    const v2, 0x7f070131

    .line 576
    invoke-static {p0, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 577
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    const v3, 0x7f070130

    .line 579
    invoke-static {p0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 580
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 582
    new-instance v1, Lcom/venter/hopweb/w/base/FeedButton;

    const v4, 0x7f1000c1

    const/4 v5, -0x1

    invoke-direct {v1, p0, v4, v5, v0}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    .line 585
    new-instance v0, Lcom/venter/hopweb/w/base/FeedButton;

    const v4, 0x7f100223

    invoke-direct {v0, p0, v4, v5, v2}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    .line 588
    new-instance v2, Lcom/venter/hopweb/w/base/FeedButton;

    const v4, 0x7f100222

    invoke-direct {v2, p0, v4, v5, v3}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    .line 591
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 592
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 594
    new-instance v6, Landroid/widget/RelativeLayout;

    invoke-direct {v6, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 595
    invoke-virtual {v3, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 597
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 598
    new-instance v8, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v5, v9}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 599
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 600
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 601
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 602
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 603
    invoke-virtual {v6, v7}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 605
    iget-object v4, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v5, 0x7f100128

    invoke-virtual {v4, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v4

    .line 606
    invoke-virtual {v4, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 607
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 609
    new-instance v3, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda31;

    invoke-direct {v3, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda31;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {v1, v3}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 644
    new-instance v1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda32;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 653
    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda34;-><init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v2, v0}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_134

    .line 662
    :cond_ec
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 663
    iget-object v0, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f10021d

    .line 664
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f100152

    .line 665
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda35;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    const v2, 0x104000a

    .line 666
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 674
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 675
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_134

    .line 552
    :cond_117
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->toolsBarLayout:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 553
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->searchEditText:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 554
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->searchBarLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_134

    .line 549
    :cond_131
    invoke-static {v1}, Lcom/venter/hopweb/ExplorerManager;->hideExplorer(Z)V

    :goto_134
    return-void

    nop

    :pswitch_data_136
    .packed-switch 0x7f0800cc
        :pswitch_1e
        :pswitch_19
        :pswitch_14
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 14

    .line 81
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 83
    invoke-virtual {p0}, Lcom/venter/hopweb/EditorActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/EditorBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/EditorBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    .line 84
    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/EditorBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->setContentView(Landroid/view/View;)V

    .line 86
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->toolbar:Landroidx/appcompat/widget/Toolbar;

    iget v0, p0, Lcom/venter/hopweb/EditorActivity;->statusBarHeight:I

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, v1, v1}, Landroidx/appcompat/widget/Toolbar;->setPadding(IIII)V

    .line 87
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/EditorActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 89
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    .line 91
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->explorerContentLayout:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/venter/hopweb/EditorActivity;->statusBarHeight:I

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    add-int/2addr v0, v3

    invoke-virtual {p1, v1, v0, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 92
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->explorer:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$1;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    invoke-static {}, Lcom/venter/hopweb/u/StyleTable;->sortAll()V

    .line 100
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    invoke-static {}, Lcom/venter/hopweb/u/StyleTable;->getAll()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/venter/hopweb/u/Vers;->cssNames:[Ljava/lang/String;

    .line 102
    new-instance p1, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {p1}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda38;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    .line 103
    invoke-virtual {p0, p1, v0}, Lcom/venter/hopweb/EditorActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity;->importMediaFileResultLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 153
    invoke-virtual {p0}, Lcom/venter/hopweb/EditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->receiveIntent(Landroid/content/Intent;)V

    .line 154
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    const/4 v0, 0x0

    if-eqz p1, :cond_cb

    .line 155
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    const-string v3, "projectFile"

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    .line 156
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    const-string v3, "nowProjectFile"

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity;->initialExplorerDirectoryFile:Ljava/io/File;

    .line 157
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    sput-object p1, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    .line 158
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v3, p0, Lcom/venter/hopweb/EditorActivity;->initialExplorerDirectoryFile:Ljava/io/File;

    invoke-virtual {p1, v3, v0}, Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V

    .line 159
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    const-string v3, "filesList"

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_cb

    .line 160
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 161
    sput-object v0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    .line 162
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 163
    invoke-static {v3}, Lcom/venter/hopweb/EditorManager;->addFile(Ljava/io/File;)Lcom/venter/hopweb/EditorManager$FileItemCard;

    goto :goto_a9

    .line 165
    :cond_b9
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    const-string v3, "editingFile"

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    new-instance v3, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda43;

    invoke-direct {v3}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda43;-><init>()V

    invoke-static {p1, v3}, Lcom/venter/hopweb/EditorManager;->setFile(Ljava/io/File;Ljava/lang/Runnable;)V

    .line 171
    :cond_cb
    sget-object p1, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget-boolean p1, p1, Lcom/venter/hopweb/u/Settings;->autoStartPHP:Z

    const/high16 v3, 0x42a00000    # 80.0f

    const/high16 v4, 0x41400000    # 12.0f

    const/4 v5, 0x1

    const/high16 v6, 0x41f00000    # 30.0f

    const/4 v7, -0x1

    if-eqz p1, :cond_209

    .line 172
    new-instance p1, Lcom/venter/hopweb/w/base/FeedButton;

    const v8, 0x7f07008e

    .line 173
    invoke-static {p0, v8}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const v9, 0x7f10020b

    invoke-direct {p1, p0, v9, v7, v8}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    .line 174
    iget-object v8, p1, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    iget-object v8, p1, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 176
    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {p1, v8, v9, v1, v10}, Lcom/venter/hopweb/w/base/FeedButton;->setPadding(IIII)V

    .line 177
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v8}, Lcom/venter/hopweb/w/base/FeedButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    invoke-virtual {p1, v7}, Lcom/venter/hopweb/w/base/FeedButton;->setForegroundColor(I)V

    const-string v8, "#48A811"

    .line 179
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-static {p0, v8, v7}, Lcom/venter/hopweb/u/Utils;->getRippleDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v8

    invoke-virtual {p1, v8}, Lcom/venter/hopweb/w/base/FeedButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 181
    new-instance v8, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda45;

    invoke-direct {v8, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda45;-><init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V

    invoke-virtual {p1, v8}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    sget-object v8, Lcom/venter/hopweb/u/Vers;->phpServerHelper:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    if-eqz v8, :cond_14c

    sget-object v8, Lcom/venter/hopweb/u/Vers;->phpServerHelper:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {v8}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->getProjectDir()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_159

    .line 236
    :cond_14c
    new-instance v8, Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    invoke-virtual {p0}, Lcom/venter/hopweb/EditorActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    iget-object v10, p0, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    invoke-direct {v8, v9, v10}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;-><init>(Landroid/content/Context;Ljava/io/File;)V

    sput-object v8, Lcom/venter/hopweb/u/Vers;->phpServerHelper:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    .line 237
    :cond_159
    sget-object v8, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    if-eqz v8, :cond_173

    sget-object v8, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v8}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getProjectDir()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_180

    .line 238
    :cond_173
    new-instance v8, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {p0}, Lcom/venter/hopweb/EditorActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    iget-object v10, p0, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    invoke-direct {v8, v9, v10}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;-><init>(Landroid/content/Context;Ljava/io/File;)V

    sput-object v8, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    .line 239
    :cond_180
    sget-object v8, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-nez v8, :cond_1a1

    .line 241
    sget-object v8, Lcom/venter/hopweb/u/Vers;->phpServerHelper:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

    new-instance v9, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v10, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda46;

    invoke-direct {v10, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda46;-><init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V

    invoke-virtual {v8, v9, v10}, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->startServer(Landroid/os/Handler;Ljava/lang/Runnable;)V

    .line 265
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    sput-object v8, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    .line 268
    :cond_1a1
    sget-object v8, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    new-instance v9, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda47;

    invoke-direct {v9, p0, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda47;-><init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V

    invoke-virtual {v8, v9}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->setErrorRunnable(Ljava/lang/Runnable;)V

    .line 300
    sget-object v8, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    new-instance v9, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda48;

    invoke-direct {v9, p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda48;-><init>(Lcom/venter/hopweb/w/base/FeedButton;)V

    invoke-virtual {v8, v9}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->setRunRunnable(Ljava/lang/Runnable;)V

    .line 308
    sget-object v8, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_1ce

    sget-object v8, Lcom/venter/hopweb/EditorManager;->isRunningDatabase:Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_1ce

    .line 310
    sget-object v8, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v8}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getRunRunnable()Ljava/lang/Runnable;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/Runnable;->run()V

    .line 313
    :cond_1ce
    sget-object v8, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v8}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->checkDatabase()Z

    move-result v8

    if-eqz v8, :cond_1fb

    sget-object v8, Lcom/venter/hopweb/EditorManager;->isRunningDatabase:Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-nez v8, :cond_1fb

    .line 315
    sget-object v8, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    new-instance v9, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sget-object v10, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    .line 316
    invoke-virtual {v10, v5}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->createAndGetCnfPath(Z)Ljava/lang/String;

    move-result-object v10

    .line 315
    invoke-virtual {v8, v9, v10}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->startServerSafely(Landroid/os/Handler;Ljava/lang/String;)V

    .line 317
    sget-object v8, Lcom/venter/hopweb/u/Vers;->databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

    invoke-virtual {v8}, Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;->getRunRunnable()Ljava/lang/Runnable;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/Runnable;->run()V

    .line 320
    :cond_1fb
    iget-object v8, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v8, v8, Lcom/venter/hopweb/databinding/EditorBinding;->serverInfLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v8, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 321
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->serverInfLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 323
    :cond_209
    new-instance p1, Lcom/venter/hopweb/w/base/FeedButton;

    const v8, 0x7f07012f

    .line 324
    invoke-static {p0, v8}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const v9, 0x7f100221

    invoke-direct {p1, p0, v9, v7, v8}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    .line 325
    iget-object v8, p1, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    iget-object v8, p1, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 327
    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v4, v8, v1, v2}, Lcom/venter/hopweb/w/base/FeedButton;->setPadding(IIII)V

    .line 328
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2}, Lcom/venter/hopweb/w/base/FeedButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    invoke-virtual {p1, v7}, Lcom/venter/hopweb/w/base/FeedButton;->setForegroundColor(I)V

    const-string v2, "#D97B00"

    .line 330
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {p0, v2, v7}, Lcom/venter/hopweb/u/Utils;->getRippleDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/venter/hopweb/w/base/FeedButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 332
    new-instance v2, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda49;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda49;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p1, v2}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 400
    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v2, v2, Lcom/venter/hopweb/databinding/EditorBinding;->shareLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p1, "convert_app_tip_new"

    .line 402
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/TipsManager;->has(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_27c

    sget-boolean p1, Lcom/venter/hopweb/u/Vers;->isArm:Z

    if-eqz p1, :cond_27c

    .line 403
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->convertAppTipCardview:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {p1, v1}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    :cond_27c
    const-string p1, "database_tip"

    .line 405
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/TipsManager;->has(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_28f

    sget-boolean p1, Lcom/venter/hopweb/u/Vers;->isArm64:Z

    if-eqz p1, :cond_28f

    .line 406
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->databaseTipCardview:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {p1, v1}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    :cond_28f
    const/high16 p1, 0x42200000    # 40.0f

    .line 411
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/16 v2, 0x8

    new-array v3, v2, [F

    const/4 v4, 0x0

    aput v4, v3, v1

    aput v4, v3, v5

    const/4 v7, 0x2

    aput p1, v3, v7

    const/4 v7, 0x3

    aput p1, v3, v7

    const/4 v7, 0x4

    aput p1, v3, v7

    const/4 v7, 0x5

    aput p1, v3, v7

    const/4 p1, 0x6

    aput v4, v3, p1

    const/4 p1, 0x7

    aput v4, v3, p1

    .line 413
    new-instance p1, Landroid/graphics/drawable/shapes/RoundRectShape;

    invoke-direct {p1, v3, v0, v0}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    .line 415
    new-instance v3, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/ShapeDrawable;-><init>()V

    .line 416
    invoke-virtual {v3, p1}, Landroid/graphics/drawable/ShapeDrawable;->setShape(Landroid/graphics/drawable/shapes/Shape;)V

    .line 417
    invoke-virtual {v3}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object p1

    const v4, 0x7f05001f

    invoke-static {p0, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 418
    invoke-virtual {v3}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object p1

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 419
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    const v4, 0x7f0502e2

    .line 420
    invoke-static {p0, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-direct {p1, v4, v3, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 423
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 424
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 426
    invoke-static {p0, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    .line 427
    invoke-static {p0, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 424
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 428
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 429
    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 430
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const p1, 0x3f4ccccd    # 0.8f

    .line 431
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    const p1, 0x7f0700f4

    .line 433
    invoke-static {p0, p1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const v3, 0x7f05001c

    .line 434
    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 436
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 438
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->leftSideLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 440
    new-instance p1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda50;

    invoke-direct {p1}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda50;-><init>()V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 443
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->findNextButton:Landroid/widget/Button;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda51;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda51;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 470
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->replaceAllButton:Landroid/widget/Button;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda52;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda52;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 489
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->importFileMaterialCard:Lcom/google/android/material/card/MaterialCardView;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda39;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string p1, "import_button_text"

    .line 496
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/TipsManager;->has(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_368

    .line 498
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->importFileMaterialCard:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {p1, v2}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 499
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->explorerImport:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 502
    :cond_368
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda40;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p1, v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 507
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->searchEditText:Landroid/widget/EditText;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$2;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$2;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 527
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->closeSearchImageView:Landroid/widget/ImageView;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda41;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda41;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 534
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/EditorBinding;->backCardView:Lcom/google/android/material/card/MaterialCardView;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda42;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda42;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 542
    sget-object p1, Lcom/venter/hopweb/u/ProjectHelper;->Companion:Lcom/venter/hopweb/u/ProjectHelper$Companion;

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->projectFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Lcom/venter/hopweb/u/ProjectHelper$Companion;->record(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 7

    .line 1580
    sput-object p1, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    .line 1581
    invoke-virtual {p0}, Lcom/venter/hopweb/EditorActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/high16 v1, 0x7f0d0000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 v0, 0x0

    move v1, v0

    .line 1582
    :goto_d
    invoke-interface {p1}, Landroid/view/Menu;->size()I

    move-result v2

    if-ge v1, v2, :cond_2f

    .line 1583
    invoke-interface {p1, v1}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_2c

    .line 1585
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    const v3, 0x7f05001c

    .line 1586
    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 1590
    :cond_2f
    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setOptionsMenuVisibility(Z)V

    .line 1592
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    const/4 v0, 0x1

    if-eqz p1, :cond_3d

    .line 1593
    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setOptionsMenuVisibility(Z)V

    .line 1594
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->controlOptionsMenu()V

    :cond_3d
    return v0
.end method

.method protected onDestroy()V
    .registers 2

    .line 1611
    invoke-super {p0}, Lcom/venter/hopweb/BaseActivity;->onDestroy()V

    const/4 v0, 0x0

    .line 1612
    sput-object v0, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    .line 1613
    sput-object v0, Lcom/venter/hopweb/EditorManager;->charsAdder:Lcom/venter/hopweb/w/CharsAdder;

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 6

    const/4 p2, 0x4

    const/4 v0, 0x1

    if-ne p1, p2, :cond_52

    .line 1525
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-boolean p1, p1, Lcom/venter/hopweb/u/Vers;->isPlayingExplorerAnim:Z

    if-eqz p1, :cond_b

    return v0

    .line 1528
    :cond_b
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_18

    const/4 p1, 0x0

    .line 1529
    invoke-static {p1}, Lcom/venter/hopweb/ExplorerManager;->hideExplorer(Z)V

    goto :goto_52

    .line 1530
    :cond_18
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    if-eqz p1, :cond_20

    .line 1531
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->closeFile()Z

    goto :goto_52

    .line 1533
    :cond_20
    iget p1, p0, Lcom/venter/hopweb/EditorActivity;->taskNum:I

    if-lez p1, :cond_4f

    .line 1534
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 1535
    iget-object p2, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f10025d

    invoke-virtual {p2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const v1, 0x7f100224

    .line 1536
    invoke-virtual {p2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda30;-><init>(Lcom/venter/hopweb/EditorActivity;)V

    const v2, 0x7f1000ba

    .line 1537
    invoke-virtual {p2, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 1540
    invoke-virtual {p2, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1541
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_52

    .line 1543
    :cond_4f
    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity;->exitAndClean()V

    :cond_52
    :goto_52
    return v0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 1005
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 1006
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    if-nez v0, :cond_8

    return-void

    .line 1008
    :cond_8
    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity;->receiveIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onResume()V
    .registers 5

    .line 1552
    invoke-super {p0}, Lcom/venter/hopweb/BaseActivity;->onResume()V

    const-string v0, "preview_button_text"

    .line 1554
    invoke-static {v0, p0}, Lcom/venter/hopweb/u/TipsManager;->has(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_22

    sget-object v0, Lcom/venter/hopweb/EditorManager;->charsAdder:Lcom/venter/hopweb/w/CharsAdder;

    if-eqz v0, :cond_22

    sget-object v0, Lcom/venter/hopweb/EditorManager;->charsAdder:Lcom/venter/hopweb/w/CharsAdder;

    iget-object v0, v0, Lcom/venter/hopweb/w/CharsAdder;->previewTipTextView:Landroid/widget/TextView;

    .line 1556
    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_22

    .line 1557
    sget-object v0, Lcom/venter/hopweb/EditorManager;->charsAdder:Lcom/venter/hopweb/w/CharsAdder;

    iget-object v0, v0, Lcom/venter/hopweb/w/CharsAdder;->previewTipTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1560
    :cond_22
    sget-boolean v0, Lcom/venter/hopweb/EditorManager;->isSaved:Z

    if-eqz v0, :cond_5f

    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    if-eqz v0, :cond_5f

    .line 1562
    :try_start_2a
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 1563
    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {v1}, Lcom/venter/hopweb/w/Editor;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5f

    .line 1564
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 1565
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f1000fa

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    const v3, 0x7f1000f9

    .line 1566
    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda11;

    invoke-direct {v3, v0}, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    const v0, 0x1040013

    .line 1567
    invoke-virtual {v2, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1570
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_5f} :catch_5f

    :catch_5f
    :cond_5f
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 977
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 979
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    if-eqz p1, :cond_e

    sget-boolean p1, Lcom/venter/hopweb/EditorManager;->isSaved:Z

    if-nez p1, :cond_e

    .line 981
    :try_start_b
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->save()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_e} :catch_e

    .line 987
    :catch_e
    :cond_e
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    sput-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    .line 988
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    const-string v0, "projectFile"

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 989
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v0, v0, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    const-string v1, "nowProjectFile"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 990
    sget-object p1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    if-eqz p1, :cond_79

    sget-object p1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_79

    .line 991
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 992
    sget-object v0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_52

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 993
    iget-object v1, v1, Lcom/venter/hopweb/EditorManager$FileItemCard;->file:Ljava/io/File;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_40

    .line 995
    :cond_52
    sget-object v0, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    const-string v1, "filesList"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 996
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    if-eqz p1, :cond_79

    .line 997
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    const-string v0, "editingFile"

    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 998
    sget-object p1, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {v0}, Lcom/venter/hopweb/w/Editor;->getCaretRow()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "editingLine"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_79
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 2

    .line 1601
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_15

    .line 1604
    sget-object p1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    if-eqz p1, :cond_11

    sget-object p1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_15

    :cond_11
    const/4 p1, 0x0

    .line 1605
    invoke-static {p1}, Lcom/venter/hopweb/ExplorerManager;->showExplorer(Z)V

    :cond_15
    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass1 (com.venter.hopweb.EditorActivity$1)
.class Lcom/venter/hopweb/EditorActivity$1;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    .line 92
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$1;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.C1FindDone (com.venter.hopweb.EditorActivity$1FindDone)
.class Lcom/venter/hopweb/EditorActivity$1FindDone;
.super Ljava/lang/Exception;
.source "EditorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "FindDone"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    .line 444
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$1FindDone;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass2 (com.venter.hopweb.EditorActivity$2)
.class Lcom/venter/hopweb/EditorActivity$2;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    .line 507
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$2;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 515
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$2;->this$0:Lcom/venter/hopweb/EditorActivity;

    iget-object p2, p2, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object p2, p2, Lcom/venter/hopweb/databinding/EditorBinding;->searchBarLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p2

    if-nez p2, :cond_25

    .line 517
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$2;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p2}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object p2

    iget-object p3, p0, Lcom/venter/hopweb/EditorActivity$2;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p3}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object p3

    iget-object p3, p3, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass3 (com.venter.hopweb.EditorActivity$3)
.class Lcom/venter/hopweb/EditorActivity$3;
.super Lcom/venter/hopweb/GitHouse$CreditModel;
.source "EditorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity;->showGitPushDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/EditorActivity;

.field final synthetic val$password:Ljava/lang/String;

.field final synthetic val$username:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 755
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$3;->this$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$3;->val$username:Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$3;->val$password:Ljava/lang/String;

    invoke-direct {p0}, Lcom/venter/hopweb/GitHouse$CreditModel;-><init>()V

    return-void
.end method


# virtual methods
.method public getPassword()Ljava/lang/String;
    .registers 2

    .line 770
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$3;->val$password:Ljava/lang/String;

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .registers 2

    .line 759
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$3;->val$username:Ljava/lang/String;

    return-object v0
.end method

.method public setPassword(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public setUsername(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass4 (com.venter.hopweb.EditorActivity$4)
.class Lcom/venter/hopweb/EditorActivity$4;
.super Lcom/venter/hopweb/GitHouse$CreditModel;
.source "EditorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity;->showGitPullDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/EditorActivity;

.field final synthetic val$password:Ljava/lang/String;

.field final synthetic val$username:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 874
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$4;->this$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$4;->val$username:Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$4;->val$password:Ljava/lang/String;

    invoke-direct {p0}, Lcom/venter/hopweb/GitHouse$CreditModel;-><init>()V

    return-void
.end method


# virtual methods
.method public getPassword()Ljava/lang/String;
    .registers 2

    .line 889
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$4;->val$password:Ljava/lang/String;

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .registers 2

    .line 878
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$4;->val$username:Ljava/lang/String;

    return-object v0
.end method

.method public setPassword(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public setUsername(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass5 (com.venter.hopweb.EditorActivity$5)
.class Lcom/venter/hopweb/EditorActivity$5;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Lcom/venter/hopweb/explorer/OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity;->receiveIntent(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public static synthetic $r8$lambda$LTJPzGx8AMhoJKS9TLoPdbWMW-Y(Lcom/venter/hopweb/EditorActivity$5;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/EditorActivity$5;->lambda$onClick$0(Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    .line 1023
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 4

    if-nez p3, :cond_6

    .line 1056
    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->setFile(Ljava/io/File;)V

    goto :goto_b

    .line 1058
    :cond_6
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->openFile(Ljava/io/File;Landroid/content/Context;)V

    :goto_b
    return-void
.end method

.method static synthetic lambda$onClick$1(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1068
    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->setFile(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public onClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)V
    .registers 7

    const/4 v0, 0x0

    if-nez p2, :cond_56

    .line 1026
    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v1}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object v1

    iget-object v1, v1, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v2}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetprojectFile(Lcom/venter/hopweb/EditorActivity;)Ljava/io/File;

    move-result-object v2

    .line 1027
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 1026
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_56

    .line 1030
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p1}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 1031
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    const p2, 0x7f10010c

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    return-void

    .line 1034
    :cond_40
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p1}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object p1

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p2}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object p2

    iget-object p2, p2, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 1038
    :cond_56
    new-instance v1, Ljava/io/File;

    aget-object p1, p1, p2

    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1039
    invoke-static {v1}, Lcom/venter/hopweb/u/Utils;->isBitmapPicture(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_80

    .line 1040
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    const-class v0, Lcom/venter/hopweb/ImageActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "file"

    .line 1041
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1042
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/EditorActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_129

    .line 1043
    :cond_80
    invoke-static {v1}, Lcom/venter/hopweb/u/Utils;->isWebPicture(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_b2

    .line 1044
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    const-class v0, Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1045
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "file://"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->encodeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "url"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1046
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/EditorActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_129

    .line 1048
    :cond_b2
    invoke-static {v1}, Lcom/venter/hopweb/u/Utils;->isBinaryFile(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_ef

    .line 1049
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p1, p2}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 1050
    iget-object p2, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v0, 0x7f10013a

    invoke-virtual {p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v3, 0x7f1001f4

    .line 1052
    invoke-virtual {v2, v3}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v3, 0x7f1001f2

    .line 1053
    invoke-virtual {v2, v3}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-instance v2, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/EditorActivity$5;Ljava/io/File;)V

    .line 1051
    invoke-virtual {p2, v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1061
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_129

    .line 1063
    :cond_ef
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide p1

    const-wide/32 v2, 0x7a120

    cmp-long p1, p1, v2

    if-lez p1, :cond_126

    .line 1064
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$5;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p1, p2}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 1065
    iget-object p2, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f1000fb

    invoke-virtual {p2, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const v2, 0x7f100261

    .line 1066
    invoke-virtual {p2, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v2, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda1;-><init>(Ljava/io/File;)V

    const v1, 0x104000a

    .line 1067
    invoke-virtual {p2, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const/high16 v1, 0x1040000

    .line 1070
    invoke-virtual {p2, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1071
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_129

    .line 1073
    :cond_126
    invoke-static {v1}, Lcom/venter/hopweb/EditorManager;->setFile(Ljava/io/File;)V

    :goto_129
    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$5$$ExternalSyntheticLambda0 (com.venter.hopweb.EditorActivity$5$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity$5;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity$5;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/EditorActivity$5;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/EditorActivity$5;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/EditorActivity$5;->$r8$lambda$LTJPzGx8AMhoJKS9TLoPdbWMW-Y(Lcom/venter/hopweb/EditorActivity$5;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$5$$ExternalSyntheticLambda1 (com.venter.hopweb.EditorActivity$5$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda1;->f$0:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$5$$ExternalSyntheticLambda1;->f$0:Ljava/io/File;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/EditorActivity$5;->lambda$onClick$1(Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass6 (com.venter.hopweb.EditorActivity$6)
.class Lcom/venter/hopweb/EditorActivity$6;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Lcom/venter/hopweb/explorer/OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity;->receiveIntent(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public static synthetic $r8$lambda$6s6Mr3P2osT2FJQuORVITdJ8NWw(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/EditorActivity$6;->lambda$onLongClick$5(Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$AavJ5Io3DToyuN8pQft09lU5sk8(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/EditorActivity$6;->lambda$onLongClick$4(Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WCXpYduUj4sSc0LVnEY5aNwy7-I(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity$6;->lambda$onLongClick$0(Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bb9VJWGxB6W50PkRU-3Cd2X7rTI(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/EditorActivity$6;->lambda$onLongClick$3(Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lxrEcSJZOyqp8M2OyR1YjY9RDxc(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/EditorActivity$6;->lambda$onLongClick$2(Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$s_W1WGvkwxfqVpel14L5oVzbK_g(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/EditorActivity$6;->lambda$onLongClick$1(Ljava/io/File;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    .line 1078
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onLongClick$0(Ljava/io/File;)V
    .registers 3

    .line 1107
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->openFile(Ljava/io/File;Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$onLongClick$1(Ljava/io/File;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 7

    .line 1126
    new-instance p4, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p4, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1127
    invoke-virtual {p4}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_37

    .line 1128
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const p2, 0x7f100130

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    goto :goto_5e

    .line 1130
    :cond_37
    invoke-virtual {p3}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1131
    invoke-virtual {p1, p4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_52

    .line 1132
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p1}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    .line 1133
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const p2, 0x7f10011c

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    goto :goto_5e

    .line 1135
    :cond_52
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance p2, Ljava/io/IOException;

    const-string p3, "Can\'t rename file."

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_5e
    return-void
.end method

.method private synthetic lambda$onLongClick$2(Ljava/io/File;Ljava/io/File;)V
    .registers 8

    const-string v0, "/"

    .line 1311
    :try_start_2
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 1312
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/venter/hopweb/u/Utils;->copyFile(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5f

    .line 1314
    :cond_21
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/venter/hopweb/u/Utils;->copyDir(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_7a

    .line 1317
    :goto_5f
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/u/Utils;->delete(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_74

    .line 1320
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance p2, Lcom/venter/hopweb/EditorActivity$6$3;

    invoke-direct {p2, p0}, Lcom/venter/hopweb/EditorActivity$6$3;-><init>(Lcom/venter/hopweb/EditorActivity$6;)V

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_8b

    .line 1318
    :cond_74
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    throw p1

    .line 1315
    :cond_7a
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    throw p1
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_80} :catch_80

    :catch_80
    move-exception p1

    .line 1332
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$6$4;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/EditorActivity$6$4;-><init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/lang/Exception;)V

    invoke-virtual {p2, v0}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_8b
    return-void
.end method

.method private synthetic lambda$onLongClick$3(Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 7

    .line 1296
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1297
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const p2, 0x7f100130

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void

    .line 1300
    :cond_1c
    new-instance v0, Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 1301
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const p2, 0x7f1000a2

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void

    .line 1306
    :cond_40
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1308
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p3}, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Ljava/io/File;)V

    const/4 p1, 0x0

    invoke-static {p1, p2, v0}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4e} :catch_4f

    goto :goto_55

    :catch_4f
    move-exception p1

    .line 1342
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p2, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_55
    return-void
.end method

.method private synthetic lambda$onLongClick$4(Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 7

    .line 1357
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1358
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const p2, 0x7f100130

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void

    .line 1360
    :cond_1c
    new-instance v0, Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 1361
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const p2, 0x7f1000a2

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void

    .line 1365
    :cond_40
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1367
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance v0, Lcom/venter/hopweb/EditorActivity$6$5;

    invoke-direct {v0, p0, p1, p3}, Lcom/venter/hopweb/EditorActivity$6$5;-><init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Ljava/io/File;)V

    const/4 p1, 0x0

    invoke-static {p1, p2, v0}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4e} :catch_4f

    goto :goto_55

    :catch_4f
    move-exception p1

    .line 1395
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p2, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_55
    return-void
.end method

.method private synthetic lambda$onLongClick$5(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 15

    const-string p2, ""

    if-eqz p3, :cond_200

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq p3, v2, :cond_1c5

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eq p3, v4, :cond_159

    const/4 v0, 0x3

    if-eq p3, v0, :cond_54

    const/4 p2, 0x4

    if-eq p3, p2, :cond_36

    const/4 p2, 0x5

    if-eq p3, p2, :cond_18

    goto/16 :goto_235

    .line 1351
    :cond_18
    new-instance p2, Lcom/venter/filepicker/FilePicker;

    iget-object p3, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    iget-boolean v0, p3, Lcom/venter/hopweb/EditorActivity;->isNightMode:Z

    invoke-direct {p2, p3, v0}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    .line 1353
    invoke-virtual {p2, v2}, Lcom/venter/filepicker/FilePicker;->setForPickingFolder(Z)V

    .line 1354
    sget-object p3, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p2, p3}, Lcom/venter/filepicker/FilePicker;->setHomeFolder(Ljava/io/File;)V

    .line 1355
    new-instance p3, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda5;

    invoke-direct {p3, p0, p1}, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda5;-><init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V

    invoke-virtual {p2, p3}, Lcom/venter/filepicker/FilePicker;->setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V

    .line 1398
    invoke-virtual {p2}, Lcom/venter/filepicker/FilePicker;->show()V

    goto/16 :goto_235

    .line 1290
    :cond_36
    new-instance p2, Lcom/venter/filepicker/FilePicker;

    iget-object p3, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    iget-boolean v0, p3, Lcom/venter/hopweb/EditorActivity;->isNightMode:Z

    invoke-direct {p2, p3, v0}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    .line 1292
    invoke-virtual {p2, v2}, Lcom/venter/filepicker/FilePicker;->setForPickingFolder(Z)V

    .line 1293
    sget-object p3, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p2, p3}, Lcom/venter/filepicker/FilePicker;->setHomeFolder(Ljava/io/File;)V

    .line 1294
    new-instance p3, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda4;

    invoke-direct {p3, p0, p1}, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda4;-><init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V

    invoke-virtual {p2, p3}, Lcom/venter/filepicker/FilePicker;->setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V

    .line 1345
    invoke-virtual {p2}, Lcom/venter/filepicker/FilePicker;->show()V

    goto/16 :goto_235

    .line 1221
    :cond_54
    iget-object p3, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v5, 0x7f1000d3

    invoke-virtual {p3, v5}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    .line 1222
    iget-object v5, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v6, 0x7f1000d7

    invoke-virtual {v5, v6}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 1223
    iget-object v6, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v7, 0x7f1000d6

    invoke-virtual {v6, v7}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 1227
    :try_start_6f
    sget-object v7, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/venter/hopweb/u/Utils;->getRelativePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_7d} :catch_7e

    goto :goto_7f

    :catch_7e
    move-object v7, p2

    .line 1232
    :goto_7f
    sget-object v8, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    if-eqz v8, :cond_97

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8e

    goto :goto_97

    :cond_8e
    new-array p2, v0, [Ljava/lang/String;

    aput-object p3, p2, v3

    aput-object v5, p2, v2

    aput-object v6, p2, v4

    goto :goto_9d

    :cond_97
    :goto_97
    new-array p2, v4, [Ljava/lang/String;

    aput-object p3, p2, v3

    aput-object v5, p2, v2

    .line 1238
    :goto_9d
    new-instance p3, Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1239
    invoke-virtual {p3, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1240
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v5, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {v0, v5}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 1241
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v1, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1242
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1243
    new-instance v8, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v8, v1, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1244
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1245
    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v1, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    iget-object v8, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    .line 1246
    invoke-static {v8, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v8

    iget-object v9, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    .line 1247
    invoke-static {v9, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    iget-object v10, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    .line 1248
    invoke-static {v10, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    .line 1245
    invoke-virtual {v5, v1, v8, v9, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1249
    invoke-virtual {p3, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1250
    invoke-virtual {v0, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 1252
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 1253
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v6, 0x7f1000d5

    invoke-virtual {v1, v6}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1254
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v1, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1255
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p3

    .line 1257
    :goto_104
    array-length v0, p2

    if-ge v3, v0, :cond_235

    .line 1258
    new-instance v0, Lcom/venter/hopweb/w/HButton;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/HButton;-><init>(Landroid/content/Context;)V

    .line 1259
    iget-object v1, v0, Lcom/venter/hopweb/w/HButton;->leftImg:Landroid/widget/ImageView;

    const/16 v6, 0x8

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1260
    iget-object v1, v0, Lcom/venter/hopweb/w/HButton;->titleTv:Landroid/widget/TextView;

    aget-object v6, p2, v3

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v3, :cond_142

    if-eq v3, v2, :cond_129

    if-eq v3, v4, :cond_123

    goto :goto_14b

    .line 1269
    :cond_123
    iget-object v1, v0, Lcom/venter/hopweb/w/HButton;->descriptionTv:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_14b

    .line 1266
    :cond_129
    iget-object v1, v0, Lcom/venter/hopweb/w/HButton;->descriptionTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v8, v2

    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_14b

    .line 1263
    :cond_142
    iget-object v1, v0, Lcom/venter/hopweb/w/HButton;->descriptionTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1272
    :goto_14b
    new-instance v1, Lcom/venter/hopweb/EditorActivity$6$2;

    invoke-direct {v1, p0, p3, v0}, Lcom/venter/hopweb/EditorActivity$6$2;-><init>(Lcom/venter/hopweb/EditorActivity$6;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/w/HButton;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/HButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1283
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_104

    .line 1143
    :cond_159
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_18f

    sget-object p2, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    if-eqz p2, :cond_18f

    sget-object p2, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    .line 1144
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_18f

    .line 1145
    sget-object p2, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_171
    :goto_171
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_18f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 1146
    iget-object p3, p3, Lcom/venter/hopweb/EditorManager$FileItemCard;->file:Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_171

    move v3, v2

    goto :goto_171

    .line 1152
    :cond_18f
    new-instance p2, Lcom/venter/hopweb/w/Dl;

    iget-object p3, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p2, p3}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 1153
    iget-object p3, p2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f1000f0

    invoke-virtual {p3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p3

    const v2, 0x7f1000ee

    .line 1154
    invoke-virtual {p3, v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    if-eqz v3, :cond_1af

    .line 1156
    iget-object p3, p2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v0, 0x7f100113

    invoke-virtual {p3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1157
    :cond_1af
    invoke-virtual {p2}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p2

    .line 1158
    invoke-virtual {p2, v1}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p3

    const/high16 v0, -0x10000

    .line 1159
    invoke-virtual {p3, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 1161
    new-instance v0, Lcom/venter/hopweb/EditorActivity$6$1;

    invoke-direct {v0, p0, p2, v3, p1}, Lcom/venter/hopweb/EditorActivity$6$1;-><init>(Lcom/venter/hopweb/EditorActivity$6;Landroidx/appcompat/app/AlertDialog;ZLjava/io/File;)V

    invoke-virtual {p3, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_235

    .line 1118
    :cond_1c5
    new-instance p2, Landroid/widget/EditText;

    iget-object p3, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1119
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1120
    new-instance p3, Lcom/venter/hopweb/w/Dl;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p3, v2}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 1121
    iget-object v2, p3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f10022d

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1122
    iget-object v2, p3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v2, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1123
    iget-object v2, p3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x104000a

    invoke-virtual {v2, v3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1124
    invoke-virtual {p3}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p3

    .line 1125
    invoke-virtual {p3, v1}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_235

    .line 1102
    :cond_200
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_22d

    .line 1103
    sget-object p2, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    if-eqz p2, :cond_227

    sget-object p2, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    .line 1104
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_227

    sget-boolean p2, Lcom/venter/hopweb/EditorManager;->isSaved:Z

    if-nez p2, :cond_227

    .line 1106
    new-instance p2, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, p1}, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V

    invoke-static {p2}, Lcom/venter/hopweb/EditorManager;->save(Ljava/lang/Runnable;)V

    goto :goto_235

    .line 1110
    :cond_227
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->openFile(Ljava/io/File;Landroid/content/Context;)V

    goto :goto_235

    .line 1113
    :cond_22d
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const p2, 0x7f100248

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    :cond_235
    :goto_235
    return-void
.end method


# virtual methods
.method public onLongClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p2, :cond_20

    .line 1081
    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v1}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object v1

    iget-object v1, v1, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v2}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetprojectFile(Lcom/venter/hopweb/EditorActivity;)Ljava/io/File;

    move-result-object v2

    .line 1082
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 1081
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    return v0

    .line 1087
    :cond_20
    new-instance v1, Ljava/io/File;

    aget-object p1, p1, p2

    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x6

    new-array p1, p1, [Ljava/lang/String;

    .line 1089
    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v2, 0x7f1001f2

    invoke-virtual {p2, v2}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v0

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v0, 0x7f10022d

    .line 1090
    invoke-virtual {p2, v0}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    aput-object p2, p1, v0

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v2, 0x7f1000ee

    .line 1091
    invoke-virtual {p2, v2}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x2

    aput-object p2, p1, v2

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v2, 0x7f1000d5

    .line 1092
    invoke-virtual {p2, v2}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x3

    aput-object p2, p1, v2

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v2, 0x7f10019f

    .line 1093
    invoke-virtual {p2, v2}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x4

    aput-object p2, p1, v2

    iget-object p2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v2, 0x7f1000cf

    .line 1094
    invoke-virtual {p2, v2}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x5

    aput-object p2, p1, v2

    .line 1096
    new-instance p2, Lcom/venter/hopweb/w/Dl;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p2, v2}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 1097
    iget-object v2, p2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1}, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V

    .line 1098
    invoke-virtual {v2, p1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1403
    invoke-virtual {p2}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return v0
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass6.AnonymousClass1 (com.venter.hopweb.EditorActivity$6$1)
.class Lcom/venter/hopweb/EditorActivity$6$1;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity$6;->onLongClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/venter/hopweb/EditorActivity$6;

.field final synthetic val$ad2:Landroidx/appcompat/app/AlertDialog;

.field final synthetic val$finalIsOpened:Z

.field final synthetic val$now:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$6rr6xH6jQKSt4-UPyq33gHLrkiU(Lcom/venter/hopweb/EditorActivity$6$1;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity$6$1;->lambda$onClick$0()V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Landroidx/appcompat/app/AlertDialog;ZLjava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1161
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$1;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$1;->val$ad2:Landroidx/appcompat/app/AlertDialog;

    iput-boolean p3, p0, Lcom/venter/hopweb/EditorActivity$6$1;->val$finalIsOpened:Z

    iput-object p4, p0, Lcom/venter/hopweb/EditorActivity$6$1;->val$now:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0()V
    .registers 1

    .line 1172
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->closeFile()Z

    .line 1173
    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity$6$1;->startDelete()V

    return-void
.end method

.method private startDelete()V
    .registers 4

    .line 1189
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$1;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance v1, Lcom/venter/hopweb/EditorActivity$6$1$1;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/EditorActivity$6$1$1;-><init>(Lcom/venter/hopweb/EditorActivity$6$1;)V

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 1165
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$1;->val$ad2:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1167
    iget-boolean p1, p0, Lcom/venter/hopweb/EditorActivity$6$1;->val$finalIsOpened:Z

    if-eqz p1, :cond_48

    .line 1168
    sget-object p1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 1169
    iget-object v1, v0, Lcom/venter/hopweb/EditorManager$FileItemCard;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$6$1;->val$now:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 1170
    iget-boolean p1, v0, Lcom/venter/hopweb/EditorManager$FileItemCard;->isSelected:Z

    if-eqz p1, :cond_3a

    .line 1171
    new-instance p1, Lcom/venter/hopweb/EditorActivity$6$1$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorActivity$6$1$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/EditorActivity$6$1;)V

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->save(Ljava/lang/Runnable;)V

    goto :goto_4b

    .line 1176
    :cond_3a
    sget-object p1, Lcom/venter/hopweb/EditorManager;->filesListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1177
    sget-object p1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1178
    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity$6$1;->startDelete()V

    goto :goto_4b

    .line 1184
    :cond_48
    invoke-direct {p0}, Lcom/venter/hopweb/EditorActivity$6$1;->startDelete()V

    :cond_4b
    :goto_4b
    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass6.AnonymousClass1.RunnableC00361 (com.venter.hopweb.EditorActivity$6$1$1)
.class Lcom/venter/hopweb/EditorActivity$6$1$1;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity$6$1;->startDelete()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field isDelAccomplish:Z

.field final synthetic this$2:Lcom/venter/hopweb/EditorActivity$6$1;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity$6$1;)V
    .registers 2

    .line 1190
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$1$1;->this$2:Lcom/venter/hopweb/EditorActivity$6$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1192
    iput-boolean p1, p0, Lcom/venter/hopweb/EditorActivity$6$1$1;->isDelAccomplish:Z

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1196
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$1$1;->this$2:Lcom/venter/hopweb/EditorActivity$6$1;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6$1;->val$now:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->delete(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/venter/hopweb/EditorActivity$6$1$1;->isDelAccomplish:Z

    .line 1197
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$1$1;->this$2:Lcom/venter/hopweb/EditorActivity$6$1;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6$1;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance v1, Lcom/venter/hopweb/EditorActivity$6$1$1$1;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/EditorActivity$6$1$1$1;-><init>(Lcom/venter/hopweb/EditorActivity$6$1$1;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass6.AnonymousClass1.RunnableC00361.RunnableC00371 (com.venter.hopweb.EditorActivity$6$1$1$1)
.class Lcom/venter/hopweb/EditorActivity$6$1$1$1;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity$6$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/venter/hopweb/EditorActivity$6$1$1;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity$6$1$1;)V
    .registers 2

    .line 1197
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$1$1$1;->this$3:Lcom/venter/hopweb/EditorActivity$6$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1201
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 1202
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$1$1$1;->this$3:Lcom/venter/hopweb/EditorActivity$6$1$1;

    iget-boolean v0, v0, Lcom/venter/hopweb/EditorActivity$6$1$1;->isDelAccomplish:Z

    if-eqz v0, :cond_27

    .line 1203
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$1$1$1;->this$3:Lcom/venter/hopweb/EditorActivity$6$1$1;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6$1$1;->this$2:Lcom/venter/hopweb/EditorActivity$6$1;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6$1;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    .line 1204
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$1$1$1;->this$3:Lcom/venter/hopweb/EditorActivity$6$1$1;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6$1$1;->this$2:Lcom/venter/hopweb/EditorActivity$6$1;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6$1;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v1, 0x7f10011c

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    goto :goto_39

    .line 1206
    :cond_27
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$1$1$1;->this$3:Lcom/venter/hopweb/EditorActivity$6$1$1;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6$1$1;->this$2:Lcom/venter/hopweb/EditorActivity$6$1;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6$1;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Can\'t delete the file."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_39
    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$6$1$$ExternalSyntheticLambda0 (com.venter.hopweb.EditorActivity$6$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$6$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity$6$1;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity$6$1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/EditorActivity$6$1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/EditorActivity$6$1;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity$6$1;->$r8$lambda$6rr6xH6jQKSt4-UPyq33gHLrkiU(Lcom/venter/hopweb/EditorActivity$6$1;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass6.AnonymousClass2 (com.venter.hopweb.EditorActivity$6$2)
.class Lcom/venter/hopweb/EditorActivity$6$2;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity$6;->onLongClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/venter/hopweb/EditorActivity$6;

.field final synthetic val$Ad:Landroidx/appcompat/app/AlertDialog;

.field final synthetic val$Bl:Lcom/venter/hopweb/w/HButton;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/w/HButton;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1272
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$2;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$2;->val$Ad:Landroidx/appcompat/app/AlertDialog;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$6$2;->val$Bl:Lcom/venter/hopweb/w/HButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1276
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$2;->val$Ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1277
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$2;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object p1, p1, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$2;->val$Bl:Lcom/venter/hopweb/w/HButton;

    iget-object v0, v0, Lcom/venter/hopweb/w/HButton;->descriptionTv:Landroid/widget/TextView;

    .line 1278
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1277
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->copyText(Landroid/content/Context;Ljava/lang/String;)V

    .line 1279
    iget-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$2;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object p1, p1, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v0, 0x7f10011c

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass6.AnonymousClass3 (com.venter.hopweb.EditorActivity$6$3)
.class Lcom/venter/hopweb/EditorActivity$6$3;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity$6;->onLongClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/venter/hopweb/EditorActivity$6;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity$6;)V
    .registers 2

    .line 1320
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$3;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1324
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 1325
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$3;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->-$$Nest$fgetexplorerView(Lcom/venter/hopweb/EditorActivity;)Lcom/venter/hopweb/explorer/ExplorerView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    .line 1326
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$3;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v1, 0x7f10011c

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass6.AnonymousClass4 (com.venter.hopweb.EditorActivity$6$4)
.class Lcom/venter/hopweb/EditorActivity$6$4;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity$6;->onLongClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/venter/hopweb/EditorActivity$6;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/lang/Exception;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1332
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$4;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$4;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1336
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$4;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$4;->val$e:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass6.AnonymousClass5 (com.venter.hopweb.EditorActivity$6$5)
.class Lcom/venter/hopweb/EditorActivity$6$5;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity$6;->onLongClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/venter/hopweb/EditorActivity$6;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$now:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$run1ICgGHOwyoSzrrmZRTxvLxFc(Lcom/venter/hopweb/EditorActivity$6$5;Ljava/lang/Exception;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/EditorActivity$6$5;->lambda$run$0(Ljava/lang/Exception;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1368
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$5;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$5;->val$now:Ljava/io/File;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$6$5;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0(Ljava/lang/Exception;)V
    .registers 3

    .line 1390
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$5;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, "/"

    .line 1373
    :try_start_2
    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$5;->val$now:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 1374
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$5;->val$now:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$6$5;->val$file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/venter/hopweb/EditorActivity$6$5;->val$now:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->copyFile(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6d

    .line 1376
    :cond_29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$6$5;->val$now:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/venter/hopweb/EditorActivity$6$5;->val$file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/venter/hopweb/EditorActivity$6$5;->val$now:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/venter/hopweb/u/Utils;->copyDir(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7a

    .line 1379
    :goto_6d
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$5;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance v1, Lcom/venter/hopweb/EditorActivity$6$5$1;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/EditorActivity$6$5$1;-><init>(Lcom/venter/hopweb/EditorActivity$6$5;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_8d

    .line 1377
    :cond_7a
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_80} :catch_80

    :catch_80
    move-exception v0

    .line 1389
    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$5;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v1, v1, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    new-instance v2, Lcom/venter/hopweb/EditorActivity$6$5$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/venter/hopweb/EditorActivity$6$5$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/EditorActivity$6$5;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Lcom/venter/hopweb/EditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_8d
    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass6.AnonymousClass5.AnonymousClass1 (com.venter.hopweb.EditorActivity$6$5$1)
.class Lcom/venter/hopweb/EditorActivity$6$5$1;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity$6$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/venter/hopweb/EditorActivity$6$5;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity$6$5;)V
    .registers 2

    .line 1379
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$5$1;->this$2:Lcom/venter/hopweb/EditorActivity$6$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1383
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 1384
    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$5$1;->this$2:Lcom/venter/hopweb/EditorActivity$6$5;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6$5;->this$1:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity$6;->this$0:Lcom/venter/hopweb/EditorActivity;

    const v1, 0x7f10011c

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$6$5$$ExternalSyntheticLambda0 (com.venter.hopweb.EditorActivity$6$5$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$6$5$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity$6$5;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity$6$5;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$5$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/EditorActivity$6$5;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$5$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$5$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/EditorActivity$6$5;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$5$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity$6$5;->$r8$lambda$run1ICgGHOwyoSzrrmZRTxvLxFc(Lcom/venter/hopweb/EditorActivity$6$5;Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda0 (com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity$6;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/EditorActivity$6;->$r8$lambda$6s6Mr3P2osT2FJQuORVITdJ8NWw(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda1 (com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity$6;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Ljava/io/File;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda1;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda1;->f$2:Ljava/io/File;

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/EditorActivity$6;->$r8$lambda$lxrEcSJZOyqp8M2OyR1YjY9RDxc(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda2 (com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity$6;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity$6;->$r8$lambda$WCXpYduUj4sSc0LVnEY5aNwy7-I(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda3 (com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity$6;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;->f$3:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda3;->f$3:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/venter/hopweb/EditorActivity$6;->$r8$lambda$s_W1WGvkwxfqVpel14L5oVzbK_g(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda4 (com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity$6;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/EditorActivity$6;->$r8$lambda$bb9VJWGxB6W50PkRU-3Cd2X7rTI(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda5 (com.venter.hopweb.EditorActivity$6$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity$6;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda5;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/EditorActivity$6;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$6$$ExternalSyntheticLambda5;->f$1:Ljava/io/File;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/EditorActivity$6;->$r8$lambda$AavJ5Io3DToyuN8pQft09lU5sk8(Lcom/venter/hopweb/EditorActivity$6;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity.AnonymousClass7 (com.venter.hopweb.EditorActivity$7)
.class Lcom/venter/hopweb/EditorActivity$7;
.super Ljava/lang/Object;
.source "EditorActivity.java"

# interfaces
.implements Lcom/venter/hopweb/explorer/OnExplorerNavigateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/EditorActivity;->receiveIntent(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    .line 1406
    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$7;->this$0:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSkip(Ljava/io/File;)V
    .registers 2

    .line 1409
    invoke-static {}, Lcom/venter/hopweb/ExplorerManager;->updatePath()V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda1 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$91FJES-gZJhZgEY9D8KNtxMfQ7s(Lcom/venter/hopweb/EditorActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda10 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$2:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$3:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$4:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$5:Lcom/venter/hopweb/GitHouse;

.field public final synthetic f$6:Landroid/widget/CheckBox;

.field public final synthetic f$7:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$3:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p5, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$4:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p6, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$5:Lcom/venter/hopweb/GitHouse;

    iput-object p7, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$6:Landroid/widget/CheckBox;

    iput-object p8, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$7:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 11

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$3:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$4:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v5, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$5:Lcom/venter/hopweb/GitHouse;

    iget-object v6, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$6:Landroid/widget/CheckBox;

    iget-object v7, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda10;->f$7:Landroidx/appcompat/app/AlertDialog;

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$4TBTrD1_h01HBh-R3dXAP9Q2YGQ(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda11 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda11)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->lambda$onResume$56(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda12 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda12)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda12;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda12;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$dl_LNU9s6cIgcHHvHByNTDq1WoI(Lcom/venter/hopweb/EditorActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda13 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda13)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda13;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda13;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda13;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda13;->f$1:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$PENGfpfVlJXCoDG_wo4i03Iwcns(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda14 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda14)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda14;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda14;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$8ousuO2fjyq-u_XcE5ASzsiSEEI(Lcom/venter/hopweb/EditorActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda15 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda15)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda15;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda15;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$7w6UpJhmwoWP6h90q6UZwowMjY0(Lcom/venter/hopweb/EditorActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda16 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda16)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda16;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda16;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda16;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda16;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$AvpnUgtR9feaphqgRy3CjZrZoO4(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda17 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda17)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda17;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda17;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda17;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda17;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$H3Q80Nkw3OctwFVtDBv-cSQhUj4(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda18 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda18)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda18;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda18;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda18;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda18;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$aOs5cGOSD6kCI-dHscK2ESbRmjs(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda19 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda19)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda19;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda19;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$7EPEWA2zO2NndMxnscriZxlnXFA(Lcom/venter/hopweb/EditorActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda2 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda2;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda2;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$60Zpg3Y8pLzEDbdcZoMxDlXB6Ms(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda20 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda20)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda20;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda20;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$-T-7d3nBIeIeXxSMzk2RIUBGQak(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda21 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda21)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/GitHouse;

.field public final synthetic f$2:Lcom/venter/hopweb/GitHouse$CreditModel;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Landroid/widget/CheckBox;

.field public final synthetic f$6:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$1:Lcom/venter/hopweb/GitHouse;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$2:Lcom/venter/hopweb/GitHouse$CreditModel;

    iput-object p4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$5:Landroid/widget/CheckBox;

    iput-object p7, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$6:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$1:Lcom/venter/hopweb/GitHouse;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$2:Lcom/venter/hopweb/GitHouse$CreditModel;

    iget-object v3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$5:Landroid/widget/CheckBox;

    iget-object v6, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda21;->f$6:Landroidx/appcompat/app/AlertDialog;

    invoke-static/range {v0 .. v6}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$ab-WvCUVjGBwcnYhinfbquokeos(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroid/widget/CheckBox;Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda22 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda22)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda22;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda22;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$EftehKulvcouL9vVhdphE0uJk-k(Lcom/venter/hopweb/EditorActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda24 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda24)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda24;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda24;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda24;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda24;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$5JQI9uT35m9gHt0S9j5KK3Onj3A(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda25 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda25)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda25;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda25;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda25;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda25;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$6bBEtQSTXKUbYGaZN52-eW7qf4M(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda26 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda26)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda26;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda26;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda26;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda26;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$dT2rgR5w_d_iG1AnXO8o2XdmSpY(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda27 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda27)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda27;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda27;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda27;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda27;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$uRoAmXT-u_qmFdBerr7rH6UYZvM(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda28 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda28)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda28;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda28;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda28;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda28;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$qE1Q9nf8pWMUyiYqZC18RmAZ6zk(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda29 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda29)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda29;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda29;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda29;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda29;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$k_lGw2_psYU63GczUObssX1fm0U(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda3 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$QQkqTsve_WQHN9H28772ljFq-3U(Lcom/venter/hopweb/EditorActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda30 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda30)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda30;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda30;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$MKkaZMRLGGjSuUkomwex5pRoCV8(Lcom/venter/hopweb/EditorActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda31 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda31)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda31;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda31;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$BvEHXeh3vCewwsXTWtkv7N875WU(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda32 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda32)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda32;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda32;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda32;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda32;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$7YGOoHlC-X2wUSpiBNNkEJk3JKk(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda33 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda33)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$2:Lcom/venter/hopweb/GitHouse;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda33;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda33;->f$1:Landroidx/appcompat/app/AlertDialog;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda33;->f$2:Lcom/venter/hopweb/GitHouse;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda33;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda33;->f$1:Landroidx/appcompat/app/AlertDialog;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda33;->f$2:Lcom/venter/hopweb/GitHouse;

    invoke-static {v0, v1, v2, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$EPoGrz9xnDT6DbywGjcwnhCdNrM(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda34 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda34)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda34;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda34;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda34;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda34;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$bxwQkgc3rFL9aoXAKojfXZ6jpMs(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda35 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda35)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda35;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda35;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$S-sXKwlrRmASfWRxw2oYy8faySg(Lcom/venter/hopweb/EditorActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda36 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda36)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Ljava/io/InputStream;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/io/InputStream;Ljava/io/File;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda36;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda36;->f$1:Ljava/io/InputStream;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda36;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda36;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda36;->f$1:Ljava/io/InputStream;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda36;->f$2:Ljava/io/File;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$aCPCAJPL5xzSGPSADdl22BtfZ_c(Lcom/venter/hopweb/EditorActivity;Ljava/io/InputStream;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda37 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda37)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$2:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$3:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$4:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$3:Landroidx/appcompat/app/AlertDialog;

    iput-object p5, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$4:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$3:Landroidx/appcompat/app/AlertDialog;

    iget-object v4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda37;->f$4:Ljava/lang/Runnable;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$1i2q_lpdKzlu7WCs5lE1F3N-6WI(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda38 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda38)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda38;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda38;->f$0:Lcom/venter/hopweb/EditorActivity;

    check-cast p1, Landroidx/activity/result/ActivityResult;

    invoke-static {v0, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$krbmztwYyBaNhgkQBG_u-Wh113E(Lcom/venter/hopweb/EditorActivity;Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda39 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda39)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda39;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda39;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$dvhM57dxlP7Gw165h9RRWgZqjlU(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda4 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$ypuv1IxNspfXfqVNOwW_-JFnLuE(Lcom/venter/hopweb/EditorActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda40 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda40)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda40;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onRefresh()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda40;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$82JpIwJxecXa2Cad8nCsYJEpIG0(Lcom/venter/hopweb/EditorActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda41 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda41)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda41;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda41;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$QCrdA9YJBNjHry-SM2OXpMe1zMI(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda42 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda42)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda42;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda42;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$13XJMEx20-_KHR4dOz9jRbbw8Lk(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda43 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda43)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda43;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$2()V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda44 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda44)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$2:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$3:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$4:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$5:Lcom/venter/hopweb/GitHouse;

.field public final synthetic f$6:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroidx/appcompat/app/AlertDialog;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$3:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p5, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$4:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p6, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$5:Lcom/venter/hopweb/GitHouse;

    iput-object p7, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$6:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$3:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$4:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v5, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$5:Lcom/venter/hopweb/GitHouse;

    iget-object v6, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda44;->f$6:Landroidx/appcompat/app/AlertDialog;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$v3dO5doRsOCuW-cPx06LtKunyxY(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda45 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda45)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda45;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/FeedButton;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda45;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda45;->f$1:Lcom/venter/hopweb/w/base/FeedButton;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda45;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda45;->f$1:Lcom/venter/hopweb/w/base/FeedButton;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$DEotfqtHWrpUYonvQDDpiEji2ok(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda46 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda46)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/FeedButton;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda46;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda46;->f$1:Lcom/venter/hopweb/w/base/FeedButton;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda46;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda46;->f$1:Lcom/venter/hopweb/w/base/FeedButton;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$dUKgavRxkWHx3Z5elSXYqvHiXRc(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda47 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda47)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/FeedButton;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda47;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda47;->f$1:Lcom/venter/hopweb/w/base/FeedButton;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda47;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda47;->f$1:Lcom/venter/hopweb/w/base/FeedButton;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$34WD6Xj5M6WIhX-QBh81xYtfm84(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/FeedButton;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda48 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda48)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/base/FeedButton;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/base/FeedButton;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda48;->f$0:Lcom/venter/hopweb/w/base/FeedButton;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda48;->f$0:Lcom/venter/hopweb/w/base/FeedButton;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$13(Lcom/venter/hopweb/w/base/FeedButton;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda49 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda49)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda49;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda49;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda49;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$NtjavIQxuMBAcxw0XQDdBK37iH8(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda5 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$C0Hf6scPHRQjXJS5OH9E41Ub0wg(Lcom/venter/hopweb/EditorActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda50 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda50)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda50;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorActivity;->lambda$onCreate$19(Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda51 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda51)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda51;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda51;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda51;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$klJws2iG3f7ODHOW6QAhL06JXjo(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda52 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda52)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda52;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda52;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda52;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$w2clxHmKlIteBU1DR3T_-lI0VWc(Lcom/venter/hopweb/EditorActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda53 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda53)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda53;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/TextLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda53;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda53;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda53;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda53;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$T1tqenSdPnD1CYV8ar5pU0UdVxI(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/w/base/TextLayout;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda54 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda54)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/GitHouse;

.field public final synthetic f$2:Lcom/venter/hopweb/GitHouse$CreditModel;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$1:Lcom/venter/hopweb/GitHouse;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$2:Lcom/venter/hopweb/GitHouse$CreditModel;

    iput-object p4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$5:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$1:Lcom/venter/hopweb/GitHouse;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$2:Lcom/venter/hopweb/GitHouse$CreditModel;

    iget-object v3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda54;->f$5:Landroidx/appcompat/app/AlertDialog;

    invoke-static/range {v0 .. v5}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$lHruuE8Vjion8wFBE3AOuZmwh4k(Lcom/venter/hopweb/EditorActivity;Lcom/venter/hopweb/GitHouse;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda55 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda55)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda55;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda55;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda55;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda55;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$xlUH6eFsUsvNwgN2irLt0GI1it4(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda56 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda56)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda56;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda56;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda56;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda56;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda56;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$03DaGGMw9idc5fxatYkiLoot5UE(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda57 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda57)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda57;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda57;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda57;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda57;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda57;->f$1:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$j7OxnqZNjqzTE99vK6ZVkXV5_wQ(Lcom/venter/hopweb/EditorActivity;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda58 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda58)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda58;->f$0:Lcom/venter/hopweb/EditorActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda58;->f$0:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$57qd3zkutxc3DpbXseoiQQM-ZBA(Lcom/venter/hopweb/EditorActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda6 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(ZLjava/io/File;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda6;->f$0:Z

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda6;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-boolean v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda6;->f$0:Z

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda6;->f$1:Ljava/io/File;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorActivity;->lambda$receiveIntent$52(ZLjava/io/File;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda7 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda7;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda7;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$RrPd26hImIJeLnFPz4xbdcmUfWE(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda8 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda8;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda8;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda8;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda8;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$ZhtCWySgevzY4FffE_kLQMGdUT0(Lcom/venter/hopweb/EditorActivity;Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda9 (com.venter.hopweb.EditorActivity$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/EditorActivity;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$2:Lcom/venter/hopweb/GitHouse;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda9;->f$0:Lcom/venter/hopweb/EditorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda9;->f$1:Landroidx/appcompat/app/AlertDialog;

    iput-object p3, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda9;->f$2:Lcom/venter/hopweb/GitHouse;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda9;->f$0:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda9;->f$1:Landroidx/appcompat/app/AlertDialog;

    iget-object v2, p0, Lcom/venter/hopweb/EditorActivity$$ExternalSyntheticLambda9;->f$2:Lcom/venter/hopweb/GitHouse;

    invoke-static {v0, v1, v2, p1}, Lcom/venter/hopweb/EditorActivity;->$r8$lambda$bD8yT8u6DS-wlfGehK1fGubnFIw(Lcom/venter/hopweb/EditorActivity;Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V

    return-void
.end method
