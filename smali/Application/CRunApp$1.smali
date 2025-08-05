.class LApplication/CRunApp$1;
.super Ljava/lang/Object;
.source "CRunApp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LApplication/CRunApp;->retrieveHFile(Ljava/lang/String;LApplication/CRunApp$FileRetrievedHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LApplication/CRunApp;

.field final synthetic val$handler:LApplication/CRunApp$FileRetrievedHandler;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(LApplication/CRunApp;Ljava/lang/String;LApplication/CRunApp$FileRetrievedHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$path",
            "val$handler"
        }
    .end annotation

    .line 2028
    iput-object p1, p0, LApplication/CRunApp$1;->this$0:LApplication/CRunApp;

    iput-object p2, p0, LApplication/CRunApp$1;->val$path:Ljava/lang/String;

    iput-object p3, p0, LApplication/CRunApp$1;->val$handler:LApplication/CRunApp$FileRetrievedHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2032
    iget-object v0, p0, LApplication/CRunApp$1;->this$0:LApplication/CRunApp;

    iget-object v1, p0, LApplication/CRunApp$1;->val$path:Ljava/lang/String;

    invoke-virtual {v0, v1}, LApplication/CRunApp;->openHFile(Ljava/lang/String;)LApplication/CRunApp$HFile;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2036
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LApplication/CRunApp$1$1;

    invoke-direct {v1, p0}, LApplication/CRunApp$1$1;-><init>(LApplication/CRunApp$1;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnRuntimeThread(Ljava/lang/Runnable;)V

    return-void

    .line 2046
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HFile-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2048
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v3, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    invoke-virtual {v2, v3, v1}, LRuntime/MMFRuntime;->inputStreamToFile(Ljava/io/InputStream;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2050
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, LApplication/CRunApp$1$2;

    invoke-direct {v3, p0}, LApplication/CRunApp$1$2;-><init>(LApplication/CRunApp$1;)V

    invoke-virtual {v2, v3}, LRuntime/MMFRuntime;->runOnRuntimeThread(Ljava/lang/Runnable;)V

    .line 2060
    :cond_1
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, LApplication/CRunApp$1$3;

    invoke-direct {v3, p0, v0, v1}, LApplication/CRunApp$1$3;-><init>(LApplication/CRunApp$1;LApplication/CRunApp$HFile;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, LRuntime/MMFRuntime;->runOnRuntimeThread(Ljava/lang/Runnable;)V

    return-void
.end method
