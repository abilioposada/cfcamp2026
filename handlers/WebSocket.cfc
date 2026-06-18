component extends="modules.socketbox.models.WebSocketCore"
{
	function onConnect( required channel )
	{
		sendMessage( application.count ?: 0, channel );
	}
	
	function onMessage( required message, required channel )
	{
		application.count = application.count ?: 0;

		if ( arguments.message == "click" )
		{
			application.count++;
			broadcastMessage( application.count );
		}
	}
}
