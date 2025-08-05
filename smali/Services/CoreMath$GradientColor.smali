.class public LServices/CoreMath$GradientColor;
.super Ljava/lang/Object;
.source "CoreMath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/CoreMath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GradientColor"
.end annotation


# instance fields
.field public a:LServices/CoreMath$ColorRGBA;

.field public b:LServices/CoreMath$ColorRGBA;

.field public c:LServices/CoreMath$ColorRGBA;

.field public d:LServices/CoreMath$ColorRGBA;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 563
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 564
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0}, LServices/CoreMath$ColorRGBA;-><init>()V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->a:LServices/CoreMath$ColorRGBA;

    .line 565
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0}, LServices/CoreMath$ColorRGBA;-><init>()V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->b:LServices/CoreMath$ColorRGBA;

    .line 566
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0}, LServices/CoreMath$ColorRGBA;-><init>()V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->c:LServices/CoreMath$ColorRGBA;

    .line 567
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0}, LServices/CoreMath$ColorRGBA;-><init>()V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->d:LServices/CoreMath$ColorRGBA;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 571
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 572
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->a:LServices/CoreMath$ColorRGBA;

    .line 573
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->b:LServices/CoreMath$ColorRGBA;

    .line 574
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->c:LServices/CoreMath$ColorRGBA;

    .line 575
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->d:LServices/CoreMath$ColorRGBA;

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "b",
            "c",
            "d"
        }
    .end annotation

    .line 615
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 616
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->a:LServices/CoreMath$ColorRGBA;

    .line 617
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->b:LServices/CoreMath$ColorRGBA;

    .line 618
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p3}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->c:LServices/CoreMath$ColorRGBA;

    .line 619
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p4}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->d:LServices/CoreMath$ColorRGBA;

    return-void
.end method

.method public constructor <init>(IIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "b",
            "horizontal"
        }
    .end annotation

    .line 623
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p3, :cond_0

    .line 626
    new-instance p3, LServices/CoreMath$ColorRGBA;

    invoke-direct {p3, p1}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p3, p0, LServices/CoreMath$GradientColor;->a:LServices/CoreMath$ColorRGBA;

    .line 627
    new-instance p3, LServices/CoreMath$ColorRGBA;

    invoke-direct {p3, p1}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p3, p0, LServices/CoreMath$GradientColor;->c:LServices/CoreMath$ColorRGBA;

    .line 629
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->b:LServices/CoreMath$ColorRGBA;

    .line 630
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->d:LServices/CoreMath$ColorRGBA;

    goto :goto_0

    .line 634
    :cond_0
    new-instance p3, LServices/CoreMath$ColorRGBA;

    invoke-direct {p3, p1}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p3, p0, LServices/CoreMath$GradientColor;->a:LServices/CoreMath$ColorRGBA;

    .line 635
    new-instance p3, LServices/CoreMath$ColorRGBA;

    invoke-direct {p3, p1}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p3, p0, LServices/CoreMath$GradientColor;->b:LServices/CoreMath$ColorRGBA;

    .line 637
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->c:LServices/CoreMath$ColorRGBA;

    .line 638
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(I)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->d:LServices/CoreMath$ColorRGBA;

    :goto_0
    return-void
.end method

.method public constructor <init>(LServices/CoreMath$ColorRGBA;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 579
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 580
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->a:LServices/CoreMath$ColorRGBA;

    .line 581
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->b:LServices/CoreMath$ColorRGBA;

    .line 582
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->c:LServices/CoreMath$ColorRGBA;

    .line 583
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->d:LServices/CoreMath$ColorRGBA;

    return-void
.end method

.method public constructor <init>(LServices/CoreMath$ColorRGBA;LServices/CoreMath$ColorRGBA;LServices/CoreMath$ColorRGBA;LServices/CoreMath$ColorRGBA;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "b",
            "c",
            "d"
        }
    .end annotation

    .line 607
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 608
    new-instance v0, LServices/CoreMath$ColorRGBA;

    invoke-direct {v0, p1}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object v0, p0, LServices/CoreMath$GradientColor;->a:LServices/CoreMath$ColorRGBA;

    .line 609
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->b:LServices/CoreMath$ColorRGBA;

    .line 610
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p3}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->c:LServices/CoreMath$ColorRGBA;

    .line 611
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p4}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->d:LServices/CoreMath$ColorRGBA;

    return-void
.end method

.method public constructor <init>(LServices/CoreMath$ColorRGBA;LServices/CoreMath$ColorRGBA;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "b",
            "horizontal"
        }
    .end annotation

    .line 587
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p3, :cond_0

    .line 590
    new-instance p3, LServices/CoreMath$ColorRGBA;

    invoke-direct {p3, p1}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p3, p0, LServices/CoreMath$GradientColor;->a:LServices/CoreMath$ColorRGBA;

    .line 591
    new-instance p3, LServices/CoreMath$ColorRGBA;

    invoke-direct {p3, p1}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p3, p0, LServices/CoreMath$GradientColor;->c:LServices/CoreMath$ColorRGBA;

    .line 593
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->b:LServices/CoreMath$ColorRGBA;

    .line 594
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->d:LServices/CoreMath$ColorRGBA;

    goto :goto_0

    .line 598
    :cond_0
    new-instance p3, LServices/CoreMath$ColorRGBA;

    invoke-direct {p3, p1}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p3, p0, LServices/CoreMath$GradientColor;->a:LServices/CoreMath$ColorRGBA;

    .line 599
    new-instance p3, LServices/CoreMath$ColorRGBA;

    invoke-direct {p3, p1}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p3, p0, LServices/CoreMath$GradientColor;->b:LServices/CoreMath$ColorRGBA;

    .line 601
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->c:LServices/CoreMath$ColorRGBA;

    .line 602
    new-instance p1, LServices/CoreMath$ColorRGBA;

    invoke-direct {p1, p2}, LServices/CoreMath$ColorRGBA;-><init>(LServices/CoreMath$ColorRGBA;)V

    iput-object p1, p0, LServices/CoreMath$GradientColor;->d:LServices/CoreMath$ColorRGBA;

    :goto_0
    return-void
.end method
