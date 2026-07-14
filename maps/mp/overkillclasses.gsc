OverkillClasses2() //these are your new classes
{
self.readclasses = true; 
/*READ READ READ
Scroll to the bottom for an index weapon list
Place the 'code name' of the weapon you want into the quote marks under primary, secondary, and/or special grenades (for 3 guns)
Use Bling in the create a class menu to set attachments easier
Save the file, then start a game and go to account menu -> Overkill Classes, wait like 3 seconds before leaving the game
If you still have trouble, DM @skskskfoxis on Twitter with questions.
Set self.readclasses at the top of the page to true!!!*/

//////////dont touch this one///////////
if (self.readclasses == true)
{
	self setPlayerData("customClasses",0,"name","^1<3 " + self.name + " 1");
	self setPlayerData("customClasses",1,"name","^2<3 " + self.name + " 2");
	self setPlayerData("customClasses",2,"name","^3<3 " + self.name + " 3");
	self setPlayerData("customClasses",3,"name","^4<3 " + self.name + " 4");
	self setPlayerData("customClasses",4,"name","^5<3 " + self.name + " 5");
	self setPlayerData("customClasses",5,"name","^6<3 " + self.name + " 6");
	self setPlayerData("customClasses",6,"name","^7<3 " + self.name + " 7");
	self setPlayerData("customClasses",7,"name","^8<3 " + self.name + " 8");
	self setPlayerData("customClasses",8,"name","^9<3 " + self.name + " 9");
	self setPlayerData("customClasses",9,"name","^1<3 " + self.name + " 10");
	//PRIMARY WEAPONS                                               Put ''code name'' here in the quotes 
	self setPlayerData( "customClasses", 0, "weaponSetups",  0, "weapon", "cheytac" );
	self setPlayerData( "customClasses", 1, "weaponSetups",  0, "weapon", "" );
	self setPlayerData( "customClasses", 2, "weaponSetups",  0, "weapon", "" );
	self setPlayerData( "customClasses", 3, "weaponSetups",  0, "weapon", "" );
	self setPlayerData( "customClasses", 4, "weaponSetups",  0, "weapon", "" );
	self setPlayerData( "customClasses", 5, "weaponSetups",  0, "weapon", "" );
	self setPlayerData( "customClasses", 6, "weaponSetups",  0, "weapon", "" );
	self setPlayerData( "customClasses", 7, "weaponSetups",  0, "weapon", "" );
	self setPlayerData( "customClasses", 8, "weaponSetups",  0, "weapon", "" );
	self setPlayerData( "customClasses", 9, "weaponSetups",  0, "weapon", "" );
	//SECONDARY WEAPONS                                             Put ''code name'' here in the quotes 
	self setPlayerData( "customClasses", 0, "weaponSetups", 1, "weapon", "" );
	self setPlayerData( "customClasses", 1, "weaponSetups", 1, "weapon", "" );
	self setPlayerData( "customClasses", 2, "weaponSetups", 1, "weapon", "" );
	self setPlayerData( "customClasses", 3, "weaponSetups", 1, "weapon", "" );
	self setPlayerData( "customClasses", 4, "weaponSetups", 1, "weapon", "" );
	self setPlayerData( "customClasses", 5, "weaponSetups", 1, "weapon", "" );
	self setPlayerData( "customClasses", 6, "weaponSetups", 1, "weapon", "" );
	self setPlayerData( "customClasses", 7, "weaponSetups", 1, "weapon", "" );
	self setPlayerData( "customClasses", 8, "weaponSetups", 1, "weapon", "" );
	self setPlayerData( "customClasses", 9, "weaponSetups", 1, "weapon", "" );
	//attachment for first weapon
	self setPlayerData( "customClasses", 0, "weaponSetups", 0, "attachment", 0, "" );
	self setPlayerData( "customClasses", 1, "weaponSetups", 0, "attachment", 0, "" );
	self setPlayerData( "customClasses", 2, "weaponSetups", 0, "attachment", 0, "" );
	self setPlayerData( "customClasses", 3, "weaponSetups", 0, "attachment", 0, "" );
	self setPlayerData( "customClasses", 4, "weaponSetups", 0, "attachment", 0, "" );
	self setPlayerData( "customClasses", 5, "weaponSetups", 0, "attachment", 0, "" );
	self setPlayerData( "customClasses", 6, "weaponSetups", 0, "attachment", 0, "" );
	self setPlayerData( "customClasses", 7, "weaponSetups", 0, "attachment", 0, "" );
	self setPlayerData( "customClasses", 8, "weaponSetups", 0, "attachment", 0, "" );
	self setPlayerData( "customClasses", 9, "weaponSetups", 0, "attachment", 0, "" );
	//attachment for 2nd weapon
	self setPlayerData( "customClasses", 0, "weaponSetups", 1, "attachment", 0, "" );
	self setPlayerData( "customClasses", 1, "weaponSetups", 1, "attachment", 0, "" );
	self setPlayerData( "customClasses", 2, "weaponSetups", 1, "attachment", 0, "" );
	self setPlayerData( "customClasses", 3, "weaponSetups", 1, "attachment", 0, "" );
	self setPlayerData( "customClasses", 4, "weaponSetups", 1, "attachment", 0, "" );
	self setPlayerData( "customClasses", 5, "weaponSetups", 1, "attachment", 0, "" );
	self setPlayerData( "customClasses", 6, "weaponSetups", 1, "attachment", 0, "" );
	self setPlayerData( "customClasses", 7, "weaponSetups", 1, "attachment", 0, "" );	
	self setPlayerData( "customClasses", 8, "weaponSetups", 1, "attachment", 0, "" );
	self setPlayerData( "customClasses", 9, "weaponSetups", 1, "attachment", 0, "" );
	//special grenades  (YOU CAN PUT A GUN HERE FOR 3 GUNS, MAINLY FOR ALT SWAPS)(Replace concussion_grenade with any gun)
	self setPlayerData( "customClasses", 0, "specialGrenade", "concussion_grenade" );
	self setPlayerData( "customClasses", 1, "specialGrenade", "concussion_grenade" );
	self setPlayerData( "customClasses", 2, "specialGrenade", "concussion_grenade" );
	self setPlayerData( "customClasses", 3, "specialGrenade", "concussion_grenade" );
	self setPlayerData( "customClasses", 4, "specialGrenade", "concussion_grenade" );
	self setPlayerData( "customClasses", 5, "specialGrenade", "concussion_grenade" );
	self setPlayerData( "customClasses", 6, "specialGrenade", "concussion_grenade" );
	self setPlayerData( "customClasses", 7, "specialGrenade", "concussion_grenade" );
	self setPlayerData( "customClasses", 8, "specialGrenade", "concussion_grenade" );
	self setPlayerData( "customClasses", 9, "specialGrenade", "concussion_grenade" );
}
else if (self.readclasses == false)
{
wait 1;
self iprintlnbold ("You have not read overkillclasses");
wait 2.5;
self iprintlnbold ("Open the Serpentine mod folder");
wait 2.5;
self iprintlnbold ("then open the folder called OPEN THIS FOLDER");
wait 2.5;
self iprintlnbold ("Right Click -> Edit in a text editor and read the instructions at the top");
}
}

//	code name || in-game name
//	Assault Rifles
//  m4		      M4A1
//  famas 	      FAMAS
//  scar		  Scar-H
//  tavor         Tar-21
//  fal   	      FAL
//  m16		      M16
//  masada 	      ACR
//  fn2000        F2000
//  ak47          AK-47

//    Sub Machine Guns
//	mp5k		  mp5k
//	ump45		  UMP45
//	kriss         Vector
//	p90		      P90
//	uzi 		  Mini-Uzi

//    Light Machine Guns
//  sa80	      L86 LSW  
//  rpd           RPD
//  mg4		      MG4
//  aug           AUG
//  m240          M240

//    Sniper Rifles
//  cheytac      Intervention
//  barrett      Barrett
//  wa2000	     WA2000
//  m21  		 M21 EBR

//    Riot Shield
//  riotshield   Riot Shield

//    Machine Pistols
//  pp2000	     PP2000
//  glock   	 G18
//  beretta393   Raffica
//  tmp          TMP

//	  Shotguns
//  spas12	     Spas-12
//  aa12	     AA-12
//  striker      Striker
//  ranger	     Ranger
//  m1014		 M1014
//  model1887	 Model 1887

//	  Handguns
//  usp 		 USP .45
//  coltanaconda .44 Magnum
//  beretta      M9
//  deserteagle  Desert Eagle

//	  Launchers
//	at4  		 AT4-HS
//	m79	         Thumper x 2
//	stinger      Stinger
//	javelin      Javelin
//	rpg          RPG-7 x 2

//	  One Man Army
//	onemanarmy   One Man Army




