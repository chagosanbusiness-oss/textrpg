.class LServices/INIgroups$ItemInsensitiveMap;
.super Ljava/util/LinkedHashMap;
.source "INIgroups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/INIgroups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ItemInsensitiveMap"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/String;",
        "LServices/INIitems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:LServices/INIgroups;


# direct methods
.method private constructor <init>(LServices/INIgroups;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 147
    iput-object p1, p0, LServices/INIgroups$ItemInsensitiveMap;->this$0:LServices/INIgroups;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(LServices/INIgroups;LServices/INIgroups$1;)V
    .locals 0

    .line 147
    invoke-direct {p0, p1}, LServices/INIgroups$ItemInsensitiveMap;-><init>(LServices/INIgroups;)V

    return-void
.end method


# virtual methods
.method public containsKey(Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "key"
        }
    .end annotation

    .line 163
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public get(Ljava/lang/String;)LServices/INIitems;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "key"
        }
    .end annotation

    .line 159
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LServices/INIitems;

    return-object p1
.end method

.method public put(Ljava/lang/String;LServices/INIitems;)LServices/INIitems;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "key",
            "items"
        }
    .end annotation

    .line 151
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LServices/INIitems;

    return-object p1
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "key",
            "items"
        }
    .end annotation

    .line 146
    check-cast p1, Ljava/lang/String;

    check-cast p2, LServices/INIitems;

    invoke-virtual {p0, p1, p2}, LServices/INIgroups$ItemInsensitiveMap;->put(Ljava/lang/String;LServices/INIitems;)LServices/INIitems;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/String;)LServices/INIitems;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "key"
        }
    .end annotation

    .line 155
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LServices/INIitems;

    return-object p1
.end method
