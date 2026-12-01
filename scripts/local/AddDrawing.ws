@wrapMethod(CR4InventoryMenu) function OnConfigUI() {
    var retVal: bool;

    retVal = wrappedMethod();

    if (FactsQuerySum("MDMod_GaveDrawing") > 0) {
        thePlayer.inv.AddAnItem('mq1058_drawing');
        FactsAdd("MDMod_GaveDrawing", 1);
    }
    
    return retVal;
}   