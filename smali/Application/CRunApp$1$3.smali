.class LApplication/CRunApp$1$3;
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

.field final synthetic val$file:LApplication/CRunApp$HFile;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(LApplication/CRunApp$1;LApplication/CRunApp$HFile;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$1",
            "val$file",
            "val$id"
        }
    .end annotation

    .line 2061
    iput-object p1, p0, LApplication/CRunApp$1$3;->this$1:LApplication/CRunApp$1;

    iput-object p2, p0, LApplication/CRunApp$1$3;->val$file:LApplication/CRunApp$HFile;

    iput-object p3, p0, LApplication/CRunApp$1$3;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 2067
    :try_start_0
    iget-object v0, p0, LApplication/CRunApp$1$3;->this$1:LApplication/CRunApp$1;

    iget-object v0, v0, LApplication/CRunApp$1;->val$handler:LApplication/CRunApp$FileRetrievedHandler;

    iget-object v1, p0, LApplication/CRunApp$1$3;->val$file:LApplication/CRunApp$HFile;

    new-instance v2, Ljava/io/FileInputStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v4}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, LApplication/CRunApp$1$3;->val$id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LApplication/CRunApp$FileRetrievedHandler;->onRetrieved(LApplication/CRunApp$HFile;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2071
    :catch_0
    iget-object v0, p0, LApplication/CRunApp$1$3;->this$1:LApplication/CRunApp$1;

    iget-object v0, v0, LApplication/CRunApp$1;->val$handler:LApplication/CRunApp$FileRetrievedHandler;

    invoke-virtual {v0}, LApplication/CRunApp$FileRetrievedHandler;->onFailure()V

    .line 2074
    :goto_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, p0, LApplication/CRunApp$1$3;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->deleteFile(Ljava/lang/String;)Z

    return-void
.end method
