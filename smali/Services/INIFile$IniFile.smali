.class public LServices/INIFile$IniFile;
.super Ljava/lang/Object;
.source "INIFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/INIFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "IniFile"
.end annotation


# instance fields
.field public connection:Ljava/net/HttpURLConnection;

.field public stream:Ljava/io/InputStream;

.field final synthetic this$0:LServices/INIFile;


# direct methods
.method public constructor <init>(LServices/INIFile;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 725
    iput-object p1, p0, LServices/INIFile$IniFile;->this$0:LServices/INIFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 732
    iget-object v0, p0, LServices/INIFile$IniFile;->stream:Ljava/io/InputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 735
    :try_start_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 741
    :catch_0
    iput-object v1, p0, LServices/INIFile$IniFile;->stream:Ljava/io/InputStream;

    .line 744
    :cond_0
    iget-object v0, p0, LServices/INIFile$IniFile;->connection:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_1

    .line 746
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 747
    iput-object v1, p0, LServices/INIFile$IniFile;->connection:Ljava/net/HttpURLConnection;

    :cond_1
    return-void
.end method

.method public finalize()V
    .locals 0

    .line 753
    invoke-virtual {p0}, LServices/INIFile$IniFile;->close()V

    return-void
.end method
