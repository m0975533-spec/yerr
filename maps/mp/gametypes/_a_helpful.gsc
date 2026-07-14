//Helpful copy and paste templates for .gsc modding on IW4x

//Loop
FunctionName()
{
	self endon ("EndName");
	self iprintLn ("^3 Press [{+actionslot 1}] to ");
	
	for(;;) //Loop
	{
	self notifyOnPlayerCommand("uniqueFunctionName", "+actionslot 1");
	self waittill ("uniqueFunctionName");
	if(self.CurrentMenu == "Closed")
	{

	}
	}
	wait .1;
}

//Sub Menu
	self.BackMenu["Name Menu"] = "Previous Menu";
	self AddOption("Name Menu", 0, " [{+actionslot 1}]", ::);
	self AddOption("Name Menu", 1, " [{+actionslot 2}]", ::);
	self AddOption("Name Menu", 2, " [{+actionslot 3}]", ::);
	self AddOption("Name Menu", 3, " [{+actionslot 4}]", ::);
	self AddOption("Name Menu", 4, "", ::);

	self.BackMenu["Name Menu"] = "Previous Menu";
	self AddOption("Name Menu", 0, "", ::);
	self AddOption("Name Menu", 1, "", ::);
	self AddOption("Name Menu", 2, "", ::);
	self AddOption("Name Menu", 3, "", ::);
	self AddOption("Name Menu", 4, "", ::);

//Toggler
ToggleName()
{
	if(!self.ToggleName)
	{
		self.ToggleName = true;
		self thread Function();
		self iPrintln("Function: ^3On");
	}
	else
	{
		self.ToggleName = false;
		self notify("");
		self iPrintln("Function: ^3Off");
	}
}