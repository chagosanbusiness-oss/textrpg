.class public LServices/INIgroups;
.super Ljava/lang/Object;
.source "INIgroups.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LServices/INIgroups$ItemInsensitiveMap;
    }
.end annotation


# instance fields
.field private GroupName:Ljava/lang/String;

.field private mItems:LServices/INIgroups$ItemInsensitiveMap;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "Group"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, LServices/INIgroups$ItemInsensitiveMap;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, LServices/INIgroups$ItemInsensitiveMap;-><init>(LServices/INIgroups;LServices/INIgroups$1;)V

    iput-object v0, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    .line 38
    iput-object p1, p0, LServices/INIgroups;->GroupName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public delItemsGroup()V
    .locals 1

    .line 59
    iget-object v0, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    if-eqz v0, :cond_0

    .line 60
    invoke-virtual {v0}, LServices/INIgroups$ItemInsensitiveMap;->clear()V

    :cond_0
    return-void
.end method

.method public getGroup()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, LServices/INIgroups;->GroupName:Ljava/lang/String;

    return-object v0
.end method

.method public getItem(Ljava/lang/String;)LServices/INIitems;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "Item"
        }
    .end annotation

    .line 106
    iget-object v0, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIgroups$ItemInsensitiveMap;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    iget-object v0, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIgroups$ItemInsensitiveMap;->get(Ljava/lang/String;)LServices/INIitems;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getItemNames()[Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    .line 83
    :try_start_0
    iget-object v1, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    invoke-virtual {v1}, LServices/INIgroups$ItemInsensitiveMap;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 85
    iget-object v1, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    invoke-virtual {v1}, LServices/INIgroups$ItemInsensitiveMap;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 86
    iget-object v2, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    invoke-virtual {v2}, LServices/INIgroups$ItemInsensitiveMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 88
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    aput-object v4, v1, v3
    :try_end_0
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    move-object v0, v1

    :cond_1
    return-object v0

    :catch_0
    const-string v1, "No such element error ..."

    .line 95
    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-object v0
.end method

.method public getItems()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "LServices/INIitems;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public removeItem(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "Item"
        }
    .end annotation

    .line 53
    iget-object v0, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LServices/INIgroups$ItemInsensitiveMap;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 54
    iget-object v0, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    invoke-virtual {v0, p1}, LServices/INIgroups$ItemInsensitiveMap;->remove(Ljava/lang/String;)LServices/INIitems;

    :cond_0
    return-void
.end method

.method public setGroup(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "Group"
        }
    .end annotation

    .line 48
    iput-object p1, p0, LServices/INIgroups;->GroupName:Ljava/lang/String;

    return-void
.end method

.method public setItem(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "Item",
            "Value"
        }
    .end annotation

    .line 65
    iget-object v0, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    if-eqz v0, :cond_0

    .line 66
    new-instance v1, LServices/INIitems;

    invoke-direct {v1, p1, p2}, LServices/INIitems;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, LServices/INIgroups$ItemInsensitiveMap;->put(Ljava/lang/String;LServices/INIitems;)LServices/INIitems;

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 117
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 120
    iget-object v1, p0, LServices/INIgroups;->GroupName:Ljava/lang/String;

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 123
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LServices/INIgroups;->GroupName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 124
    iget-object v1, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    invoke-virtual {v1}, LServices/INIgroups$ItemInsensitiveMap;->keySet()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 127
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 130
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 132
    iget-object v2, p0, LServices/INIgroups;->mItems:LServices/INIgroups$ItemInsensitiveMap;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, LServices/INIgroups$ItemInsensitiveMap;->get(Ljava/lang/String;)LServices/INIitems;

    move-result-object v2

    .line 133
    invoke-virtual {v2}, LServices/INIitems;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "\r\n"

    .line 134
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 141
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
