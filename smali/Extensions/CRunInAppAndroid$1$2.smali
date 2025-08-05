.class LExtensions/CRunInAppAndroid$1$2;
.super Ljava/lang/Object;
.source "CRunInAppAndroid.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunInAppAndroid$1;->OnPurchaseUpdateFinished(Ljava/util/List;ILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LExtensions/CRunInAppAndroid$1;

.field final synthetic val$SkuType:Ljava/lang/String;

.field final synthetic val$lastId:I

.field final synthetic val$result:I


# direct methods
.method constructor <init>(LExtensions/CRunInAppAndroid$1;Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$1",
            "val$SkuType",
            "val$lastId",
            "val$result"
        }
    .end annotation

    .line 353
    iput-object p1, p0, LExtensions/CRunInAppAndroid$1$2;->this$1:LExtensions/CRunInAppAndroid$1;

    iput-object p2, p0, LExtensions/CRunInAppAndroid$1$2;->val$SkuType:Ljava/lang/String;

    iput p3, p0, LExtensions/CRunInAppAndroid$1$2;->val$lastId:I

    iput p4, p0, LExtensions/CRunInAppAndroid$1$2;->val$result:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 356
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1$2;->val$SkuType:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v1, "inapp"

    .line 358
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 359
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1$2;->this$1:LExtensions/CRunInAppAndroid$1;

    iget-object v0, v0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object v0, v0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/4 v1, 0x2

    iget v2, p0, LExtensions/CRunInAppAndroid$1$2;->val$lastId:I

    invoke-virtual {v0, v1, v2}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_0

    .line 361
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1$2;->this$1:LExtensions/CRunInAppAndroid$1;

    iget-object v0, v0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object v0, v0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/4 v1, 0x4

    iget v2, p0, LExtensions/CRunInAppAndroid$1$2;->val$lastId:I

    invoke-virtual {v0, v1, v2}, LObjects/CExtension;->generateEvent(II)V

    .line 365
    :cond_1
    :goto_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1$2;->this$1:LExtensions/CRunInAppAndroid$1;

    iget-object v0, v0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object v1, p0, LExtensions/CRunInAppAndroid$1$2;->this$1:LExtensions/CRunInAppAndroid$1;

    iget-object v1, v1, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget v2, p0, LExtensions/CRunInAppAndroid$1$2;->val$result:I

    invoke-static {v1, v2}, LExtensions/CRunInAppAndroid;->access$402(LExtensions/CRunInAppAndroid;I)I

    move-result v1

    invoke-static {v0, v1}, LExtensions/CRunInAppAndroid;->access$202(LExtensions/CRunInAppAndroid;I)I

    .line 366
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1$2;->this$1:LExtensions/CRunInAppAndroid$1;

    iget-object v0, v0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object v1, p0, LExtensions/CRunInAppAndroid$1$2;->this$1:LExtensions/CRunInAppAndroid$1;

    iget-object v1, v1, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    const-string v2, "Purchase failed"

    invoke-static {v1, v2}, LExtensions/CRunInAppAndroid;->access$902(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LExtensions/CRunInAppAndroid;->access$302(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;

    .line 367
    iget-object v0, p0, LExtensions/CRunInAppAndroid$1$2;->this$1:LExtensions/CRunInAppAndroid$1;

    iget-object v0, v0, LExtensions/CRunInAppAndroid$1;->this$0:LExtensions/CRunInAppAndroid;

    iget-object v0, v0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v1, 0xb

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method
