.class public LExtensions/CRunparserElement;
.super Ljava/lang/Object;
.source "CRunparserElement.java"


# instance fields
.field endIndex:I

.field index:I

.field text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "text",
            "index"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, LExtensions/CRunparserElement;->text:Ljava/lang/String;

    .line 28
    iput p2, p0, LExtensions/CRunparserElement;->index:I

    .line 29
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p2, p1

    iput p2, p0, LExtensions/CRunparserElement;->endIndex:I

    return-void
.end method
