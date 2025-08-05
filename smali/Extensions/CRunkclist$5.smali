.class LExtensions/CRunkclist$5;
.super Ljava/lang/Object;
.source "CRunkclist.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunkclist;->createView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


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

    .line 402
    iput-object p1, p0, LExtensions/CRunkclist$5;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "v",
            "keyCode",
            "event"
        }
    .end annotation

    .line 405
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_1

    const/16 p1, 0x3d

    if-eq p2, p1, :cond_0

    const/16 p1, 0x16

    if-ne p2, p1, :cond_1

    .line 406
    :cond_0
    iget-object p1, p0, LExtensions/CRunkclist$5;->this$0:LExtensions/CRunkclist;

    invoke-virtual {p1}, LExtensions/CRunkclist;->focusNext()Z

    return v0

    .line 409
    :cond_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_2

    const/16 p1, 0x15

    if-ne p2, p1, :cond_2

    .line 410
    iget-object p1, p0, LExtensions/CRunkclist$5;->this$0:LExtensions/CRunkclist;

    invoke-virtual {p1}, LExtensions/CRunkclist;->focusNext()Z

    return v0

    .line 413
    :cond_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_3

    const/16 p1, 0x42

    if-ne p2, p1, :cond_3

    .line 414
    iget-object p1, p0, LExtensions/CRunkclist$5;->this$0:LExtensions/CRunkclist;

    invoke-virtual {p1}, LExtensions/CRunkclist;->focusNext()Z

    return v0

    :cond_3
    const/4 p1, 0x0

    return p1
.end method
