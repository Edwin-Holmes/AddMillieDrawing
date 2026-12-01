@addMethod(W3PlayerWitcher) timer function AddDrawing(td: float, id: int) {
    thePlayer.inv.AddAnItem('mq1058_drawing');
    FactsAdd("MDMod_GaveDrawing", 1);
    RemoveTimer('AddDrawing');
}


@wrapMethod(W3PlayerWitcher) function OnSpawned(spawnData : SEntitySpawnData) {
	var retVal: bool;

	retVal = wrappedMethod(spawnData);
	
    if (FactsQuerySum("MDMod_GaveDrawing") <= 0) {      
		AddTimer('AddDrawing', 0.1f);
	}

	return retVal;
}