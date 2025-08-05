.class public LExtensions/CRunkcini;
.super LExtensions/CRunExtension;
.source "CRunkcini.java"


# instance fields
.field INI:LServices/CINI;

.field expRet:LExpressions/CValue;

.field filename:Ljava/lang/String;

.field flags:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, LExtensions/CRunkcini;->filename:Ljava/lang/String;

    const/4 v0, 0x0

    .line 34
    iput v0, p0, LExtensions/CRunkcini;->flags:I

    .line 45
    new-instance v1, LExpressions/CValue;

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(I)V

    iput-object v1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    return-void
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "act"
        }
    .end annotation

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 206
    :pswitch_0
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_0

    .line 207
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LServices/CINI;->deleteGroup(Ljava/lang/String;)V

    .line 208
    :cond_0
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto/16 :goto_0

    .line 199
    :pswitch_1
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_1

    .line 200
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v2, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, LServices/CINI;->deleteGroupItem(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    :cond_1
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto/16 :goto_0

    .line 192
    :pswitch_2
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_2

    .line 193
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LServices/CINI;->deleteItem(Ljava/lang/String;)V

    .line 194
    :cond_2
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto/16 :goto_0

    .line 183
    :pswitch_3
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_3

    .line 184
    iget-object v3, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v3, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    .line 185
    invoke-virtual {p2, v3, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    .line 186
    invoke-virtual {p2, v3, v0}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    .line 184
    invoke-virtual {p1, v2, v1, p2}, LServices/CINI;->setGroupItemString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    :cond_3
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto/16 :goto_0

    .line 176
    :pswitch_4
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_4

    .line 177
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v2, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, LServices/CINI;->setItemString(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    :cond_4
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto/16 :goto_0

    .line 167
    :pswitch_5
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_5

    .line 168
    iget-object v3, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v3, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    .line 169
    invoke-virtual {p2, v3, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    .line 170
    invoke-virtual {p2, v3, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    .line 168
    invoke-virtual {p1, v2, v1, p2}, LServices/CINI;->setGroupItemValue(Ljava/lang/String;Ljava/lang/String;I)V

    .line 171
    :cond_5
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto/16 :goto_0

    .line 160
    :pswitch_6
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_6

    .line 161
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v2, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, v0, p2}, LServices/CINI;->setItemValue(Ljava/lang/String;I)V

    .line 162
    :cond_6
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto/16 :goto_0

    .line 154
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_a

    .line 155
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LServices/CINI;->setCurrentFile(Ljava/lang/String;)V

    goto :goto_0

    .line 147
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_7

    .line 148
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LServices/CINI;->setString(Ljava/lang/String;)V

    .line 149
    :cond_7
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto :goto_0

    .line 140
    :pswitch_9
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_a

    .line 141
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamObject(LRunLoop/CRun;I)LObjects/CObject;

    move-result-object p2

    invoke-virtual {p1, p2}, LServices/CINI;->loadObjectPos(LObjects/CObject;)V

    goto :goto_0

    .line 133
    :pswitch_a
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_8

    .line 134
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamObject(LRunLoop/CRun;I)LObjects/CObject;

    move-result-object p2

    invoke-virtual {p1, p2}, LServices/CINI;->saveObjectPos(LObjects/CObject;)V

    .line 135
    :cond_8
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto :goto_0

    .line 126
    :pswitch_b
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_9

    .line 127
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, p2}, LServices/CINI;->setValue(I)V

    .line 128
    :cond_9
    iget-object p1, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p1, p0}, LRunLoop/CRun;->eoglList_addObject(LExtensions/CRunExtension;)V

    goto :goto_0

    .line 120
    :pswitch_c
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_a

    .line 121
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LServices/CINI;->setCurrentItem(Ljava/lang/String;)V

    goto :goto_0

    .line 114
    :pswitch_d
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_a

    .line 115
    iget-object v0, p0, LExtensions/CRunkcini;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LServices/CINI;->setCurrentGroup(Ljava/lang/String;)V

    :cond_a
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public continueRunObject()V
    .locals 4

    .line 88
    iget-object v0, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-nez v0, :cond_0

    .line 89
    new-instance v0, LServices/CINI;

    iget-object v1, p0, LExtensions/CRunkcini;->ho:LObjects/CExtension;

    iget-object v2, p0, LExtensions/CRunkcini;->filename:Ljava/lang/String;

    iget v3, p0, LExtensions/CRunkcini;->flags:I

    invoke-direct {v0, v1, v2, v3}, LServices/CINI;-><init>(LObjects/CExtension;Ljava/lang/String;I)V

    iput-object v0, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    :cond_0
    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    .line 51
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput p2, p0, LExtensions/CRunkcini;->flags:I

    .line 53
    invoke-virtual {p1}, LServices/CBinaryFile;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunkcini;->filename:Ljava/lang/String;

    .line 55
    new-instance p1, LServices/CINI;

    iget-object p2, p0, LExtensions/CRunkcini;->ho:LObjects/CExtension;

    iget-object p3, p0, LExtensions/CRunkcini;->filename:Ljava/lang/String;

    iget v0, p0, LExtensions/CRunkcini;->flags:I

    invoke-direct {p1, p2, p3, v0}, LServices/CINI;-><init>(LObjects/CExtension;Ljava/lang/String;I)V

    iput-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    const/4 p1, 0x0

    return p1
.end method

.method public destroyRunObject(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 69
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_0

    .line 71
    invoke-virtual {p1}, LServices/CINI;->close()V

    const/4 p1, 0x0

    .line 72
    iput-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    :cond_0
    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_a

    const/4 v1, 0x1

    const-string v2, ""

    if-eq p1, v1, :cond_8

    const/4 v1, 0x2

    if-eq p1, v1, :cond_6

    const/4 v1, 0x3

    if-eq p1, v1, :cond_4

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    .line 274
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    return-object p1

    .line 264
    :cond_0
    iget-object p1, p0, LExtensions/CRunkcini;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 265
    iget-object v0, p0, LExtensions/CRunkcini;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 267
    iget-object v1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 268
    iget-object v1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz v1, :cond_1

    .line 269
    iget-object v2, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {v1, p1, v0}, LServices/CINI;->getGroupItemString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 270
    :cond_1
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    return-object p1

    .line 255
    :cond_2
    iget-object p1, p0, LExtensions/CRunkcini;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 256
    iget-object v0, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {v0, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 257
    iget-object v0, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz v0, :cond_3

    .line 258
    iget-object v1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {v0, p1}, LServices/CINI;->getItemString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 259
    :cond_3
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    return-object p1

    .line 245
    :cond_4
    iget-object p1, p0, LExtensions/CRunkcini;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 246
    iget-object v1, p0, LExtensions/CRunkcini;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v1

    invoke-virtual {v1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v1

    .line 247
    iget-object v2, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {v2, v0}, LExpressions/CValue;->forceInt(I)V

    .line 248
    iget-object v0, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz v0, :cond_5

    .line 249
    iget-object v2, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {v0, p1, v1}, LServices/CINI;->getGroupItemValue(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, p1}, LExpressions/CValue;->forceInt(I)V

    .line 250
    :cond_5
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    return-object p1

    .line 237
    :cond_6
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 238
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_7

    .line 239
    iget-object v0, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunkcini;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v1

    invoke-virtual {v1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, LServices/CINI;->getItemValue(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 240
    :cond_7
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    return-object p1

    .line 229
    :cond_8
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 230
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_9

    .line 231
    iget-object v0, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {p1}, LServices/CINI;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 232
    :cond_9
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    return-object p1

    .line 220
    :cond_a
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 221
    iget-object p1, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz p1, :cond_b

    .line 222
    iget-object v0, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    invoke-virtual {p1}, LServices/CINI;->getValue()I

    move-result p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 223
    :cond_b
    iget-object p1, p0, LExtensions/CRunkcini;->expRet:LExpressions/CValue;

    return-object p1
.end method

.method public handleRunObject()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public isFileInternal(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fileName"
        }
    .end annotation

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, LExtensions/CRunkcini;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getControlsContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 40
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 41
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    return p1
.end method

.method public onDestroy()V
    .locals 1

    .line 101
    iget-object v0, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 103
    iput-object v0, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    :cond_0
    return-void
.end method

.method public onEndOfGameLoop()V
    .locals 1

    .line 94
    iget-object v0, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {v0}, LServices/CINI;->update()V

    :cond_0
    return-void
.end method

.method public pauseRunObject()V
    .locals 1

    .line 79
    iget-object v0, p0, LExtensions/CRunkcini;->INI:LServices/CINI;

    if-eqz v0, :cond_0

    .line 81
    invoke-virtual {v0}, LServices/CINI;->update()V

    :cond_0
    return-void
.end method
