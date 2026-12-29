.class public final Lcom/connector/firewall/ui/CompactHeader;
.super Ljava/lang/Object;

.method public static style(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextStyle;
    .registers 4
    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;
    const/4 v1, 0x0
    invoke-virtual {v0, p0, v1}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;
    move-result-object v0
    if-eqz p1, :title
    const/4 v1, 0x1
    if-eq p1, v1, :small
    invoke-virtual {v0}, Landroidx/compose/material3/Typography;->getBodyLarge()Landroidx/compose/ui/text/TextStyle;
    move-result-object v0
    return-object v0
    :title
    invoke-virtual {v0}, Landroidx/compose/material3/Typography;->getTitleLarge()Landroidx/compose/ui/text/TextStyle;
    move-result-object v0
    return-object v0
    :small
    invoke-virtual {v0}, Landroidx/compose/material3/Typography;->getLabelSmall()Landroidx/compose/ui/text/TextStyle;
    move-result-object v0
    return-object v0
.end method

.method public static text(Ljava/lang/String;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;)V
    .registers 28
    move-object/from16 v0, p0
    const/4 v1, 0x0
    const-wide/16 v2, 0x0
    const-wide/16 v4, 0x0
    const/4 v6, 0x0
    const/4 v7, 0x0
    const/4 v8, 0x0
    const-wide/16 v9, 0x0
    const/4 v11, 0x0
    const/4 v12, 0x0
    const-wide/16 v13, 0x0
    const/4 v15, 0x0
    const/16 v16, 0x0
    const/16 v17, 0x0
    const/16 v18, 0x0
    const/16 v19, 0x0
    move-object/from16 v20, p1
    move-object/from16 v21, p2
    const/16 v22, 0x0
    const/16 v23, 0x0
    const v24, 0xfffe
    invoke-static/range {v0 .. v24}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V
    return-void
.end method

.method public static dropdown(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;)V
    .registers 24
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    new-instance v13, Lcom/connector/firewall/ui/CompactMenuItems;
    invoke-direct {v13, v0, v1, v2, v3}, Lcom/connector/firewall/ui/CompactMenuItems;-><init>(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    move-object v0, v1
    new-instance v1, Lcom/connector/firewall/ui/CompactMenuClick;
    const/4 v2, 0x0
    const/4 v3, 0x0
    invoke-direct {v1, v0, v2, v3}, Lcom/connector/firewall/ui/CompactMenuClick;-><init>(Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Z)V
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    const/4 v2, 0x0
    const-wide/16 v3, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0
    const/4 v7, 0x0
    const-wide/16 v8, 0x0
    const/4 v10, 0x0
    const/4 v11, 0x0
    const/4 v12, 0x0
    move-object/from16 v14, p4
    const/16 v15, 0x0
    const/16 v16, 0x0
    const/16 v17, 0x7fc
    invoke-static/range {v0 .. v17}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenu-IlH_yew(ZLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;JLandroidx/compose/foundation/ScrollState;Landroidx/compose/ui/window/PopupProperties;Landroidx/compose/ui/graphics/Shape;JFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V
    return-void
.end method

.method public static title(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/Composer;)V
    .registers 10
    const/4 v0, 0x0
    const/4 v1, 0x0
    sget-object v2, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;
    invoke-virtual {v2}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;
    move-result-object v2
    new-instance v3, Lcom/connector/firewall/ui/CompactTitleRow;
    invoke-direct {v3, p0}, Lcom/connector/firewall/ui/CompactTitleRow;-><init>(Lcom/connector/firewall/ui/FirewallUiState;)V
    move-object v4, p1
    const/4 v5, 0x0
    const/4 v6, 0x3
    invoke-static/range {v0 .. v6}, Landroidx/compose/foundation/layout/RowKt;->Row(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V
    return-void
.end method

.method public static network(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/Composer;)V
    .registers 8
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Rete attuale: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Lcom/connector/firewall/ui/FirewallUiState;->getCurrentNetwork()Lcom/connector/firewall/model/NetworkType;
    move-result-object v1
    invoke-virtual {v1}, Lcom/connector/firewall/model/NetworkType;->labelIt()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, " · Wi-Fi: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Lcom/connector/firewall/ui/FirewallUiState;->getWifiBlockedCount()I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, " bloccate · Dati: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Lcom/connector/firewall/ui/FirewallUiState;->getMobileBlockedCount()I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, " bloccate"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x1
    invoke-static {p1, v1}, Lcom/connector/firewall/ui/CompactHeader;->style(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextStyle;
    move-result-object v1
    invoke-static {v0, v1, p1}, Lcom/connector/firewall/ui/CompactHeader;->text(Ljava/lang/String;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;)V
    return-void
.end method

.method public static menu(Lcom/connector/firewall/ui/FirewallUiState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;)V
    .registers 12
    const v0, 0x412da71
    invoke-interface {p3, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;
    move-result-object v0
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;
    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;
    move-result-object v1
    if-ne v0, v1, :remembered
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    const/4 v1, 0x0
    const/4 v2, 0x2
    const/4 v3, 0x0
    invoke-static {v0, v1, v2, v3}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;
    move-result-object v0
    invoke-interface {p3, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V
    :remembered
    check-cast v0, Landroidx/compose/runtime/MutableState;
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    new-instance v3, Lcom/connector/firewall/ui/CompactMenuBox;
    invoke-direct {v3, p0, v0, p1, p2}, Lcom/connector/firewall/ui/CompactMenuBox;-><init>(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    const/4 v0, 0x0
    const/4 v1, 0x0
    const/4 v2, 0x0
    move-object v4, p3
    const/4 v5, 0x0
    const/4 v6, 0x7
    invoke-static/range {v0 .. v6}, Landroidx/compose/foundation/layout/BoxKt;->Box(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/Alignment;ZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V
    return-void
.end method

.method public static item(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;)V
    .registers 16
    new-instance v0, Lcom/connector/firewall/ui/CompactMenuLabel;
    invoke-direct {v0, p0}, Lcom/connector/firewall/ui/CompactMenuLabel;-><init>(Ljava/lang/String;)V
    move-object v1, p1
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x0
    const/4 v5, 0x1
    const/4 v6, 0x0
    const/4 v7, 0x0
    const/4 v8, 0x0
    move-object v9, p2
    const/4 v10, 0x0
    const/16 v11, 0x1dc
    invoke-static/range {v0 .. v11}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenuItem(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/MenuItemColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V
    return-void
.end method
