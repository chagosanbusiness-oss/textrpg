.class LExtensions/CRunkclist$BadIndexException;
.super Ljava/lang/Exception;
.source "CRunkclist.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunkclist;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BadIndexException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0xa8d8fb6a5L


# instance fields
.field final synthetic this$0:LExtensions/CRunkclist;


# direct methods
.method constructor <init>(LExtensions/CRunkclist;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 236
    iput-object p1, p0, LExtensions/CRunkclist$BadIndexException;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    return-void
.end method
