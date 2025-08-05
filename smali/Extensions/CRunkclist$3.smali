.class LExtensions/CRunkclist$3;
.super Ljava/lang/Object;
.source "CRunkclist.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 376
    iput-object p1, p0, LExtensions/CRunkclist$3;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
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

    if-eqz p2, :cond_0

    .line 382
    iget-object p1, p0, LExtensions/CRunkclist$3;->this$0:LExtensions/CRunkclist;

    iput p3, p1, LExtensions/CRunkclist;->selection:I

    .line 383
    iget-object p1, p0, LExtensions/CRunkclist$3;->this$0:LExtensions/CRunkclist;

    const/4 p2, 0x1

    iput-boolean p2, p1, LExtensions/CRunkclist;->onfocus:Z

    .line 384
    iget-object p1, p0, LExtensions/CRunkclist$3;->this$0:LExtensions/CRunkclist;

    iget-object p2, p1, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {p2}, LObjects/CExtension;->getEventCount()I

    move-result p2

    iput p2, p1, LExtensions/CRunkclist;->clickLoop:I

    .line 385
    iget-object p1, p0, LExtensions/CRunkclist$3;->this$0:LExtensions/CRunkclist;

    iget-object p1, p1, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    const/4 p2, 0x2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, LObjects/CExtension;->pushEvent(II)V

    .line 386
    iget-object p1, p0, LExtensions/CRunkclist$3;->this$0:LExtensions/CRunkclist;

    iget-object p1, p1, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    const/4 p2, 0x3

    invoke-virtual {p1, p2, p3}, LObjects/CExtension;->pushEvent(II)V

    :cond_0
    return-void
.end method
