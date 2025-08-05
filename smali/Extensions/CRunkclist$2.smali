.class LExtensions/CRunkclist$2;
.super Ljava/lang/Object;
.source "CRunkclist.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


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

    .line 354
    iput-object p1, p0, LExtensions/CRunkclist$2;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "parent",
            "view",
            "position",
            "id"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 359
    iget-object p1, p0, LExtensions/CRunkclist$2;->this$0:LExtensions/CRunkclist;

    iput p3, p1, LExtensions/CRunkclist;->selection:I

    if-eqz p2, :cond_1

    .line 361
    invoke-virtual {p2}, Landroid/view/View;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_0

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->isCursorVisible()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 363
    :cond_0
    iget-object p1, p0, LExtensions/CRunkclist$2;->this$0:LExtensions/CRunkclist;

    iget-object p2, p1, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {p2}, LObjects/CExtension;->getEventCount()I

    move-result p2

    iput p2, p1, LExtensions/CRunkclist;->clickLoop:I

    .line 364
    iget-object p1, p0, LExtensions/CRunkclist$2;->this$0:LExtensions/CRunkclist;

    iget-object p1, p1, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    const/4 p2, 0x3

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, LObjects/CExtension;->pushEvent(II)V

    :cond_1
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "parent"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 371
    iget-object p1, p0, LExtensions/CRunkclist$2;->this$0:LExtensions/CRunkclist;

    const/4 v0, 0x0

    iput-boolean v0, p1, LExtensions/CRunkclist;->onfocus:Z

    return-void
.end method
