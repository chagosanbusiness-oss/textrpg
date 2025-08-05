.class LExtensions/CRunkcedit$10;
.super Ljava/lang/Object;
.source "CRunkcedit.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunkcedit;->action(ILActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunkcedit;


# direct methods
.method constructor <init>(LExtensions/CRunkcedit;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 922
    iput-object p1, p0, LExtensions/CRunkcedit$10;->this$0:LExtensions/CRunkcedit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 926
    iget-object v0, p0, LExtensions/CRunkcedit$10;->this$0:LExtensions/CRunkcedit;

    iget-object v0, v0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 927
    iget-object v0, p0, LExtensions/CRunkcedit$10;->this$0:LExtensions/CRunkcedit;

    iget-object v0, v0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method
