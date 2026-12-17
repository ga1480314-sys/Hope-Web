###### Class org.apache.tools.ant.types.Commandline (org.apache.tools.ant.types.Commandline)
.class public Lorg/apache/tools/ant/types/Commandline;
.super Ljava/lang/Object;
.source "Commandline.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/Commandline$Argument;,
        Lorg/apache/tools/ant/types/Commandline$Marker;
    }
.end annotation


# static fields
.field protected static final DISCLAIMER:Ljava/lang/String;

.field private static final IS_WIN_9X:Z


# instance fields
.field private arguments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/types/Commandline$Argument;",
            ">;"
        }
    .end annotation
.end field

.field private executable:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string/jumbo v0, "win9x"

    .line 56
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/tools/ant/types/Commandline;->IS_WIN_9X:Z

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "%nThe \' characters around the executable and arguments are%nnot part of the command.%n"

    .line 68
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/Commandline;->DISCLAIMER:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->executable:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->executable:Ljava/lang/String;

    .line 78
    invoke-static {p1}, Lorg/apache/tools/ant/types/Commandline;->translateCommandline(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2c

    .line 79
    array-length v0, p1

    if-lez v0, :cond_2c

    const/4 v0, 0x0

    .line 80
    aget-object v0, p1, v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 81
    :goto_1d
    array-length v1, p1

    if-ge v0, v1, :cond_2c

    .line 82
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    :cond_2c
    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/types/Commandline;)Ljava/lang/String;
    .registers 1

    .line 54
    iget-object p0, p0, Lorg/apache/tools/ant/types/Commandline;->executable:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/types/Commandline;)Ljava/util/List;
    .registers 1

    .line 54
    iget-object p0, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    return-object p0
.end method

.method public static describeArguments(Lorg/apache/tools/ant/types/Commandline;)Ljava/lang/String;
    .registers 1

    .line 634
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Commandline;->getArguments()[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/apache/tools/ant/types/Commandline;->describeArguments([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static describeArguments([Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    .line 669
    invoke-static {p0, v0}, Lorg/apache/tools/ant/types/Commandline;->describeArguments([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static describeArguments([Ljava/lang/String;I)Ljava/lang/String;
    .registers 7

    const-string v0, ""

    if-eqz p0, :cond_40

    .line 683
    array-length v1, p0

    if-gt v1, p1, :cond_8

    goto :goto_40

    .line 686
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    .line 687
    array-length v4, p0

    if-le v4, p1, :cond_15

    const-string v0, "s"

    :cond_15
    const/4 v4, 0x0

    aput-object v0, v3, v4

    const-string v0, "argument%s:%n"

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 688
    :goto_21
    array-length v0, p0

    if-ge p1, v0, :cond_36

    new-array v0, v2, [Ljava/lang/Object;

    .line 689
    aget-object v3, p0, p1

    aput-object v3, v0, v4

    const-string v3, "\'%s\'%n"

    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_21

    .line 691
    :cond_36
    sget-object p0, Lorg/apache/tools/ant/types/Commandline;->DISCLAIMER:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 692
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_40
    :goto_40
    return-object v0
.end method

.method public static describeCommand(Lorg/apache/tools/ant/types/Commandline;)Ljava/lang/String;
    .registers 1

    .line 623
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Commandline;->getCommandline()[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/apache/tools/ant/types/Commandline;->describeCommand([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static describeCommand([Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p0, :cond_35

    .line 648
    array-length v0, p0

    if-nez v0, :cond_6

    goto :goto_35

    .line 651
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Executing \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 652
    array-length v1, p0

    const/4 v2, 0x1

    if-le v1, v2, :cond_2b

    const-string v1, " with "

    .line 653
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 654
    invoke-static {p0, v2}, Lorg/apache/tools/ant/types/Commandline;->describeArguments([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_30

    .line 656
    :cond_2b
    sget-object p0, Lorg/apache/tools/ant/types/Commandline;->DISCLAIMER:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 658
    :goto_30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_35
    :goto_35
    const-string p0, ""

    return-object p0
.end method

.method public static quoteArgument(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "\""

    .line 438
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "\'"

    if-eqz v1, :cond_2c

    .line 439
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x27

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 440
    :cond_24
    new-instance p0, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Can\'t handle single and double quotes in same argument"

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 445
    :cond_2c
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_48

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_48

    sget-boolean v1, Lorg/apache/tools/ant/types/Commandline;->IS_WIN_9X:Z

    if-eqz v1, :cond_47

    const-string v1, ";"

    .line 447
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_47

    goto :goto_48

    :cond_47
    return-object p0

    .line 448
    :cond_48
    :goto_48
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString([Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    if-eqz p0, :cond_2b

    .line 462
    array-length v0, p0

    if-nez v0, :cond_6

    goto :goto_2b

    .line 466
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 467
    array-length v1, p0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_26

    aget-object v3, p0, v2

    .line 468
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_1c

    const/16 v4, 0x20

    .line 469
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 471
    :cond_1c
    invoke-static {v3}, Lorg/apache/tools/ant/types/Commandline;->quoteArgument(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 473
    :cond_26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2b
    :goto_2b
    const-string p0, ""

    return-object p0
.end method

.method public static translateCommandline(Ljava/lang/String;)[Ljava/lang/String;
    .registers 12

    const/4 v0, 0x0

    if-eqz p0, :cond_ab

    .line 483
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_ab

    .line 493
    :cond_b
    new-instance v1, Ljava/util/StringTokenizer;

    const-string v2, "\"\' "

    const/4 v3, 0x1

    invoke-direct {v1, p0, v2, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 494
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 495
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move v5, v0

    move v6, v5

    .line 498
    :goto_1f
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v7

    const/4 v8, 0x2

    if-eqz v7, :cond_7a

    .line 499
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v7

    const-string v9, "\'"

    if-eq v6, v3, :cond_6d

    const-string v10, "\""

    if-eq v6, v8, :cond_62

    .line 518
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3a

    move v6, v3

    goto :goto_60

    .line 520
    :cond_3a
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_42

    move v6, v8

    goto :goto_60

    :cond_42
    const-string v8, " "

    .line 522
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5d

    if-nez v5, :cond_52

    .line 523
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_60

    .line 524
    :cond_52
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 525
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_60

    .line 528
    :cond_5d
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_60
    :goto_60
    move v5, v0

    goto :goto_1f

    .line 510
    :cond_62
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_69

    goto :goto_73

    .line 514
    :cond_69
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1f

    .line 502
    :cond_6d
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_76

    :goto_73
    move v6, v0

    move v5, v3

    goto :goto_1f

    .line 506
    :cond_76
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1f

    :cond_7a
    if-nez v5, :cond_82

    .line 534
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_89

    .line 535
    :cond_82
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_89
    if-eq v6, v3, :cond_96

    if-eq v6, v8, :cond_96

    new-array p0, v0, [Ljava/lang/String;

    .line 540
    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    .line 538
    :cond_96
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unbalanced quotes in "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ab
    :goto_ab
    new-array p0, v0, [Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public addArguments([Ljava/lang/String;)V
    .registers 6

    .line 363
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_10

    aget-object v2, p1, v1

    .line 364
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v3

    invoke-virtual {v3, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_10
    return-void
.end method

.method public addArgumentsToList(Ljava/util/ListIterator;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ListIterator<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 407
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Commandline$Argument;

    .line 408
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->getParts()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 410
    array-length v2, v1

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v2, :cond_6

    aget-object v4, v1, v3

    .line 411
    invoke-interface {p1, v4}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_24
    return-void
.end method

.method public addCommandToList(Ljava/util/ListIterator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ListIterator<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 384
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->executable:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 385
    invoke-interface {p1, v0}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 387
    :cond_7
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Commandline;->addArgumentsToList(Ljava/util/ListIterator;)V

    return-void
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 571
    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->executable:Ljava/lang/String;

    .line 572
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public clearArgs()V
    .registers 2

    .line 580
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .registers 4

    .line 559
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Commandline;

    .line 560
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;
    :try_end_f
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_f} :catch_10

    return-object v0

    :catch_10
    move-exception v0

    .line 563
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;
    .registers 2

    const/4 v0, 0x0

    .line 300
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument(Z)Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    return-object v0
.end method

.method public createArgument(Z)Lorg/apache/tools/ant/types/Commandline$Argument;
    .registers 4

    .line 314
    new-instance v0, Lorg/apache/tools/ant/types/Commandline$Argument;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Commandline$Argument;-><init>()V

    if-eqz p1, :cond_e

    .line 316
    iget-object p1, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_13

    .line 318
    :cond_e
    iget-object p1, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_13
    return-object v0
.end method

.method public createMarker()Lorg/apache/tools/ant/types/Commandline$Marker;
    .registers 3

    .line 592
    new-instance v0, Lorg/apache/tools/ant/types/Commandline$Marker;

    iget-object v1, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/types/Commandline$Marker;-><init>(Lorg/apache/tools/ant/types/Commandline;I)V

    return-object v0
.end method

.method public describeArguments()Ljava/lang/String;
    .registers 2

    .line 612
    invoke-static {p0}, Lorg/apache/tools/ant/types/Commandline;->describeArguments(Lorg/apache/tools/ant/types/Commandline;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public describeCommand()Ljava/lang/String;
    .registers 2

    .line 602
    invoke-static {p0}, Lorg/apache/tools/ant/types/Commandline;->describeCommand(Lorg/apache/tools/ant/types/Commandline;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getArguments()[Ljava/lang/String;
    .registers 3

    .line 396
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 397
    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/Commandline;->addArgumentsToList(Ljava/util/ListIterator;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 398
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getCommandline()[Ljava/lang/String;
    .registers 3

    .line 373
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 374
    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/Commandline;->addCommandToList(Ljava/util/ListIterator;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 375
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getExecutable()Ljava/lang/String;
    .registers 2

    .line 355
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->executable:Ljava/lang/String;

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Commandline$Argument;",
            ">;"
        }
    .end annotation

    .line 701
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline;->arguments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public setExecutable(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x1

    .line 329
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;Z)V

    return-void
.end method

.method public setExecutable(Ljava/lang/String;Z)V
    .registers 4

    if-eqz p1, :cond_1d

    .line 342
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1d

    :cond_9
    if-eqz p2, :cond_1b

    const/16 p2, 0x2f

    .line 346
    sget-char v0, Ljava/io/File;->separatorChar:C

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x5c

    sget-char v0, Ljava/io/File;->separatorChar:C

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 347
    :cond_1b
    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline;->executable:Ljava/lang/String;

    :cond_1d
    :goto_1d
    return-void
.end method

.method public size()I
    .registers 2

    .line 549
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Commandline;->getCommandline()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 423
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Commandline;->getCommandline()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Commandline;->toString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.types.Commandline.Argument (org.apache.tools.ant.types.Commandline$Argument)
.class public Lorg/apache/tools/ant/types/Commandline$Argument;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "Commandline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Commandline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Argument"
.end annotation


# instance fields
.field private parts:[Ljava/lang/String;

.field private prefix:Ljava/lang/String;

.field private suffix:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 97
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const-string v0, ""

    .line 101
    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->prefix:Ljava/lang/String;

    .line 102
    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->suffix:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public copyFrom(Lorg/apache/tools/ant/types/Commandline$Argument;)V
    .registers 3

    .line 189
    iget-object v0, p1, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    .line 190
    iget-object v0, p1, Lorg/apache/tools/ant/types/Commandline$Argument;->prefix:Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->prefix:Ljava/lang/String;

    .line 191
    iget-object p1, p1, Lorg/apache/tools/ant/types/Commandline$Argument;->suffix:Ljava/lang/String;

    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->suffix:Ljava/lang/String;

    return-void
.end method

.method public getParts()[Ljava/lang/String;
    .registers 6

    .line 199
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    if-eqz v0, :cond_43

    array-length v0, v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->prefix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->suffix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_43

    .line 202
    :cond_18
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    array-length v0, v0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_1e
    if-ge v2, v0, :cond_42

    .line 204
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->prefix:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->suffix:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :cond_42
    return-object v1

    .line 200
    :cond_43
    :goto_43
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    return-object v0
.end method

.method public setFile(Ljava/io/File;)V
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 156
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    return-void
.end method

.method public setLine(Ljava/lang/String;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    .line 122
    :cond_3
    invoke-static {p1}, Lorg/apache/tools/ant/types/Commandline;->translateCommandline(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    return-void
.end method

.method public setPath(Lorg/apache/tools/ant/types/Path;)V
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 133
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Path;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    return-void
.end method

.method public setPathref(Lorg/apache/tools/ant/types/Reference;)V
    .registers 4

    .line 144
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Commandline$Argument;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    .line 145
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 146
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v1

    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    return-void
.end method

.method public setPrefix(Ljava/lang/String;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    :cond_3
    const-string p1, ""

    .line 167
    :goto_5
    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->prefix:Ljava/lang/String;

    return-void
.end method

.method public setSuffix(Ljava/lang/String;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    :cond_3
    const-string p1, ""

    .line 178
    :goto_5
    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->suffix:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 110
    iput-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Argument;->parts:[Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.types.Commandline.Marker (org.apache.tools.ant.types.Commandline$Marker)
.class public Lorg/apache/tools/ant/types/Commandline$Marker;
.super Ljava/lang/Object;
.source "Commandline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Commandline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Marker"
.end annotation


# instance fields
.field private position:I

.field private prefix:Ljava/lang/String;

.field private realPos:I

.field private suffix:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/types/Commandline;


# direct methods
.method public static synthetic $r8$lambda$FXI71IL-u7K3v79N2wK7KCwB1D4([Ljava/lang/Object;)Ljava/util/stream/Stream;
    .registers 1

    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lorg/apache/tools/ant/types/Commandline;I)V
    .registers 3

    .line 227
    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->this$0:Lorg/apache/tools/ant/types/Commandline;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 219
    iput p1, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->realPos:I

    const-string p1, ""

    .line 220
    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->prefix:Ljava/lang/String;

    .line 221
    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->suffix:Ljava/lang/String;

    .line 228
    iput p2, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->position:I

    return-void
.end method


# virtual methods
.method public getPosition()I
    .registers 5

    .line 239
    iget v0, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->realPos:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3b

    .line 240
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->this$0:Lorg/apache/tools/ant/types/Commandline;

    invoke-static {v0}, Lorg/apache/tools/ant/types/Commandline;->access$000(Lorg/apache/tools/ant/types/Commandline;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    const/4 v0, 0x1

    :goto_10
    iget-object v1, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->this$0:Lorg/apache/tools/ant/types/Commandline;

    .line 241
    invoke-static {v1}, Lorg/apache/tools/ant/types/Commandline;->access$100(Lorg/apache/tools/ant/types/Commandline;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    iget v2, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->position:I

    int-to-long v2, v2

    invoke-interface {v1, v2, v3}, Ljava/util/stream/Stream;->limit(J)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/types/Commandline$Marker$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/Commandline$Marker$$ExternalSyntheticLambda0;-><init>()V

    .line 242
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/types/Commandline$Marker$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/Commandline$Marker$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->count()J

    move-result-wide v1

    long-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->realPos:I

    .line 244
    :cond_3b
    iget v0, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->realPos:I

    return v0
.end method

.method public getPrefix()Ljava/lang/String;
    .registers 2

    .line 264
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->prefix:Ljava/lang/String;

    return-object v0
.end method

.method public getSuffix()Ljava/lang/String;
    .registers 2

    .line 284
    iget-object v0, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->suffix:Ljava/lang/String;

    return-object v0
.end method

.method public setPrefix(Ljava/lang/String;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    :cond_3
    const-string p1, ""

    .line 254
    :goto_5
    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->prefix:Ljava/lang/String;

    return-void
.end method

.method public setSuffix(Ljava/lang/String;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    :cond_3
    const-string p1, ""

    .line 274
    :goto_5
    iput-object p1, p0, Lorg/apache/tools/ant/types/Commandline$Marker;->suffix:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.types.Commandline$Marker$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.Commandline$Marker$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/Commandline$Marker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/types/Commandline$Argument;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline$Argument;->getParts()[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.Commandline$Marker$$ExternalSyntheticLambda1 (org.apache.tools.ant.types.Commandline$Marker$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/types/Commandline$Marker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, [Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/types/Commandline$Marker;->$r8$lambda$FXI71IL-u7K3v79N2wK7KCwB1D4([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method
