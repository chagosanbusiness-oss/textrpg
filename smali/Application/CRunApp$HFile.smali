.class public LApplication/CRunApp$HFile;
.super Ljava/lang/Object;
.source "CRunApp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LApplication/CRunApp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "HFile"
.end annotation


# instance fields
.field public connection:Ljava/net/HttpURLConnection;

.field public stream:Ljava/io/InputStream;

.field final synthetic this$0:LApplication/CRunApp;


# direct methods
.method public constructor <init>(LApplication/CRunApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 1845
    iput-object p1, p0, LApplication/CRunApp$HFile;->this$0:LApplication/CRunApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 1852
    iget-object v0, p0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1855
    :try_start_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1861
    :catch_0
    iput-object v1, p0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    .line 1864
    :cond_0
    iget-object v0, p0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_1

    .line 1866
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1867
    iput-object v1, p0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    :cond_1
    return-void
.end method

.method public finalize()V
    .locals 0

    .line 1874
    invoke-virtual {p0}, LApplication/CRunApp$HFile;->close()V

    return-void
.end method
