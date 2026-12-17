###### Class org.eclipse.jgit.revwalk.filter.ObjectFilter (org.eclipse.jgit.revwalk.filter.ObjectFilter)
.class public abstract Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;
.super Ljava/lang/Object;
.source "ObjectFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/filter/ObjectFilter$AllFilter;
    }
.end annotation


# static fields
.field public static final ALL:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 31
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter$AllFilter;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter$AllFilter;-><init>(Lorg/eclipse/jgit/revwalk/filter/ObjectFilter$AllFilter;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract include(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.revwalk.filter.ObjectFilter.AllFilter (org.eclipse.jgit.revwalk.filter.ObjectFilter$AllFilter)
.class final Lorg/eclipse/jgit/revwalk/filter/ObjectFilter$AllFilter;
.super Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;
.source "ObjectFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AllFilter"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/filter/ObjectFilter$AllFilter;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter$AllFilter;-><init>()V

    return-void
.end method


# virtual methods
.method public include(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3

    const/4 p1, 0x1

    return p1
.end method
