###### Class textwarrior.common.Lexer (textwarrior.common.Lexer)
.class public Ltextwarrior/common/Lexer;
.super Ljava/lang/Object;
.source "Lexer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/common/Lexer$LexThread;,
        Ltextwarrior/common/Lexer$LexCallback;
    }
.end annotation


# static fields
.field public static final DOUBLE_SYMBOL_DELIMITED_MULTILINE:I = 0x28

.field public static final DOUBLE_SYMBOL_LINE:I = 0x1e

.field public static final KEYWORD:I = 0x1

.field public static final NAME:I = 0x3

.field public static final NORMAL:I = 0x0

.field public static final NUMBER:I = 0x4

.field public static final OPERATOR:I = 0x2

.field public static final SINGLE_SYMBOL_DELIMITED_A:I = 0x32

.field public static final SINGLE_SYMBOL_DELIMITED_B:I = 0x33

.field public static final SINGLE_SYMBOL_LINE_A:I = 0x14

.field public static final SINGLE_SYMBOL_LINE_B:I = 0x15

.field public static final SINGLE_SYMBOL_WORD:I = 0xa

.field public static final UNKNOWN:I = -0x1

.field public static _globalLanguage:Ltextwarrior/common/Language;

.field private static mLines:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field _callback:Ltextwarrior/common/Lexer$LexCallback;

.field private _hDoc:Ltextwarrior/common/DocumentProvider;

.field private _workerThread:Ltextwarrior/common/Lexer$LexThread;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 67
    invoke-static {}, Ltextwarrior/common/LanguageNonProg;->getInstance()Ltextwarrior/common/Language;

    move-result-object v0

    sput-object v0, Ltextwarrior/common/Lexer;->_globalLanguage:Ltextwarrior/common/Language;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ltextwarrior/common/Lexer;->mLines:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Ltextwarrior/common/Lexer$LexCallback;)V
    .registers 3

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 83
    iput-object v0, p0, Ltextwarrior/common/Lexer;->_workerThread:Ltextwarrior/common/Lexer$LexThread;

    .line 88
    iput-object p1, p0, Ltextwarrior/common/Lexer;->_callback:Ltextwarrior/common/Lexer$LexCallback;

    return-void
.end method

.method public static declared-synchronized getLanguage()Ltextwarrior/common/Language;
    .registers 2

    const-class v0, Ltextwarrior/common/Lexer;

    monitor-enter v0

    .line 78
    :try_start_3
    sget-object v1, Ltextwarrior/common/Lexer;->_globalLanguage:Ltextwarrior/common/Language;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized setLanguage(Ltextwarrior/common/Language;)V
    .registers 2

    const-class v0, Ltextwarrior/common/Lexer;

    monitor-enter v0

    .line 73
    :try_start_3
    sput-object p0, Ltextwarrior/common/Lexer;->_globalLanguage:Ltextwarrior/common/Language;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    .line 74
    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public cancelTokenize()V
    .registers 2

    .line 122
    iget-object v0, p0, Ltextwarrior/common/Lexer;->_workerThread:Ltextwarrior/common/Lexer$LexThread;

    if-eqz v0, :cond_a

    .line 124
    invoke-virtual {v0}, Ltextwarrior/common/Lexer$LexThread;->abort()V

    const/4 v0, 0x0

    .line 125
    iput-object v0, p0, Ltextwarrior/common/Lexer;->_workerThread:Ltextwarrior/common/Lexer$LexThread;

    :cond_a
    return-void
.end method

.method public declared-synchronized getDocument()Ltextwarrior/common/DocumentProvider;
    .registers 2

    monitor-enter p0

    .line 136
    :try_start_1
    iget-object v0, p0, Ltextwarrior/common/Lexer;->_hDoc:Ltextwarrior/common/DocumentProvider;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setDocument(Ltextwarrior/common/DocumentProvider;)V
    .registers 2

    monitor-enter p0

    .line 131
    :try_start_1
    iput-object p1, p0, Ltextwarrior/common/Lexer;->_hDoc:Ltextwarrior/common/DocumentProvider;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 132
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public tokenize(Ltextwarrior/common/DocumentProvider;Ltextwarrior/common/Language$Type;)V
    .registers 3

    .line 93
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object p2

    invoke-virtual {p2}, Ltextwarrior/common/Language;->isProgLang()Z

    move-result p2

    if-nez p2, :cond_b

    return-void

    .line 99
    :cond_b
    new-instance p2, Ltextwarrior/common/DocumentProvider;

    invoke-direct {p2, p1}, Ltextwarrior/common/DocumentProvider;-><init>(Ltextwarrior/common/DocumentProvider;)V

    invoke-virtual {p0, p2}, Ltextwarrior/common/Lexer;->setDocument(Ltextwarrior/common/DocumentProvider;)V

    .line 100
    iget-object p1, p0, Ltextwarrior/common/Lexer;->_workerThread:Ltextwarrior/common/Lexer$LexThread;

    if-nez p1, :cond_22

    .line 102
    new-instance p1, Ltextwarrior/common/Lexer$LexThread;

    invoke-direct {p1, p0, p0}, Ltextwarrior/common/Lexer$LexThread;-><init>(Ltextwarrior/common/Lexer;Ltextwarrior/common/Lexer;)V

    iput-object p1, p0, Ltextwarrior/common/Lexer;->_workerThread:Ltextwarrior/common/Lexer$LexThread;

    .line 103
    invoke-virtual {p1}, Ltextwarrior/common/Lexer$LexThread;->start()V

    goto :goto_25

    .line 107
    :cond_22
    invoke-virtual {p1}, Ltextwarrior/common/Lexer$LexThread;->restart()V

    :goto_25
    return-void
.end method

.method tokenizeDone(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ltextwarrior/common/Pair;",
            ">;)V"
        }
    .end annotation

    .line 113
    iget-object v0, p0, Ltextwarrior/common/Lexer;->_callback:Ltextwarrior/common/Lexer$LexCallback;

    if-eqz v0, :cond_7

    .line 115
    invoke-interface {v0, p1}, Ltextwarrior/common/Lexer$LexCallback;->lexDone(Ljava/util/List;)V

    :cond_7
    const/4 p1, 0x0

    .line 117
    iput-object p1, p0, Ltextwarrior/common/Lexer;->_workerThread:Ltextwarrior/common/Lexer$LexThread;

    return-void
.end method

###### Class textwarrior.common.Lexer.AnonymousClass1 (textwarrior.common.Lexer$1)
.class synthetic Ltextwarrior/common/Lexer$1;
.super Ljava/lang/Object;
.source "Lexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/Lexer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$textwarrior$common$CType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 244
    invoke-static {}, Ltextwarrior/common/CType;->values()[Ltextwarrior/common/CType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ltextwarrior/common/Lexer$1;->$SwitchMap$textwarrior$common$CType:[I

    :try_start_9
    sget-object v1, Ltextwarrior/common/CType;->KEYWORD:Ltextwarrior/common/CType;

    invoke-virtual {v1}, Ltextwarrior/common/CType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Ltextwarrior/common/Lexer$1;->$SwitchMap$textwarrior$common$CType:[I

    sget-object v1, Ltextwarrior/common/CType;->COMMENT:Ltextwarrior/common/CType;

    invoke-virtual {v1}, Ltextwarrior/common/CType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Ltextwarrior/common/Lexer$1;->$SwitchMap$textwarrior$common$CType:[I

    sget-object v1, Ltextwarrior/common/CType;->STRING:Ltextwarrior/common/CType;

    invoke-virtual {v1}, Ltextwarrior/common/CType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Ltextwarrior/common/Lexer$1;->$SwitchMap$textwarrior$common$CType:[I

    sget-object v1, Ltextwarrior/common/CType;->CHARACTER_LITERAL:Ltextwarrior/common/CType;

    invoke-virtual {v1}, Ltextwarrior/common/CType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Ltextwarrior/common/Lexer$1;->$SwitchMap$textwarrior$common$CType:[I

    sget-object v1, Ltextwarrior/common/CType;->INTEGER_LITERAL:Ltextwarrior/common/CType;

    invoke-virtual {v1}, Ltextwarrior/common/CType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Ltextwarrior/common/Lexer$1;->$SwitchMap$textwarrior$common$CType:[I

    sget-object v1, Ltextwarrior/common/CType;->FLOATING_POINT_LITERAL:Ltextwarrior/common/CType;

    invoke-virtual {v1}, Ltextwarrior/common/CType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    return-void
.end method

###### Class textwarrior.common.Lexer.LexCallback (textwarrior.common.Lexer$LexCallback)
.class public interface abstract Ltextwarrior/common/Lexer$LexCallback;
.super Ljava/lang/Object;
.source "Lexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/Lexer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LexCallback"
.end annotation


# virtual methods
.method public abstract lexDone(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ltextwarrior/common/Pair;",
            ">;)V"
        }
    .end annotation
.end method

###### Class textwarrior.common.Lexer.LexThread (textwarrior.common.Lexer$LexThread)
.class Ltextwarrior/common/Lexer$LexThread;
.super Ljava/lang/Thread;
.source "Lexer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/Lexer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LexThread"
.end annotation


# instance fields
.field private final _abort:Ltextwarrior/common/Flag;

.field private final _lexManager:Ltextwarrior/common/Lexer;

.field private _tokens:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ltextwarrior/common/Pair;",
            ">;"
        }
    .end annotation
.end field

.field private rescan:Z

.field final synthetic this$0:Ltextwarrior/common/Lexer;


# direct methods
.method public constructor <init>(Ltextwarrior/common/Lexer;Ltextwarrior/common/Lexer;)V
    .registers 3

    .line 153
    iput-object p1, p0, Ltextwarrior/common/Lexer$LexThread;->this$0:Ltextwarrior/common/Lexer;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x0

    .line 141
    iput-boolean p1, p0, Ltextwarrior/common/Lexer$LexThread;->rescan:Z

    .line 154
    iput-object p2, p0, Ltextwarrior/common/Lexer$LexThread;->_lexManager:Ltextwarrior/common/Lexer;

    .line 155
    new-instance p1, Ltextwarrior/common/Flag;

    invoke-direct {p1}, Ltextwarrior/common/Flag;-><init>()V

    iput-object p1, p0, Ltextwarrior/common/Lexer$LexThread;->_abort:Ltextwarrior/common/Flag;

    return-void
.end method


# virtual methods
.method public abort()V
    .registers 2

    .line 183
    iget-object v0, p0, Ltextwarrior/common/Lexer$LexThread;->_abort:Ltextwarrior/common/Flag;

    invoke-virtual {v0}, Ltextwarrior/common/Flag;->set()V

    return-void
.end method

.method public restart()V
    .registers 2

    const/4 v0, 0x1

    .line 177
    iput-boolean v0, p0, Ltextwarrior/common/Lexer$LexThread;->rescan:Z

    .line 178
    iget-object v0, p0, Ltextwarrior/common/Lexer$LexThread;->_abort:Ltextwarrior/common/Flag;

    invoke-virtual {v0}, Ltextwarrior/common/Flag;->set()V

    return-void
.end method

.method public run()V
    .registers 3

    :cond_0
    const/4 v0, 0x0

    .line 162
    iput-boolean v0, p0, Ltextwarrior/common/Lexer$LexThread;->rescan:Z

    .line 163
    iget-object v0, p0, Ltextwarrior/common/Lexer$LexThread;->_abort:Ltextwarrior/common/Flag;

    invoke-virtual {v0}, Ltextwarrior/common/Flag;->clear()V

    .line 164
    invoke-virtual {p0}, Ltextwarrior/common/Lexer$LexThread;->tokenize()V

    .line 166
    iget-boolean v0, p0, Ltextwarrior/common/Lexer$LexThread;->rescan:Z

    if-nez v0, :cond_0

    .line 168
    iget-object v0, p0, Ltextwarrior/common/Lexer$LexThread;->_abort:Ltextwarrior/common/Flag;

    invoke-virtual {v0}, Ltextwarrior/common/Flag;->isSet()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 171
    iget-object v0, p0, Ltextwarrior/common/Lexer$LexThread;->_lexManager:Ltextwarrior/common/Lexer;

    iget-object v1, p0, Ltextwarrior/common/Lexer$LexThread;->_tokens:Ljava/util/List;

    invoke-virtual {v0, v1}, Ltextwarrior/common/Lexer;->tokenizeDone(Ljava/util/List;)V

    :cond_1e
    return-void
.end method

.method public tokenize()V
    .registers 9

    .line 209
    iget-object v0, p0, Ltextwarrior/common/Lexer$LexThread;->this$0:Ltextwarrior/common/Lexer;

    invoke-virtual {v0}, Ltextwarrior/common/Lexer;->getDocument()Ltextwarrior/common/DocumentProvider;

    move-result-object v0

    .line 211
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v1

    .line 213
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 215
    invoke-virtual {v1}, Ltextwarrior/common/Language;->isProgLang()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_21

    .line 216
    new-instance v0, Ltextwarrior/common/Pair;

    invoke-direct {v0, v4, v4}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    iput-object v2, p0, Ltextwarrior/common/Lexer$LexThread;->_tokens:Ljava/util/List;

    return-void

    .line 220
    :cond_21
    new-instance v3, Ljava/io/StringReader;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 222
    new-instance v0, Ltextwarrior/common/CLexer;

    invoke-direct {v0, v3}, Ltextwarrior/common/CLexer;-><init>(Ljava/io/Reader;)V

    const/4 v3, 0x0

    move v5, v4

    .line 225
    :goto_31
    sget-object v6, Ltextwarrior/common/CType;->EOF:Ltextwarrior/common/CType;

    if-eq v3, v6, :cond_f2

    .line 227
    :try_start_35
    invoke-virtual {v0}, Ltextwarrior/common/CLexer;->yylex()Ltextwarrior/common/CType;

    move-result-object v3

    .line 229
    invoke-virtual {v0}, Ltextwarrior/common/CLexer;->yytext()Ljava/lang/String;

    move-result-object v6

    .line 230
    invoke-virtual {v6, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v1, v7}, Ltextwarrior/common/Language;->isOperator(C)Z

    move-result v7

    if-eqz v7, :cond_62

    sget-object v7, Ltextwarrior/common/CType;->STRING:Ltextwarrior/common/CType;

    if-eq v3, v7, :cond_62

    sget-object v7, Ltextwarrior/common/CType;->STRING_LITERAL:Ltextwarrior/common/CType;

    if-eq v3, v7, :cond_62

    sget-object v7, Ltextwarrior/common/CType;->CHARACTER_LITERAL:Ltextwarrior/common/CType;

    if-eq v3, v7, :cond_62

    sget-object v7, Ltextwarrior/common/CType;->COMMENT:Ltextwarrior/common/CType;

    if-eq v3, v7, :cond_62

    .line 232
    new-instance v6, Ltextwarrior/common/Pair;

    const/4 v7, 0x2

    invoke-direct {v6, v5, v7}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_df

    .line 234
    :cond_62
    invoke-virtual {v1, v6}, Ltextwarrior/common/Language;->isKeyword(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_82

    sget-object v7, Ltextwarrior/common/CType;->STRING:Ltextwarrior/common/CType;

    if-eq v3, v7, :cond_82

    sget-object v7, Ltextwarrior/common/CType;->STRING_LITERAL:Ltextwarrior/common/CType;

    if-eq v3, v7, :cond_82

    sget-object v7, Ltextwarrior/common/CType;->CHARACTER_LITERAL:Ltextwarrior/common/CType;

    if-eq v3, v7, :cond_82

    sget-object v7, Ltextwarrior/common/CType;->COMMENT:Ltextwarrior/common/CType;

    if-eq v3, v7, :cond_82

    .line 236
    new-instance v6, Ltextwarrior/common/Pair;

    const/4 v7, 0x1

    invoke-direct {v6, v5, v7}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_df

    .line 238
    :cond_82
    invoke-virtual {v1, v6}, Ltextwarrior/common/Language;->isName(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a2

    sget-object v6, Ltextwarrior/common/CType;->STRING:Ltextwarrior/common/CType;

    if-eq v3, v6, :cond_a2

    sget-object v6, Ltextwarrior/common/CType;->STRING_LITERAL:Ltextwarrior/common/CType;

    if-eq v3, v6, :cond_a2

    sget-object v6, Ltextwarrior/common/CType;->CHARACTER_LITERAL:Ltextwarrior/common/CType;

    if-eq v3, v6, :cond_a2

    sget-object v6, Ltextwarrior/common/CType;->COMMENT:Ltextwarrior/common/CType;

    if-eq v3, v6, :cond_a2

    .line 240
    new-instance v6, Ltextwarrior/common/Pair;

    const/4 v7, 0x3

    invoke-direct {v6, v5, v7}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_df

    .line 244
    :cond_a2
    sget-object v6, Ltextwarrior/common/Lexer$1;->$SwitchMap$textwarrior$common$CType:[I

    invoke-virtual {v3}, Ltextwarrior/common/CType;->ordinal()I

    move-result v7

    aget v6, v6, v7

    packed-switch v6, :pswitch_data_104

    .line 279
    new-instance v6, Ltextwarrior/common/Pair;

    goto :goto_d9

    .line 263
    :pswitch_b0
    new-instance v6, Ltextwarrior/common/Pair;

    const/4 v7, 0x4

    invoke-direct {v6, v5, v7}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_df

    .line 258
    :pswitch_ba
    new-instance v6, Ltextwarrior/common/Pair;

    const/16 v7, 0x32

    invoke-direct {v6, v5, v7}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_df

    .line 252
    :pswitch_c5
    new-instance v6, Ltextwarrior/common/Pair;

    const/16 v7, 0x28

    invoke-direct {v6, v5, v7}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_df

    .line 248
    :pswitch_d0
    new-instance v6, Ltextwarrior/common/Pair;

    invoke-direct {v6, v5, v4}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_df

    .line 279
    :goto_d9
    invoke-direct {v6, v5, v4}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    :goto_df
    invoke-virtual {v0}, Ltextwarrior/common/CLexer;->yytext()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6
    :try_end_e7
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_e7} :catch_ea

    add-int/2addr v5, v6

    goto/16 :goto_31

    :catch_ea
    move-exception v6

    .line 285
    invoke-virtual {v6}, Ljava/lang/Exception;->printStackTrace()V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_31

    .line 290
    :cond_f2
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_100

    .line 292
    new-instance v0, Ltextwarrior/common/Pair;

    invoke-direct {v0, v4, v4}, Ltextwarrior/common/Pair;-><init>(II)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    :cond_100
    iput-object v2, p0, Ltextwarrior/common/Lexer$LexThread;->_tokens:Ljava/util/List;

    return-void

    nop

    :pswitch_data_104
    .packed-switch 0x1
        :pswitch_d0
        :pswitch_c5
        :pswitch_ba
        :pswitch_ba
        :pswitch_b0
        :pswitch_b0
    .end packed-switch
.end method
