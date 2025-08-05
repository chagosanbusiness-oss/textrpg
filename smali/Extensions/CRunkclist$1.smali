.class LExtensions/CRunkclist$1;
.super Ljava/lang/Object;
.source "CRunkclist.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunkclist;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "LExtensions/CRunkclist$ListData;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(LExtensions/CRunkclist$ListData;LExtensions/CRunkclist$ListData;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "a",
            "b"
        }
    .end annotation

    .line 102
    invoke-virtual {p1}, LExtensions/CRunkclist$ListData;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, LExtensions/CRunkclist$ListData;->getData()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "a",
            "b"
        }
    .end annotation

    .line 97
    check-cast p1, LExtensions/CRunkclist$ListData;

    check-cast p2, LExtensions/CRunkclist$ListData;

    invoke-virtual {p0, p1, p2}, LExtensions/CRunkclist$1;->compare(LExtensions/CRunkclist$ListData;LExtensions/CRunkclist$ListData;)I

    move-result p1

    return p1
.end method
