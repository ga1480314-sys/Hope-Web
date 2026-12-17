###### Class org.eclipse.jgit.fnmatch.LastHead (org.eclipse.jgit.fnmatch.LastHead)
.class final Lorg/eclipse/jgit/fnmatch/LastHead;
.super Ljava/lang/Object;
.source "LastHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/Head;


# static fields
.field static final INSTANCE:Lorg/eclipse/jgit/fnmatch/Head;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    new-instance v0, Lorg/eclipse/jgit/fnmatch/LastHead;

    invoke-direct {v0}, Lorg/eclipse/jgit/fnmatch/LastHead;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/fnmatch/LastHead;->INSTANCE:Lorg/eclipse/jgit/fnmatch/Head;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNextHeads(C)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(C)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;"
        }
    .end annotation

    .line 28
    sget-object p1, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->EMPTY_HEAD_LIST:Ljava/util/List;

    return-object p1
.end method
