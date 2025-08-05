.class LServices/INIFile$GroupInsensitiveMap;
.super Ljava/util/LinkedHashMap;
.source "INIFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/INIFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GroupInsensitiveMap"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/String;",
        "LServices/INIgroups;",
        ">;"
    }
.end annotation


# static fields
.field static final serialVersionUID:J = 0x74ba80fL


# instance fields
.field final synthetic this$0:LServices/INIFile;


# direct methods
.method private constructor <init>(LServices/INIFile;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 840
    iput-object p1, p0, LServices/INIFile$GroupInsensitiveMap;->this$0:LServices/INIFile;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(LServices/INIFile;LServices/INIFile$1;)V
    .locals 0

    .line 840
    invoke-direct {p0, p1}, LServices/INIFile$GroupInsensitiveMap;-><init>(LServices/INIFile;)V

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

    .line 858
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public get(Ljava/lang/String;)LServices/INIgroups;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "key"
        }
    .end annotation

    .line 850
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LServices/INIgroups;

    return-object p1
.end method

.method public put(Ljava/lang/String;LServices/INIgroups;)LServices/INIgroups;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "key",
            "groups"
        }
    .end annotation

    .line 846
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LServices/INIgroups;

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
            "groups"
        }
    .end annotation

    .line 839
    check-cast p1, Ljava/lang/String;

    check-cast p2, LServices/INIgroups;

    invoke-virtual {p0, p1, p2}, LServices/INIFile$GroupInsensitiveMap;->put(Ljava/lang/String;LServices/INIgroups;)LServices/INIgroups;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/String;)LServices/INIgroups;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "key"
        }
    .end annotation

    .line 854
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LServices/INIgroups;

    return-object p1
.end method
