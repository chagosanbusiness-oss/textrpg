.class LExtensions/CRunAndroid$13;
.super LRuntime/PermissionsResultAction;
.source "CRunAndroid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroid;->action(ILActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroid;

.field final synthetic val$filename2:Ljava/lang/String;

.field final synthetic val$h:I

.field final synthetic val$w:I

.field final synthetic val$x:I

.field final synthetic val$y:I


# direct methods
.method constructor <init>(LExtensions/CRunAndroid;Ljava/lang/String;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$filename2",
            "val$x",
            "val$y",
            "val$w",
            "val$h"
        }
    .end annotation

    .line 1010
    iput-object p1, p0, LExtensions/CRunAndroid$13;->this$0:LExtensions/CRunAndroid;

    iput-object p2, p0, LExtensions/CRunAndroid$13;->val$filename2:Ljava/lang/String;

    iput p3, p0, LExtensions/CRunAndroid$13;->val$x:I

    iput p4, p0, LExtensions/CRunAndroid$13;->val$y:I

    iput p5, p0, LExtensions/CRunAndroid$13;->val$w:I

    iput p6, p0, LExtensions/CRunAndroid$13;->val$h:I

    invoke-direct {p0}, LRuntime/PermissionsResultAction;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    const-string p1, "MMFRuntime"

    const-string v0, "Storage permissions non granted..."

    .line 1019
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onGranted()V
    .locals 6

    .line 1014
    iget-object v0, p0, LExtensions/CRunAndroid$13;->this$0:LExtensions/CRunAndroid;

    iget-object v1, p0, LExtensions/CRunAndroid$13;->val$filename2:Ljava/lang/String;

    iget v2, p0, LExtensions/CRunAndroid$13;->val$x:I

    iget v3, p0, LExtensions/CRunAndroid$13;->val$y:I

    iget v4, p0, LExtensions/CRunAndroid$13;->val$w:I

    iget v5, p0, LExtensions/CRunAndroid$13;->val$h:I

    invoke-static/range {v0 .. v5}, LExtensions/CRunAndroid;->access$300(LExtensions/CRunAndroid;Ljava/lang/String;IIII)V

    return-void
.end method
