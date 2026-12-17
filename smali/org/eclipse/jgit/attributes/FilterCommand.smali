###### Class org.eclipse.jgit.attributes.FilterCommand (org.eclipse.jgit.attributes.FilterCommand)
.class public abstract Lorg/eclipse/jgit/attributes/FilterCommand;
.super Ljava/lang/Object;
.source "FilterCommand.java"


# instance fields
.field protected in:Ljava/io/InputStream;

.field protected out:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/eclipse/jgit/attributes/FilterCommand;->in:Ljava/io/InputStream;

    .line 48
    iput-object p2, p0, Lorg/eclipse/jgit/attributes/FilterCommand;->out:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method public abstract run()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
