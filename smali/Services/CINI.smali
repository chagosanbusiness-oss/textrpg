.class public LServices/CINI;
.super Ljava/lang/Object;
.source "CINI.java"


# instance fields
.field currentGroup:Ljava/lang/String;

.field currentItem:Ljava/lang/String;

.field flags:I

.field ho:LObjects/CExtension;

.field inifile:LServices/INIFile;


# direct methods
.method public constructor <init>(LObjects/CExtension;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "ho",
            "filename",
            "flags"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    const/4 v0, 0x0

    .line 31
    iput v0, p0, LServices/CINI;->flags:I

    .line 35
    iput p3, p0, LServices/CINI;->flags:I

    .line 36
    iput-object p1, p0, LServices/CINI;->ho:LObjects/CExtension;

    const-string v0, "Group"

    .line 38
    iput-object v0, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    const-string v0, "Item"

    .line 39
    iput-object v0, p0, LServices/CINI;->currentItem:Ljava/lang/String;

    .line 41
    new-instance v0, LServices/INIFile;

    invoke-direct {v0, p1, p2, p3}, LServices/INIFile;-><init>(LObjects/CExtension;Ljava/lang/String;I)V

    iput-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 46
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 47
    invoke-virtual {v0}, LServices/INIFile;->saveFromPermision()Z

    .line 48
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    invoke-virtual {v0}, LServices/INIFile;->clear()V

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    :cond_0
    return-void
.end method

.method public deleteGroup(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "group"
        }
    .end annotation

    .line 163
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 164
    invoke-virtual {v0, p1}, LServices/INIFile;->removeGroup(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public deleteGroupItem(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "group",
            "item"
        }
    .end annotation

    .line 156
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 157
    invoke-virtual {v0, p1, p2}, LServices/INIFile;->removeItem(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public deleteItem(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    .line 149
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 150
    iget-object v1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, LServices/INIFile;->removeItem(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public getGroupItemString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "group",
            "item"
        }
    .end annotation

    .line 206
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-nez v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 208
    :cond_0
    invoke-virtual {v0, p1, p2}, LServices/INIFile;->getStringItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getGroupItemValue(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "group",
            "item"
        }
    .end annotation

    .line 192
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 194
    :cond_0
    invoke-virtual {v0, p1, p2}, LServices/INIFile;->getIntegerItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getItemString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    .line 199
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-nez v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 201
    :cond_0
    iget-object v1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, LServices/INIFile;->getStringItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getItemValue(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    .line 184
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 186
    :cond_0
    iget-object v1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, LServices/INIFile;->getIntegerItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getString()Ljava/lang/String;
    .locals 3

    .line 177
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 179
    :cond_0
    iget-object v1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    iget-object v2, p0, LServices/CINI;->currentItem:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, LServices/INIFile;->getStringItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValue()I
    .locals 3

    .line 170
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 172
    :cond_0
    iget-object v1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    iget-object v2, p0, LServices/CINI;->currentItem:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, LServices/INIFile;->getIntegerItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public loadObjectPos(LObjects/CObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "object"
        }
    .end annotation

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pos."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-object v1, v1, LRunLoop/CObjInfo;->oilName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 96
    iget-object v1, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v1, :cond_0

    .line 97
    iget-object v2, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, LServices/INIFile;->getStringItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 99
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const-string v1, "\\,"

    .line 102
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 104
    aget-object v1, v0, v1

    invoke-static {v1}, LServices/CServices;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p1, LObjects/CObject;->hoX:I

    const/4 v1, 0x1

    .line 105
    aget-object v0, v0, v1

    invoke-static {v0}, LServices/CServices;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p1, LObjects/CObject;->hoY:I

    .line 107
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 108
    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, p1, LObjects/CRCom;->rcCheckCollides:Z

    return-void
.end method

.method public saveObjectPos(LObjects/CObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "object"
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pos."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-object v1, v1, LRunLoop/CObjInfo;->oilName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p1, LObjects/CObject;->hoX:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, LObjects/CObject;->hoY:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 86
    iget-object v1, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v1, :cond_0

    .line 87
    iget-object v2, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    invoke-virtual {v1, v2, v0, p1}, LServices/INIFile;->setStringItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setCurrentFile(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "filename"
        }
    .end annotation

    .line 70
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {v0, p1}, LServices/INIFile;->setFileName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setCurrentGroup(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "group"
        }
    .end annotation

    .line 60
    iput-object p1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    return-void
.end method

.method public setCurrentItem(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    .line 65
    iput-object p1, p0, LServices/CINI;->currentItem:Ljava/lang/String;

    return-void
.end method

.method public setGroupItemString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "group",
            "item",
            "s"
        }
    .end annotation

    .line 142
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {v0, p1, p2, p3}, LServices/INIFile;->setStringItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setGroupItemValue(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "group",
            "item",
            "value"
        }
    .end annotation

    .line 128
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 129
    invoke-virtual {v0, p1, p2, p3}, LServices/INIFile;->setIntegerItem(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public setItemString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "item",
            "s"
        }
    .end annotation

    .line 135
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 136
    iget-object v1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, LServices/INIFile;->setStringItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setItemValue(Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "item",
            "value"
        }
    .end annotation

    .line 121
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 122
    iget-object v1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, LServices/INIFile;->setIntegerItem(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 113
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 114
    iget-object v1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    iget-object v2, p0, LServices/CINI;->currentItem:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, LServices/INIFile;->setStringItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setValue(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 76
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 77
    iget-object v1, p0, LServices/CINI;->currentGroup:Ljava/lang/String;

    iget-object v2, p0, LServices/CINI;->currentItem:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, LServices/INIFile;->setIntegerItem(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public update()V
    .locals 1

    .line 54
    iget-object v0, p0, LServices/CINI;->inifile:LServices/INIFile;

    if-eqz v0, :cond_0

    .line 55
    invoke-virtual {v0}, LServices/INIFile;->saveFromPermision()Z

    :cond_0
    return-void
.end method
