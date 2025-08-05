.class LApplication/CRunApp$1$2;
.super Ljava/lang/Object;
.source "CRunApp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LApplication/CRunApp$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LApplication/CRunApp$1;


# direct methods
.method constructor <init>(LApplication/CRunApp$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    .line 2051
    iput-object p1, p0, LApplication/CRunApp$1$2;->this$1:LApplication/CRunApp$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2055
    iget-object v0, p0, LApplication/CRunApp$1$2;->this$1:LApplication/CRunApp$1;

    iget-object v0, v0, LApplication/CRunApp$1;->val$handler:LApplication/CRunApp$FileRetrievedHandler;

    invoke-virtual {v0}, LApplication/CRunApp$FileRetrievedHandler;->onFailure()V

    return-void
.end method
