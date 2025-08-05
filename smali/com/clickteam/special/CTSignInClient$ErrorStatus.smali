.class Lcom/clickteam/special/CTSignInClient$ErrorStatus;
.super Ljava/lang/Object;
.source "CTSignInClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/clickteam/special/CTSignInClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ErrorStatus"
.end annotation


# instance fields
.field code:I

.field message:Ljava/lang/String;

.field final synthetic this$0:Lcom/clickteam/special/CTSignInClient;


# direct methods
.method constructor <init>(Lcom/clickteam/special/CTSignInClient;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->this$0:Lcom/clickteam/special/CTSignInClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    invoke-virtual {p0}, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->clear()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    const-string v0, ""

    .line 56
    iput-object v0, p0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    return-void
.end method
