#include maps\mp\gametypes\_hud_util;
#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\gametypes\foxisbinds;
#include maps\mp\gametypes\foxissecrets;
#include maps\mp\gametypes\elevatorbinds;
#include maps\mp\gametypes\shaxswapsbyfoxis;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//																																		//
//					///////////////			\\\\\\\\\\\\\		\\\\\        /////	  |||||||		///////////////						//
//					\\\\\\\\\\\\\\\      //////////////////		 \\\\\	    /////	  |||||||       \\\\\\\\\\\\\\\                     //
//					/////				 \\\\		   \\\\		  \\\\\    /////      |||||||       //////                              //
//					\\\\\\\\\\\\\\\		 ////		   ////		   \\\\\  /////       |||||||       \\\\\\                              //
//					///////////////      \\\\		   \\\\			\\\\\/////        |||||||       ///////////////                     //
//					\\\\\				 ////		   ////          \\\\\\\/         |||||||       \\\\\\\\\\\\\\\                     //
//					/////                \\\\		   \\\\          ///\\\\\         |||||||                //////                     //
//					\\\\\                ////		   ////         /////\\\\\        |||||||                \\\\\\                     //
//					/////				 \\\\\\\\\\\\\\\\\\        /////  \\\\\       |||||||       ///////////////                     //
//					\\\\\				    /////////////         /////    \\\\\      |||||||       \\\\\\\\\\\\\\\                     //
// 																																		//
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

BuildMenus() //All unused functions at the BOTTOM of this file
{
//////////////////////////MAIN MENU/////////////////////////////////////////////////////////////

	self AddOption("Main Menu", 0, "Quick Menu", ::NewMenu, "Quick Menu");
	self AddOption("Main Menu", 1, "Binds & Extras Menu", ::NewMenu, "Binds & Extras Menu");
	self AddOption("Main Menu", 2, "Host Menu", ::NewMenu, "Host Menu");
	self AddOption("Main Menu", 3, "Weapon Menu", ::NewMenu, "Weapons Menu");
	self AddOption("Main Menu", 4, "Killstreak Menu", ::NewMenu, "Killstreak Menu");
	self AddOption("Main Menu", 5, "Controls Menu", ::NewMenu, "Controls Menu");
	self AddOption("Main Menu", 6, "CFG Commands Menu", ::NewMenu, "CFG Commands Menu");
	self AddOption("Main Menu", 7, "Account Menu", ::NewMenu, "Account Menu");
	self AddOption("Main Menu", 8, "Players Menu", ::NewMenu, "Players Menu");

	self.BackMenu["Radius Damage Menu"] = "Binds & Extras Menu 2";
	self AddOption("Radius Damage Menu", 0, "Mark Spot", ::radiusDamageFox);
	self AddOption("Radius Damage Menu", 1, "Radius Damage [{+actionslot 1}]", ::radiusDamageBind1);
	self AddOption("Radius Damage Menu", 2, "Radius Damage [{+actionslot 2}]", ::radiusDamageBind2);
	self AddOption("Radius Damage Menu", 3, "Radius Damage [{+actionslot 3}]", ::radiusDamageBind3);
	self AddOption("Radius Damage Menu", 4, "Radius Damage [{+actionslot 4}]", ::radiusDamageBind4);

	self.BackMenu["Delayed EB Menu"] = "Binds & Extras Menu 2";
	self AddOption("Delayed EB Menu", 0, "0", ::delayedEB1);
	self AddOption("Delayed EB Menu", 1, ".3", ::delayedEB2);
	self AddOption("Delayed EB Menu", 2, ".5", ::delayedEB3);
	self AddOption("Delayed EB Menu", 3, ".7", ::delayedEB4);
	self AddOption("Delayed EB Menu", 4, ".9", ::delayedEB5);
	self AddOption("Delayed EB Menu", 5, "1.1", ::delayedEB6);
	self AddOption("Delayed EB Menu", 6, "1.3", ::delayedEB7);
	self AddOption("Delayed EB Menu", 7, "1.5", ::delayedEB8);
	self AddOption("Delayed EB Menu", 8, "1.7", ::delayedEB9);

	self.BackMenu["Quick Menu"] = "Main Menu";
	self AddOption("Quick Menu", 0, "Fast Mods", ::fastmods123);
    self AddOption("Quick Menu", 1, "Spawn Bot", ::doSpawnE);
    self AddOption("Quick Menu", 2, "Save Bot Location", ::koyBotSave);
    self AddOption("Quick Menu", 3, "Slow Motion (.5)", ::SlomoMod50);
	self AddOption("Quick Menu", 4, "Quick Load Bolt Coordinate", ::preferredcoordinates);
	self AddOption("Quick Menu", 5, "Bounce Creator", ::createBounce);
	self AddOption("Quick Menu", 6, "Killcam Only Softlands", ::KillcamOnlySoftland);
	self AddOption("Quick Menu", 7, "Carepackage On Crosshair", ::LaVaiCP);
    self AddOption("Quick Menu", 8, "Toggle EB Strength", ::EBChange);
	self AddOption("Quick Menu", 9, "Give 10 UAVS", ::FoxisCombo3); 
	self AddOption("Quick Menu", 10, "Hold Mantle", ::holdmantle);	
	self AddOption("Quick Menu", 11, "Big Scope", ::foxisBigScope);

	//self AddOption("Quick Menu", 12, "Save Current & Spawn Location", ::koySave);
	//self AddOption("Quick Menu", 13, "Load Saved Location", ::koyLoad);
	//self AddOption("Quick Menu", 14, "Fast Bounce", ::fastbounce);

	self.BackMenu["Binds & Extras Menu"] = "Main Menu";
	self AddOption("Binds & Extras Menu", 0, "Velocity Menu", ::NewMenu, "Velocity Menu");
	self AddOption("Binds & Extras Menu", 1, "Canswap Menu", ::NewMenu, "Canswap Bind Menu"); 
	self AddOption("Binds & Extras Menu", 2, "C-Spin Menu", ::NewMenu, "C-Spin Menu");
	self AddOption("Binds & Extras Menu", 3, "J-Spin Menu", ::NewMenu, "J-Spin Bind Menu");
	self AddOption("Binds & Extras Menu", 4, "Bot EMP Menu", ::NewMenu, "Bot EMP Bind Menu"); 
	self AddOption("Binds & Extras Menu", 5, "Bolt Movement Menu", ::NewMenu, "Bolt Movement Menu");
	self AddOption("Binds & Extras Menu", 6, "Nac Mod Menu", ::NewMenu, "Nac Mod Menu");
	self AddOption("Binds & Extras Menu", 7, "Elevator Menu", ::NewMenu, "Elevator Menu");
	self AddOption("Binds & Extras Menu", 8, "Repeater Menu", ::NewMenu, "Repeater Menu");
	self AddOption("Binds & Extras Menu", 9, "Shax Swap Menu", ::NewMenu, "Shax Swap Menu");
	self AddOption("Binds & Extras Menu", 10, "Smooth Animations Menu", ::NewMenu, "Smooth Animations Menu");
	self AddOption("Binds & Extras Menu", 11, "(3) Class Change Menu", ::NewMenu, "Class Bind Menu: 3 Classes");
	self AddOption("Binds & Extras Menu", 12, "Final Stand Menu", ::NewMenu, "Final Stand Bind Menu"); 
	self AddOption("Binds & Extras Menu", 13, "Third Person Menu", ::NewMenu, "Third Person Bind Menu");
	self AddOption("Binds & Extras Menu", 14, "Next Page", ::NewMenu, "Binds & Extras Menu 2");

	self.BackMenu["Binds & Extras Menu 2"] = "Binds & Extras Menu";
	self AddOption("Binds & Extras Menu 2", 0, "FPS Toggle Menu", ::NewMenu, "FPS Toggle Bind Menu");
	self AddOption("Binds & Extras Menu 2", 1, "Copycat Button Menu", ::NewMenu, "Copycat Bind Menu");
	self AddOption("Binds & Extras Menu 2", 2, "Insta Shoot Menu", ::NewMenu, "Insta Shoot Menu");
	self AddOption("Binds & Extras Menu 2", 3, "Radius Damage Menu", ::NewMenu, "Radius Damage Menu");
	self AddOption("Binds & Extras Menu 2", 4, "Delayed EB Menu", ::NewMenu, "Delayed EB Menu");
	self AddOption("Binds & Extras Menu 2", 5, "Instaswap Menu", ::NewMenu, "Instaswap Bind Menu");
	self AddOption("Binds & Extras Menu 2", 6, "(10) Class Change Menu", ::NewMenu, "Class Bind Menu: All Classes");
	self AddOption("Binds & Extras Menu 2", 7, "OMA Bars (Equipment)", ::omatoggle);
	self AddOption("Binds & Extras Menu 2", 8, "Mid Air G-Flip", ::midairgflip);
	self AddOption("Binds & Extras Menu 2", 9, "Drop Bomb", ::dropbomb);
	self AddOption("Binds & Extras Menu 2", 10, "Spec-Nade", ::specNading);
	self AddOption("Binds & Extras Menu 2", 11, "Auto Semtex Stick", ::semtexStick);

	//self AddOption("Binds & Extras Menu 2", 11, "Throwing Knife EB", ::throwingknifeEB);

	self.BackMenu["Host Menu"] = "Main Menu";
	self AddOption("Host Menu", 0, "Map Menu", ::NewMenu, "Map Menu");
	self AddOption("Host Menu", 1, "Lag Menu", ::NewMenu, "Lag Menu");
	self AddOption("Host Menu", 2, "Gravity Menu", ::NewMenu, "Gravity Menu");
	self AddOption("Host Menu", 3, "Dvars Menu", ::NewMenu, "Dvars Menu");
	self AddOption("Host Menu", 4, "Movement Speed Menu", ::NewMenu, "Movement Speed Menu");
	self AddOption("Host Menu", 5, "Position Menu", ::NewMenu, "Position Menu");
	self AddOption("Host Menu", 6, "Round-End Menu", ::NewMenu, "Round-End Menu");
    self AddOption("Host Menu", 7, "Bot Menu", ::NewMenu, "Bot Menu");
	self AddOption("Host Menu", 8, "Points Menu", ::NewMenu, "Points Menu");
	self AddOption("Host Menu", 9, "Change Team", ::changesdside); 
	self AddOption("Host Menu", 10, "Fast Restart", ::neroRestart);
		
	self.BackMenu["Dvars Menu"] = "Host Menu";
	self AddOption("Dvars Menu", 0, "Prone Spins", ::pronespins);
	self AddOption("Dvars Menu", 1, "Ladder Spins", ::ladderspins);
	self AddOption("Dvars Menu", 2, "Ladder Bounces", ::supaladda);
	self AddOption("Dvars Menu", 3, "Pickup Radius", ::pickupradius);
	self AddOption("Dvars Menu", 4, "Jump Fatigue", ::jumpfatigue);
	self AddOption("Dvars Menu", 5, "No Jumper", ::nojumper);
	self AddOption("Dvars Menu", 6, "Third Person", ::thirdFoxis);
	self AddOption("Dvars Menu", 7, "Super Backspeed", ::backspeed);
	self AddOption("Dvars Menu", 8, "Super Speed", ::supaspeed);
	self AddOption("Dvars Menu", 9, "Super Jump", ::supajump);

	self.BackMenu["Account Menu"] = "Main Menu";
	self AddOption("Account Menu", 0, "Themes Menu", ::NewMenu, "Themes Menu");
	self AddOption("Account Menu", 1, "Level 70", ::koyLvl70);
	self AddOption("Account Menu", 2, "Prestige Cycler", ::koyprespicker);
	self AddOption("Account Menu", 3, "Toggle Iw4x Intro", ::Toggleiw4xintro);
	self AddOption("Account Menu", 4, "Use Hold Time Menu", ::NewMenu, "Use Hold Time Menu");
	self AddOption("Account Menu", 5, "Toggle Chat", ::togglechat);
	self AddOption("Account Menu", 6, "Vertical Save and Load", ::togglevertical);
	self AddOption("Account Menu", 7, "Soft Land Killcam Toggle", ::softkillcamtoggler);
	self AddOption("Account Menu", 8, "Skip 15 Seconds", ::skip15toggle);
	self AddOption("Account Menu", 9, "Default EB Menu", ::NewMenu, "Default EB Menu");
	self AddOption("Account Menu", 10, "Private Match", ::privatetoggle);

	self.BackMenu["Velocity Menu"] = "Binds & Extras Menu";
	self AddOption("Velocity Menu", 0, "Velocity Bind Menu", ::NewMenu, "Velocity Bind Menu");
	self AddOption("Velocity Menu", 1, "Preset Velocities Menu", ::NewMenu, "Preset Velocities Menu");
	self AddOption("Velocity Menu", 2, "Velocity Editor", ::NewMenu, "Velocity Editor");
	self AddOption("Velocity Menu", 3, "Play Velocity", ::playFoxisVelocity);
	self AddOption("Velocity Menu", 4, "Interval Tracker", ::constantTracker);
	self AddOption("Velocity Menu", 5, "Track Velocity", ::setsomeVelo);
	self AddOption("Velocity Menu", 6, "Save To Point", ::NewMenu, "Save To Point");

	self.BackMenu["Save To Point"] = "Velocity Menu";
	self AddOption("Save To Point", 0, "Point 1", ::NewMenu, "Point 1");
	self AddOption("Save To Point", 1, "Point 2", ::NewMenu, "Point 2");
	self AddOption("Save To Point", 2, "Point 3", ::NewMenu, "Point 3");
	self AddOption("Save To Point", 3, "Point 4", ::NewMenu, "Point 4");
	self AddOption("Save To Point", 4, "Point 5", ::NewMenu, "Point 5");
	self AddOption("Save To Point", 5, "Reset Point", ::resetVeloPoint);
	self AddOption("Save To Point", 6, "Print Points", ::printVeloPoints);

	self.BackMenu["Point 1"] = "Velocity Menu";
	self AddOption("Point 1", 0, "Stand", ::velopoint1);
	self AddOption("Point 1", 1, "Crouch", ::velopoint1crouch);
	
	self.BackMenu["Point 2"] = "Velocity Menu";
	self AddOption("Point 2", 0, "Stand", ::velopoint2);
	self AddOption("Point 2", 1, "Crouch", ::velopoint2crouch);

	self.BackMenu["Point 3"] = "Velocity Menu";
	self AddOption("Point 3", 0, "Stand", ::velopoint3);
	self AddOption("Point 3", 1, "Crouch", ::velopoint3crouch);

	self.BackMenu["Point 4"] = "Velocity Menu";
	self AddOption("Point 4", 0, "Stand", ::velopoint4);
	self AddOption("Point 4", 1, "Crouch", ::velopoint4crouch);

	self.BackMenu["Point 5"] = "Velocity Menu";
	self AddOption("Point 5", 0, "Stand", ::velopoint5);
	self AddOption("Point 5", 1, "Crouch", ::velopoint5crouch);



	self.BackMenu["Velocity Editor"] = "Velocity Menu";
	self AddOption("Velocity Editor", 0, "Edit North ( + )", ::NewMenu, "Edit North ( + )");
	self AddOption("Velocity Editor", 1, "Edit South ( - )", ::NewMenu, "Edit South ( - )");
	self AddOption("Velocity Editor", 2, "Edit West ( + )", ::NewMenu, "Edit West ( + )");
	self AddOption("Velocity Editor", 3, "Edit East ( - )", ::NewMenu, "Edit East ( - )");
	self AddOption("Velocity Editor", 4, "Edit Up ( + )", ::NewMenu, "Edit Up ( + )");
	self AddOption("Velocity Editor", 5, "Edit Down ( - )", ::NewMenu, "Edit Down ( - )");
	self AddOption("Velocity Editor", 6, "Multiply/Divide Velocity", ::NewMenu, "Multiply/Divide Velocity");
	self AddOption("Velocity Editor", 7, "Reset Velocity", ::ResetVELOAxis);

	self.BackMenu["Preset Velocities Menu"] = "Velocity Menu";
	self AddOption("Preset Velocities Menu", 0, "Cardinal Directions", ::NewMenu, "Cardinal Directions Menu");
	self AddOption("Preset Velocities Menu", 1, "Window Menu", ::NewMenu, "Window Menu");
	self AddOption("Preset Velocities Menu", 2, "Ladder Menu", ::NewMenu, "Ladder Menu");
	self AddOption("Preset Velocities Menu", 3, "Turret Lunge Menu", ::NewMenu, "Turret Lunge Menu");

	self.BackMenu["Velocity Bind Menu"] = "Velocity Menu";
	self AddOption("Velocity Bind Menu", 0, "Velocity Bind [{+actionslot 1}]", ::velocitybind1);
	self AddOption("Velocity Bind Menu", 1, "Velocity Bind [{+actionslot 2}]", ::velocitybind2);
	self AddOption("Velocity Bind Menu", 2, "Velocity Bind [{+actionslot 3}]", ::velocitybind3);
	self AddOption("Velocity Bind Menu", 3, "Velocity Bind [{+actionslot 4}]", ::velocitybind4);

	self.BackMenu["Edit North ( + )"] = "Velocity Editor";
	self AddOption("Edit North ( + )", 0, "5", ::NorthEdit5);
	self AddOption("Edit North ( + )", 1, "10", ::NorthEdit10);
	self AddOption("Edit North ( + )", 2, "25", ::NorthEdit25);
	self AddOption("Edit North ( + )", 3, "50", ::NorthEdit50);
	self AddOption("Edit North ( + )", 4, "100", ::NorthEdit100);
	self AddOption("Edit North ( + )", 5, "500", ::NorthEdit500);
	self AddOption("Edit North ( + )", 6, "1000", ::NorthEdit1000);
	self AddOption("Edit North ( + )", 7, "Reset Axis", ::ResetNS);


	self.BackMenu["Edit South ( - )"] = "Velocity Editor";
	self AddOption("Edit South ( - )", 0, "5", ::SouthEdit5);
	self AddOption("Edit South ( - )", 1, "10", ::SouthEdit10);
	self AddOption("Edit South ( - )", 2, "25", ::SouthEdit25);
	self AddOption("Edit South ( - )", 3, "50", ::SouthEdit50);
	self AddOption("Edit South ( - )", 4, "100", ::SouthEdit100);
	self AddOption("Edit South ( - )", 5, "500", ::SouthEdit500);
	self AddOption("Edit South ( - )", 6, "1000", ::SouthEdit1000);
	self AddOption("Edit South ( + )", 7, "Reset Axis", ::ResetNS);

	self.BackMenu["Edit West ( + )"] = "Velocity Editor";
	self AddOption("Edit West ( + )", 0, "5", ::WestEdit5);
	self AddOption("Edit West ( + )", 1, "10", ::WestEdit10);
	self AddOption("Edit West ( + )", 2, "25", ::WestEdit25);
	self AddOption("Edit West ( + )", 3, "50", ::WestEdit50);
	self AddOption("Edit West ( + )", 4, "100", ::WestEdit100);
	self AddOption("Edit West ( + )", 5, "500", ::WestEdit500);
	self AddOption("Edit West ( + )", 6, "1000", ::WestEdit1000);
	self AddOption("Edit West ( + )", 7, "Reset Axis", ::ResetEW);

	self.BackMenu["Edit East ( - )"] = "Velocity Editor";
	self AddOption("Edit East ( - )", 0, "5", ::EastEdit5);
	self AddOption("Edit East ( - )", 1, "10", ::EastEdit10);
	self AddOption("Edit East ( - )", 2, "25", ::EastEdit25);
	self AddOption("Edit East ( - )", 3, "50", ::EastEdit50);
	self AddOption("Edit East ( - )", 4, "100", ::EastEdit100);
	self AddOption("Edit East ( - )", 5, "500", ::EastEdit500);
	self AddOption("Edit East ( - )", 6, "1000", ::EastEdit1000);
	self AddOption("Edit East ( + )", 7, "Reset Axis", ::ResetEW);

	self.BackMenu["Edit Up ( + )"] = "Velocity Editor";
	self AddOption("Edit Up ( + )", 0, "5", ::UpEdit5);
	self AddOption("Edit Up ( + )", 1, "10", ::UpEdit10);
	self AddOption("Edit Up ( + )", 2, "25", ::UpEdit25);
	self AddOption("Edit Up ( + )", 3, "50", ::UpEdit50);
	self AddOption("Edit Up ( + )", 4, "100", ::UpEdit100);
	self AddOption("Edit Up ( + )", 5, "500", ::UpEdit500);
	self AddOption("Edit Up ( + )", 6, "1000", ::UpEdit1000);
	self AddOption("Edit Up ( + )", 7, "Reset Axis", ::ResetUD);

	self.BackMenu["Edit Down ( - )"] = "Velocity Editor";
	self AddOption("Edit Down ( - )", 0, "5", ::DownEdit5);
	self AddOption("Edit Down ( - )", 1, "10", ::DownEdit10);
	self AddOption("Edit Down ( - )", 2, "25", ::DownEdit25);
	self AddOption("Edit Down ( - )", 3, "50", ::DownEdit50);
	self AddOption("Edit Down ( - )", 4, "100", ::DownEdit100);
	self AddOption("Edit Down ( - )", 5, "500", ::DownEdit500);
	self AddOption("Edit Down ( - )", 6, "1000", ::DownEdit1000);
	self AddOption("Edit Down ( + )", 7, "Reset Axis", ::ResetUD);

	self.BackMenu["Window Menu"] = "Preset Velocities Menu";
	self AddOption("Window Menu", 0, "North Window (High)", ::NorthWindow);
	self AddOption("Window Menu", 1, "South Window (High)", ::SouthWindow);
	self AddOption("Window Menu", 2, "East Window (High)", ::EastWindow);
	self AddOption("Window Menu", 3, "West Window (High)", ::WestWindow);
	self AddOption("Window Menu", 4, "North Window (Low)", ::lowNorthWindow);
	self AddOption("Window Menu", 5, "South Window (Low)", ::lowSouthWindow);
	self AddOption("Window Menu", 6, "East Window (Low)", ::lowEastWindow);
	self AddOption("Window Menu", 7, "West Window (Low)", ::lowWestWindow);
	self AddOption("Window Menu", 8, "North-East Window", ::newindow);
	self AddOption("Window Menu", 9, "South-East Window", ::sewindow);
	self AddOption("Window Menu", 10, "North-West Window", ::nwwindow);
	self AddOption("Window Menu", 11, "South-West Window", ::swwindow);
	self AddOption("Window Menu", 12, "Stop Window Velocity", ::stopwindowvelocity);

	self.BackMenu["Ladder Menu"] = "Preset Velocities Menu";
	self AddOption("Ladder Menu", 0, "North Ladder", ::northladder);
	self AddOption("Ladder Menu", 1, "South Ladder", ::southladder);
	self AddOption("Ladder Menu", 2, "East Ladder", ::eastladder);
	self AddOption("Ladder Menu", 3, "West Ladder", ::westladder);

	self.BackMenu["Cardinal Directions Menu"] = "Preset Velocities Menu";
	self AddOption("Cardinal Directions Menu", 0, "North", ::northmomentum);
	self AddOption("Cardinal Directions Menu", 1, "South", ::southmomentum);
	self AddOption("Cardinal Directions Menu", 2, "East", ::eastmomentum);
	self AddOption("Cardinal Directions Menu", 3, "West", ::westmomentum);
	self AddOption("Cardinal Directions Menu", 4, "North-East", ::northeastmomentum);
	self AddOption("Cardinal Directions Menu", 5, "South-East", ::southeastmomentum);
	self AddOption("Cardinal Directions Menu", 6, "North-West", ::northwestmomentum);
	self AddOption("Cardinal Directions Menu", 7, "South-West", ::southwestmomentum);

	self.BackMenu["Multiply/Divide Velocity"] = "Velocity Editor";
	self AddOption("Multiply/Divide Velocity", 0, "x 1.05", ::velospeed0);
	self AddOption("Multiply/Divide Velocity", 1, "x 1.10", ::velospeed1);
	self AddOption("Multiply/Divide Velocity", 2, "x 1.15", ::velospeed2);
	self AddOption("Multiply/Divide Velocity", 3, "x 1.20", ::velospeed3);
	self AddOption("Multiply/Divide Velocity", 4, "x 1.25", ::velospeed4);
	self AddOption("Multiply/Divide Velocity", 5, "x 1.30", ::velospeed5);
	self AddOption("Multiply/Divide Velocity", 6, "x 1.35", ::velospeed6);
	self AddOption("Multiply/Divide Velocity", 7, "x 1.40", ::velospeed7);
	self AddOption("Multiply/Divide Velocity", 8, "x 1.50", ::velospeed8);
	self AddOption("Multiply/Divide Velocity", 9, "x 2.00", ::velospeed9);
	self AddOption("Multiply/Divide Velocity", 11, "/ 1.05", ::velodivide0);
	self AddOption("Multiply/Divide Velocity", 12, "/ 1.10", ::velodivide1);
	self AddOption("Multiply/Divide Velocity", 13, "/ 1.15", ::velodivide2);
	self AddOption("Multiply/Divide Velocity", 14, "/ 1.20", ::velodivide3);
	self AddOption("Multiply/Divide Velocity", 15, "/ 1.25", ::velodivide4);
	self AddOption("Multiply/Divide Velocity", 16, "/ 1.30", ::velodivide5);
	self AddOption("Multiply/Divide Velocity", 17, "/ 1.35", ::velodivide6);

	self.BackMenu["Turret Lunge Menu"] = "Preset Velocities Menu";
	self AddOption("Turret Lunge Menu", 0, "Karachi", ::karachiTL);
	self AddOption("Turret Lunge Menu", 1, "Rundown", ::rundownTL);
	self AddOption("Turret Lunge Menu", 2, "Overgrown", ::overgrownTL);
	self AddOption("Turret Lunge Menu", 3, "Skidrow", ::skidrowTL);

	self.BackMenu["Shax Swap Menu"] = "Binds & Extras Menu";
	self AddOption("Shax Swap Menu", 0, "Shax Swap (Current) [{+actionslot 1}]", ::foxisholdshax1);
	self AddOption("Shax Swap Menu", 1, "Shax Swap (Current) [{+actionslot 2}]", ::foxisholdshax2);
	self AddOption("Shax Swap Menu", 2, "Shax Swap (Current) [{+actionslot 3}]", ::foxisholdshax3);
	self AddOption("Shax Swap Menu", 3, "Shax Swap (Current) [{+actionslot 4}]", ::foxisholdshax4);
	self AddOption("Shax Swap Menu", 4, "Shax Swap (Switch) [{+actionslot 1}]", ::foxisgscshax1);
	self AddOption("Shax Swap Menu", 5, "Shax Swap (Switch) [{+actionslot 2}]", ::foxisgscshax2);
	self AddOption("Shax Swap Menu", 6, "Shax Swap (Switch) [{+actionslot 3}]", ::foxisgscshax3);
	self AddOption("Shax Swap Menu", 7, "Shax Swap (Switch) [{+actionslot 4}]", ::foxisgscshax4);
	self AddOption("Shax Swap Menu", 8, "Disable Shax Swap", ::stopshax);

	self.BackMenu["Repeater Menu"] = "Binds & Extras Menu";
	self AddOption("Repeater Menu", 0, "Auto Frag Repeater", ::Autofragrepeater);
	self AddOption("Repeater Menu", 1, "Reload Repeater [{+actionslot 1}]", ::ReloadRepeater);
	self AddOption("Repeater Menu", 2, "Round-End Repeater", ::roundRepeater);
	self AddOption("Repeater Menu", 3, "Bomb Repeater [{+actionslot 1}]", ::bombRepeater);
	self AddOption("Repeater Menu", 4, "Suit Repeater [{+actionslot 1}]", ::foxisrepeater1);
	self AddOption("Repeater Menu", 5, "Disable Suit Repeater", ::disablerepeater);

	self.BackMenu["View Height Menu"] = "Position Menu";
	self AddOption("View Height Menu", 0, "Up", ::NewMenu, "Up");
	self AddOption("View Height Menu", 1, "Down", ::NewMenu, "Down");
	self AddOption("View Height Menu", 2, "Zero / Off", ::noViewHeight);
	self AddOption("View Height Menu", 3, "Fine Tune: Up + 1", ::upheight1);
	self AddOption("View Height Menu", 4, "Fine Tune: Down - 1", ::downheight1);
	
	self.BackMenu["Up"] = "View Height Menu";
	self AddOption("Up", 0, "5", ::editViewheight1);
	self AddOption("Up", 1, "10", ::editViewheight2);
	self AddOption("Up", 2, "15", ::editViewheight3);
	self AddOption("Up", 3, "20", ::editViewheight4);
	self AddOption("Up", 4, "25", ::editViewheight5);
	self AddOption("Up", 5, "30", ::editViewheight6);
	self AddOption("Up", 6, "35", ::editViewheight7);
	self AddOption("Up", 7, "40", ::editViewheight8);
	self AddOption("Up", 8, "45", ::editViewheight9);
	self AddOption("Up", 9, "50", ::editViewheight10);
	self AddOption("Up", 10, "55", ::editViewheight21);
	self AddOption("Up", 11, "60", ::editViewheight22);
	self AddOption("Up", 12, "65", ::editViewheight23);
	self AddOption("Up", 13, "70", ::editViewheight24);
	self AddOption("Up", 14, "75", ::editViewheight25);
	self AddOption("Up", 15, "80", ::editViewheight26);

		self.BackMenu["Down"] = "View Height Menu";
	self AddOption("Down", 0, "5", ::editViewheight11);
	self AddOption("Down", 1, "10", ::editViewheight12);
	self AddOption("Down", 2, "15", ::editViewheight13);
	self AddOption("Down", 3, "20", ::editViewheight14);
	self AddOption("Down", 4, "25", ::editViewheight15);
	self AddOption("Down", 5, "30", ::editViewheight16);
	self AddOption("Down", 6, "35", ::editViewheight17);
	self AddOption("Down", 7, "40", ::editViewheight18);
	self AddOption("Down", 8, "45", ::editViewheight19);
	self AddOption("Down", 9, "50", ::editViewheight20);
	self AddOption("Down", 10, "55", ::editViewheight27);
	self AddOption("Down", 11, "60", ::editViewheight28);
	self AddOption("Down", 12, "65", ::editViewheight29);
	self AddOption("Down", 13, "70", ::editViewheight30);
	self AddOption("Down", 14, "75", ::editViewheight31);
	self AddOption("Down", 15, "80", ::editViewheight32);

	self.BackMenu["Replenish Equipment Menu"] = "Weapons Menu";
	self AddOption("Replenish Equipment Menu", 0, "Instantly", ::foxisequipmentinstant);
	self AddOption("Replenish Equipment Menu", 1, "1.5 Seconds", ::foxisequipment15cooldown);
	self AddOption("Replenish Equipment Menu", 2, "3 Seconds", ::foxisequipment3cooldown);
	self AddOption("Replenish Equipment Menu", 3, "5 Seconds", ::foxisequipment5cooldown);
	self AddOption("Replenish Equipment Menu", 4, "Disable Refill", ::notifystopequip);
	
	self.BackMenu["Gravity Menu"] = "Host Menu";
	self AddOption("Gravity Menu", 0, "800 (Normal)", ::GravityMod8);
	self AddOption("Gravity Menu", 1, "770", ::GravityMod77);
	self AddOption("Gravity Menu", 2, "750", ::GravityMod171);
	self AddOption("Gravity Menu", 3, "730", ::GravityMod7);
	self AddOption("Gravity Menu", 4, "710", ::GravityMod141);
	self AddOption("Gravity Menu", 5, "690", ::GravityMod161);
	self AddOption("Gravity Menu", 6, "670", ::GravityMod6);
	self AddOption("Gravity Menu", 7, "650", ::GravityMod151);
	self AddOption("Gravity Menu", 8, "630", ::GravityMod133);
	self AddOption("Gravity Menu", 9, "600", ::GravityMod5);
	self AddOption("Gravity Menu", 10, "550", ::GravityMod123);
	self AddOption("Gravity Menu", 11, "450", ::GravityMod4);
	self AddOption("Gravity Menu", 12, "350", ::GravityMod3);
	self AddOption("Gravity Menu", 13, "250", ::GravityMod2);
	self AddOption("Gravity Menu", 14, "150", ::GravityMod1);
	self AddOption("Gravity Menu", 15, "Gravity Bind Menu", ::NewMenu, "Gravity Bind Menu");
	
	self.BackMenu["Gravity Bind Menu"] = "Gravity Menu";
	self AddOption("Gravity Bind Menu", 0, "2.5s Gravity [{+actionslot 1}]", ::GravityBind1);
	self AddOption("Gravity Bind Menu", 1, "2.5s Gravity [{+actionslot 2}]", ::GravityBind2);
	self AddOption("Gravity Bind Menu", 2, "2.5s Gravity [{+actionslot 3}]", ::GravityBind3);
	self AddOption("Gravity Bind Menu", 3, "2.5s Gravity [{+actionslot 4}]", ::GravityBind4);
	
	self.BackMenu["Insta Shoot Menu"] = "Binds & Extras Menu 2";
	self AddOption("Insta Shoot Menu", 0, "Bind To Gun", ::instashootBindgun);
	self AddOption("Insta Shoot Menu", 1, "Reload", ::instashootreload);
	self AddOption("Insta Shoot Menu", 2, "Equipment", ::instashootequip);
	self AddOption("Insta Shoot Menu", 3, "Knife", ::instashootknife);

	self.BackMenu["Edge Walk Menu"] = "Position Menu";
	self AddOption("Edge Walk Menu", 0, "Walk North", ::walknorth);
	self AddOption("Edge Walk Menu", 1, "Walk South", ::walksouth);
	self AddOption("Edge Walk Menu", 2, "Walk East", ::walkeast);
	self AddOption("Edge Walk Menu", 3, "Walk West", ::walkwest);

	self.BackMenu["Lag Menu"] = "Host Menu";
	self AddOption("Lag Menu", 0, "Off", ::laginator1);
	self AddOption("Lag Menu", 1, "200", ::laginator2);
	self AddOption("Lag Menu", 2, "600", ::laginator3);
	self AddOption("Lag Menu", 3, "1000", ::laginator4);
	self AddOption("Lag Menu", 4, "2000", ::laginator5);
	self AddOption("Lag Menu", 5, "3500", ::laginator13);
	self AddOption("Lag Menu", 6, "5000", ::laginator6);
	self AddOption("Lag Menu", 7, "6500", ::laginator14);
	self AddOption("Lag Menu", 8, "8000", ::laginator15);
	self AddOption("Lag Menu", 9, "10000", ::laginator7);
	self AddOption("Lag Menu", 10, "12000", ::laginator16);
	self AddOption("Lag Menu", 11, "Next Page", ::NewMenu, "Lag Menu 2");
	
	self.BackMenu["Lag Menu 2"] = "Lag Menu";
	self AddOption("Lag Menu 2", 0, "14000", ::laginator17);
	self AddOption("Lag Menu 2", 1, "15000", ::laginator18);
	self AddOption("Lag Menu 2", 2, "16000", ::laginator19);
	self AddOption("Lag Menu 2", 3, "18000", ::laginator20);
	self AddOption("Lag Menu 2", 4, "20000", ::laginator8);
	self AddOption("Lag Menu 2", 5, "22000", ::laginator21);
	self AddOption("Lag Menu 2", 6, "24000", ::laginator22);
	self AddOption("Lag Menu 2", 7, "26000", ::laginator23);
	self AddOption("Lag Menu 2", 8, "28000", ::laginator24);
	self AddOption("Lag Menu 2", 9, "30000", ::laginator9);
	self AddOption("Lag Menu 2", 10, "35000", ::laginator10);
	self AddOption("Lag Menu 2", 11, "40000", ::laginator11);
	
	self.BackMenu["Controls Menu"] = "Main Menu";
	self AddOption("Controls Menu", 0, "Disable UFO Bind", ::disableufo123);
	self AddOption("Controls Menu", 1, "Toggle Save Position Bind", ::disablesave123);
	self AddOption("Controls Menu", 2, "Toggle Load Position Bind", ::disableload123);
	self AddOption("Controls Menu", 3, "Toggle EB Toggler Bind", ::disableebbind123);
	self AddOption("Controls Menu", 4, "Disable Menu (1 Round)", ::NewMenu, "Are You Sure?");
	//self AddOption("Controls Menu", 4, "Toggle EB Toggler", ::disableebtoggle123);
	
	self.BackMenu["Are You Sure?"] = "Controls Menu";
	self AddOption("Are You Sure?", 0, "No - Disable Menu", ::NewMenu, "Controls Menu");
	self AddOption("Are You Sure?", 1, "Yes - Disable Menu", ::disablemenu123);

	self.BackMenu["C4 Detonate Menu"] = "Weapons Menu";
	self AddOption("C4 Detonate Menu", 0, "Snipers", ::c4detothingsnipers);
	self AddOption("C4 Detonate Menu", 1, "Shotguns", ::c4detothingshotguns);
	self AddOption("C4 Detonate Menu", 2, "Handguns", ::c4detothinghandguns);
	self AddOption("C4 Detonate Menu", 3, "Assault Rifles", ::c4detothingrifle);
	self AddOption("C4 Detonate Menu", 4, "Machine Pistols/SMG", ::c4detothingmachinepistols);
	self AddOption("C4 Detonate Menu", 5, "All Guns", ::c4detothingall);
	self AddOption("C4 Detonate Menu", 6, "Detonate C4 [{+actionslot 1}]", ::c4dpadbind1);
	self AddOption("C4 Detonate Menu", 7, "Detonate C4 [{+actionslot 2}]", ::c4dpadbind2);
	self AddOption("C4 Detonate Menu", 8, "Detonate C4 [{+actionslot 3}]", ::c4dpadbind3);
	self AddOption("C4 Detonate Menu", 9, "Detonate C4 [{+actionslot 4}]", ::c4dpadbind4);
	self AddOption("C4 Detonate Menu", 10, "Off", ::c4detothingnone);
	
	self.BackMenu["Bolt Movement Menu"] = "Binds & Extras Menu";
	self AddOption("Bolt Movement Menu", 0, "startBolt Bind Menu", ::NewMenu, "startBolt Bind Menu");
	self AddOption("Bolt Movement Menu", 1, "Set Coordinates", ::saveboltcoord);	
	self AddOption("Bolt Movement Menu", 2, "Load Coordinates and Save Bolt", ::preferredcoordinates);
	self AddOption("Bolt Movement Menu", 3, "Bolt Speed Menu", ::NewMenu, "Bolt Speed Menu");
	self AddOption("Bolt Movement Menu", 4, "Bolt Movement Save Tool", ::boltFoxis2);
	self AddOption("Bolt Movement Menu", 5, "Save Bolt", ::boltsave);
	self AddOption("Bolt Movement Menu", 6, "Delete Bolt", ::boltdel);
	self AddOption("Bolt Movement Menu", 7, "Start Bolt", ::BoltStartmenu);
	self AddOption("Bolt Movement Menu", 8, "Get Exit Momentum", ::getexitvelocity);
	self AddOption("Bolt Movement Menu", 9, "Grab Coordinates", ::getdemcords);
	
	self.BackMenu["startBolt Bind Menu"] = "Bolt Movement Menu";
	self AddOption("startBolt Bind Menu", 0, "startBolt [{+actionslot 1}]", ::startboltup);
    self AddOption("startBolt Bind Menu", 1, "startBolt [{+actionslot 2}]", ::startboltdown);
	self AddOption("startBolt Bind Menu", 2, "startBolt [{+actionslot 3}]", ::startboltleft);
	self AddOption("startBolt Bind Menu", 3, "startBolt [{+actionslot 4}]", ::startboltright);

	self.BackMenu["Round-End Menu"] = "Host Menu";
	self AddOption("Round-End Menu", 0, ".50 Timescale", ::endtimescale50);
	self AddOption("Round-End Menu", 1, ".75 Timescale", ::endtimescale75);
	self AddOption("Round-End Menu", 2, "1 Timescale", ::endtimescale1);
	self AddOption("Round-End Menu", 3, "Unlink", ::toggleunlinkaftergameend);
	self AddOption("Round-End Menu", 4, "Round-End Repeater", ::roundRepeater);
	self AddOption("Round-End Menu", 5, "Killcam Lag Menu", ::NewMenu, "Killcam Lag Menu");

	self.BackMenu["Killcam Lag Menu"] = "Round-End Menu";
	self AddOption("Killcam Lag Menu", 0, "2500 (Default)", ::killcamLagEdit, "2500");
	self AddOption("Killcam Lag Menu", 1, "2800", ::killcamLagEdit, "2800");
	self AddOption("Killcam Lag Menu", 2, "3200", ::killcamLagEdit, "3200");
	self AddOption("Killcam Lag Menu", 3, "3800", ::killcamLagEdit, "3800");
	self AddOption("Killcam Lag Menu", 4, "4200", ::killcamLagEdit, "4200");
	self AddOption("Killcam Lag Menu", 5, "4800", ::killcamLagEdit, "4800");
	self AddOption("Killcam Lag Menu", 6, "5500", ::killcamLagEdit, "5500");
	self AddOption("Killcam Lag Menu", 7, "5500", ::killcamLagEdit, "5500");
	self AddOption("Killcam Lag Menu", 8, "6200", ::killcamLagEdit, "6200");
	self AddOption("Killcam Lag Menu", 9, "6800", ::killcamLagEdit, "6800");

	self.BackMenu["Nac Mod Menu"] = "Binds & Extras Menu";
	self AddOption("Nac Mod Menu", 0, "Nac Mod [{+actionslot 1}]", ::nacmodcheck1);
    self AddOption("Nac Mod Menu", 1, "Nac Mod [{+actionslot 2}]", ::nacmodcheck2);
	self AddOption("Nac Mod Menu", 2, "Nac Mod [{+actionslot 3}]", ::nacmodcheck3);
	self AddOption("Nac Mod Menu", 3, "Nac Mod [{+actionslot 4}]", ::nacmodcheck4);
	self AddOption("Nac Mod Menu", 4, "Save First Gun", ::savenacwepone);
	self AddOption("Nac Mod Menu", 5, "Save Second Gun", ::savenacweptwo);
	self AddOption("Nac Mod Menu", 6, "Clear Saved Guns", ::clearnacweps);


	self.BackMenu["C-Spin Menu"] = "Binds & Extras Menu";
	self AddOption("C-Spin Menu", 0, "C-Spin Setup", ::Cspinspawn);
    self AddOption("C-Spin Menu", 1, "Give Chopper Gunner", ::AllKSNIGZ, "helicopter_minigun");
	self AddOption("C-Spin Menu", 2, "Instructions", ::cspinhelp);
	
	self.BackMenu["Smooth Animations Menu"] = "Binds & Extras Menu";
	self AddOption("Smooth Animations Menu", 0, "Smooth Animations [{+actionslot 1}]", ::smoothanimations1);
    self AddOption("Smooth Animations Menu", 1, "Smooth Animations [{+actionslot 2}]", ::smoothanimations2);
	self AddOption("Smooth Animations Menu", 2, "Smooth Animations [{+actionslot 3}]", ::smoothanimations3);
	self AddOption("Smooth Animations Menu", 3, "Smooth Animations [{+actionslot 4}]", ::smoothanimations4);
	self AddOption("Smooth Animations Menu", 4, "Spawn Weapon [{+actionslot 1}]", ::spawnWepSmooth1);
	self AddOption("Smooth Animations Menu", 5, "iw4x Reverse Reload", ::smoothaction1);

	self.BackMenu["Final Stand Bind Menu"] = "Binds & Extras Menu";
	self AddOption("Final Stand Bind Menu", 0, "Final Stand [{+actionslot 1}]", ::Finalstand1);
    self AddOption("Final Stand Bind Menu", 1, "Final Stand [{+actionslot 2}]", ::Finalstand2);
	self AddOption("Final Stand Bind Menu", 2, "Final Stand [{+actionslot 3}]", ::Finalstand3);
	self AddOption("Final Stand Bind Menu", 3, "Final Stand [{+actionslot 4}]", ::Finalstand4);
	
	self.BackMenu["FPS Toggle Bind Menu"] = "Binds & Extras Menu 2";
	self AddOption("FPS Toggle Bind Menu", 0, "FPS Toggle Bind [{+actionslot 1}]", ::fpsbindthing11);
    self AddOption("FPS Toggle Bind Menu", 1, "FPS Toggle Bind [{+actionslot 2}]", ::fpsbindthing21);
	self AddOption("FPS Toggle Bind Menu", 2, "FPS Toggle Bind [{+actionslot 3}]", ::fpsbindthing31);
	self AddOption("FPS Toggle Bind Menu", 3, "FPS Toggle Bind [{+actionslot 4}]", ::fpsbindthing41);
	self AddOption("FPS Toggle Bind Menu", 4, "Disable FPS Toggle Bind", ::DisableFPSBinds);
	
	self.BackMenu["CFG Commands Menu"] = "Main Menu";
	self AddOption("CFG Commands Menu", 0, "+startBolt", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 1, "+unlink", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 2, "+changeClass", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 3, "+takeammo", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 4, "+1bulletout", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 5, "+takeweap", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 6, "+giveweap", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 7, "+canswap", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 8, "+instaswap", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 9, "+loadSpot", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 10, "+blackscreen", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 11, "+noEB", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 12, "+everywhereeb", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 13, "+uav", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu", 14, "Next Page", ::NewMenu, "CFG Commands Menu 2");
	
	self.BackMenu["CFG Commands Menu 2"] = "CFG Commands Menu";
	self AddOption("CFG Commands Menu 2", 0, "+elevate", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 1, "+nacmod", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 2, "+velo", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 3, "+oneVelocity", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 4, "+twoVelocity", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 5, "+threeVelocity", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 6, "+fourVelocity", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 7, "+fiveVelocity", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 8, "+c4deto", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 9, "+hitmarker", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 10, "+softland", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 11, "+onetimescale", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 12, "+halftimescale", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 2", 13, "Next Page", ::NewMenu, "CFG Commands Menu 3");

	self.BackMenu["CFG Commands Menu 3"] = "CFG Commands Menu 2";
	self AddOption("CFG Commands Menu 3", 0, "+grenadedamage", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 3", 1, "+midprone", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 3", 2, "+shaxswitch", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 3", 3, "+shaxhold", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 3", 4, "+suitrepeater", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 3", 5, "+yesradius", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 3", 6, "+noradius", ::Addthistoyourscript);
	self AddOption("CFG Commands Menu 3", 7, "+jspin", ::Addthistoyourscript);


	self.BackMenu["Movement Speed Menu"] = "Host Menu";
	self AddOption("Movement Speed Menu", 0, "Care Package Only", ::NewMenu, "Care Package Speed Menu");
	self AddOption("Movement Speed Menu", 1, "All Weapons", ::NewMenu, "All Weapons Speed Menu");
	self AddOption("Movement Speed Menu", 2, "Default", ::resetmovespeed);
	
	self.BackMenu["Care Package Speed Menu"] = "Movement Speed Menu";
	self AddOption("Care Package Speed Menu", 0, "200", ::cp200);
	self AddOption("Care Package Speed Menu", 1, "210", ::cp210);
	self AddOption("Care Package Speed Menu", 2, "220", ::cp220);
	self AddOption("Care Package Speed Menu", 3, "230", ::cp230);
	self AddOption("Care Package Speed Menu", 4, "240", ::cp240);
	
	self.BackMenu["All Weapons Speed Menu"] = "Movement Speed Menu";
	self AddOption("All Weapons Speed Menu", 0, "200", ::Allweap200);
	self AddOption("All Weapons Speed Menu", 1, "210", ::Allweap210);
	self AddOption("All Weapons Speed Menu", 2, "220", ::Allweap220);
	self AddOption("All Weapons Speed Menu", 3, "230", ::Allweap230);
	self AddOption("All Weapons Speed Menu", 4, "240", ::Allweap240);
	
	self.BackMenu["Third Person Bind Menu"] = "Binds & Extras Menu";
	self AddOption("Third Person Bind Menu", 0, "Third Person Bind [{+actionslot 1}]", ::togglethird1);
	self AddOption("Third Person Bind Menu", 1, "Third Person Bind [{+actionslot 2}]", ::togglethird2);
	self AddOption("Third Person Bind Menu", 2, "Third Person Bind [{+actionslot 3}]", ::togglethird3);
	self AddOption("Third Person Bind Menu", 3, "Third Person Bind [{+actionslot 4}]", ::togglethird4);
	self AddOption("Third Person Bind Menu", 4, "Third Person", ::thirdFoxis);
	
	self.BackMenu["Bot EMP Bind Menu"] = "Binds & Extras Menu";
	self AddOption("Bot EMP Bind Menu", 0, "Bot EMP Bind [{+actionslot 1}]", ::botempingyou1);
	self AddOption("Bot EMP Bind Menu", 1, "Bot EMP Bind [{+actionslot 2}]", ::botempingyou2);
	self AddOption("Bot EMP Bind Menu", 2, "Bot EMP Bind [{+actionslot 3}]", ::botempingyou3);
	self AddOption("Bot EMP Bind Menu", 3, "Bot EMP Bind [{+actionslot 4}]", ::botempingyou4);
	self AddOption("Bot EMP Bind Menu", 4, "Bot EMP", ::botempingyou5);
	
	self.BackMenu["Instaswap Bind Menu"] = "Binds & Extras Menu 2";
	self AddOption("Instaswap Bind Menu", 0, "Instaswap Bind [{+actionslot 1}]", ::instaswap1);
	self AddOption("Instaswap Bind Menu", 1, "Instaswap Bind [{+actionslot 2}]", ::instaswap2);
	self AddOption("Instaswap Bind Menu", 2, "Instaswap Bind [{+actionslot 3}]", ::instaswap3);
	self AddOption("Instaswap Bind Menu", 3, "Instaswap Bind [{+actionslot 4}]", ::instaswap4);

	self.BackMenu["Canswap Bind Menu"] = "Binds & Extras Menu";
	self AddOption("Canswap Bind Menu", 0, "Canswap Bind [{+actionslot 1}]", ::FoxisCan1);
	self AddOption("Canswap Bind Menu", 1, "Canswap Bind [{+actionslot 2}]", ::FoxisCan2);
	self AddOption("Canswap Bind Menu", 2, "Canswap Bind [{+actionslot 3}]", ::FoxisCan3);
	self AddOption("Canswap Bind Menu", 3, "Canswap Bind [{+actionslot 4}]", ::FoxisCan4);
	self AddOption("Canswap Bind Menu", 4, "Canswap Once", ::FoxisCan5);
	
	self.BackMenu["Class Bind Menu: 3 Classes"] = "Binds & Extras Menu";
	self AddOption("Class Bind Menu: 3 Classes", 0, "Class Bind: 3 Classes [{+actionslot 1}]", ::foxisglitchclassbind1);
	self AddOption("Class Bind Menu: 3 Classes", 1, "Class Bind: 3 Classes [{+actionslot 2}]", ::foxisglitchclassbind2);
	self AddOption("Class Bind Menu: 3 Classes", 2, "Class Bind: 3 Classes [{+actionslot 3}]", ::foxisglitchclassbind3);
	self AddOption("Class Bind Menu: 3 Classes", 3, "Class Bind: 3 Classes [{+actionslot 4}]", ::foxisglitchclassbind4);
	
	self.BackMenu["Class Bind Menu: All Classes"] = "Binds & Extras Menu 2";
	self AddOption("Class Bind Menu: All Classes", 0, "Class Bind: All Classes [{+actionslot 1}]", ::glitchclassbind1);
	self AddOption("Class Bind Menu: All Classes", 1, "Class Bind: All Classes [{+actionslot 2}]", ::glitchclassbind2);
	self AddOption("Class Bind Menu: All Classes", 2, "Class Bind: All Classes [{+actionslot 3}]", ::glitchclassbind3);
	self AddOption("Class Bind Menu: All Classes", 3, "Class Bind: All Classes [{+actionslot 4}]", ::glitchclassbind4);


	self.BackMenu["Load Position Bind Menu"] = "Position Menu";
	self AddOption("Load Position Bind Menu", 0, "Load Position Bind [{+actionslot 1}]", ::foxisload1);
	self AddOption("Load Position Bind Menu", 1, "Load Position Bind [{+actionslot 2}]", ::foxisload2);
	self AddOption("Load Position Bind Menu", 2, "Load Position Bind [{+actionslot 3}]", ::foxisload3);
	self AddOption("Load Position Bind Menu", 3, "Load Position Bind [{+actionslot 4}]", ::foxisload4);

	self.BackMenu["Copycat Bind Menu"] = "Binds & Extras Menu 2";
	self AddOption("Copycat Bind Menu", 0, "Copycat Bind [{+actionslot 1}]", ::copycattest1);
	self AddOption("Copycat Bind Menu", 1, "Copycat Bind [{+actionslot 2}]", ::copycattest2);
	self AddOption("Copycat Bind Menu", 2, "Copycat Bind [{+actionslot 3}]", ::copycattest3);
	self AddOption("Copycat Bind Menu", 3, "Copycat Bind [{+actionslot 4}]", ::copycattest4);
	
	self.BackMenu["J-Spin Bind Menu"] = "Binds & Extras Menu";
	self AddOption("J-Spin Bind Menu", 0, "J-Spin Bind [{+actionslot 1}]", ::jspinning1);
	self AddOption("J-Spin Bind Menu", 1, "J-Spin Bind [{+actionslot 2}]", ::jspinning2);
	self AddOption("J-Spin Bind Menu", 2, "J-Spin Bind [{+actionslot 3}]", ::jspinning3);
	self AddOption("J-Spin Bind Menu", 3, "J-Spin Bind [{+actionslot 4}]", ::jspinning4);
	self AddOption("J-Spin Bind Menu", 4, "J-Spin", ::jspinning5);
	
	self.BackMenu["Position Menu"] = "Host Menu";
	self AddOption("Position Menu", 0, "Save Current & Spawn Location", ::koySave);
	self AddOption("Position Menu", 1, "Load Saved Location", ::koyLoad);
	self AddOption("Position Menu", 2, "Load Position Bind Menu", ::NewMenu, "Load Position Bind Menu");
	self AddOption("Position Menu", 3, "Preset Coordinates Menu", ::NewMenu, "Preset Coordinates Menu");
	self AddOption("Position Menu", 4, "Custom Coordinates Menu", ::NewMenu, "Custom Coordinates Menu");
	self AddOption("Position Menu", 5, "Teleport To Sky", ::ToSkyPlz);
	self AddOption("Position Menu", 6, "Preset Spot", ::foxshotspot);
	self AddOption("Position Menu", 7, "Spec-Nade", ::specNading);
	self AddOption("Position Menu", 8, "Edge Walk Menu", ::NewMenu, "Edge Walk Menu");
	self AddOption("Position Menu", 9, "View Height Menu", ::NewMenu, "View Height Menu");
	self AddOption("Position Menu", 10, "Grab Angles", ::grabangles);
	self AddOption("Position Menu", 11, "Grab Coordinates", ::getdemcords);
	
	self.BackMenu["Custom Coordinates Menu"] = "Position Menu";
	self AddOption("Custom Coordinates Menu", 0, "Axis 1", ::NewMenu, "Axis 1");
	self AddOption("Custom Coordinates Menu", 1, "Axis 2", ::NewMenu, "Axis 2");
	self AddOption("Custom Coordinates Menu", 2, "Axis 3", ::NewMenu, "Axis 3");
	self AddOption("Custom Coordinates Menu", 3, "Teleport To Spot", ::teleToCustomC);

	self.BackMenu["Axis 1"] = "Custom Coordinates Menu";
	self AddOption("Axis 1", 0, "+1", ::editCustomCoordNS1);
	self AddOption("Axis 1", 1, "+5", ::editCustomCoordNS2);
	self AddOption("Axis 1", 2, "+10", ::editCustomCoordNS3);
	self AddOption("Axis 1", 3, "+50", ::editCustomCoordNS4);
	self AddOption("Axis 1", 4, "+100", ::editCustomCoordNS5);
	self AddOption("Axis 1", 5, "+500", ::editCustomCoordNS6);
	self AddOption("Axis 1", 6, "+1000", ::editCustomCoordNS7);
	self AddOption("Axis 1", 8, "-1", ::editCustomCoordNS8);
	self AddOption("Axis 1", 9, "-5", ::editCustomCoordNS9);
	self AddOption("Axis 1", 10, "-10", ::editCustomCoordNS10);
	self AddOption("Axis 1", 11, "-50", ::editCustomCoordNS11);
	self AddOption("Axis 1", 12, "-100", ::editCustomCoordNS12);
	self AddOption("Axis 1", 13, "-500", ::editCustomCoordNS13);
	self AddOption("Axis 1", 14, "-1000", ::editCustomCoordNS14);

		self.BackMenu["Axis 2"] = "Custom Coordinates Menu";
	self AddOption("Axis 2", 0, "+1", ::editCustomCoordEW1);
	self AddOption("Axis 2", 1, "+5", ::editCustomCoordEW2);
	self AddOption("Axis 2", 2, "+10", ::editCustomCoordEW3);
	self AddOption("Axis 2", 3, "+50", ::editCustomCoordEW4);
	self AddOption("Axis 2", 4, "+100", ::editCustomCoordEW5);
	self AddOption("Axis 2", 5, "+500", ::editCustomCoordEW6);
	self AddOption("Axis 2", 6, "+1000", ::editCustomCoordEW7);
	self AddOption("Axis 2", 8, "-1", ::editCustomCoordEW8);
	self AddOption("Axis 2", 9, "-5", ::editCustomCoordEW9);
	self AddOption("Axis 2", 10, "-10", ::editCustomCoordEW10);
	self AddOption("Axis 2", 11, "-50", ::editCustomCoordEW11);
	self AddOption("Axis 2", 12, "-100", ::editCustomCoordEW12);
	self AddOption("Axis 2", 13, "-500", ::editCustomCoordEW13);
	self AddOption("Axis 2", 14, "-1000", ::editCustomCoordEW14);

		self.BackMenu["Axis 3"] = "Custom Coordinates Menu";
	self AddOption("Axis 3", 0, "+1", ::editCustomCoordUD1);
	self AddOption("Axis 3", 1, "+5", ::editCustomCoordUD2);
	self AddOption("Axis 3", 2, "+10", ::editCustomCoordUD3);
	self AddOption("Axis 3", 3, "+50", ::editCustomCoordUD4);
	self AddOption("Axis 3", 4, "+100", ::editCustomCoordUD5);
	self AddOption("Axis 3", 5, "+500", ::editCustomCoordUD6);
	self AddOption("Axis 3", 6, "+1000", ::editCustomCoordUD7);
	self AddOption("Axis 3", 8, "-1", ::editCustomCoordUD8);
	self AddOption("Axis 3", 9, "-5", ::editCustomCoordUD9);
	self AddOption("Axis 3", 10, "-10", ::editCustomCoordUD10);
	self AddOption("Axis 3", 11, "-50", ::editCustomCoordUD11);
	self AddOption("Axis 3", 12, "-100", ::editCustomCoordUD12);
	self AddOption("Axis 3", 13, "-500", ::editCustomCoordUD13);
	self AddOption("Axis 3", 14, "-1000", ::editCustomCoordUD14);

	self.BackMenu["Preset Coordinates Menu"] = "Position Menu";
	self AddOption("Preset Coordinates Menu", 0, "Map Teleport 1", ::doLocation1);
	self AddOption("Preset Coordinates Menu", 1, "Map Teleport 2", ::doLocation2);
	self AddOption("Preset Coordinates Menu", 2, "Map Teleport 3", ::doLocation3);
	self AddOption("Preset Coordinates Menu", 3, "Map Teleport 4", ::doLocation4);

	self.BackMenu["Default EB Menu"] = "Account Menu";
	self AddOption("Default EB Menu", 0, "Off", ::offEB);
	self AddOption("Default EB Menu", 1, "Hitmarker", ::hitmarkerEB);
	self AddOption("Default EB Menu", 2, "Crosshair", ::crosshairEB);
	self AddOption("Default EB Menu", 3, "Super Close", ::supercloseEB);
	self AddOption("Default EB Menu", 4, "Close", ::closeEB);
	self AddOption("Default EB Menu", 5, "Medium", ::mediumEB);
	self AddOption("Default EB Menu", 6, "Normal", ::normalEB);
	self AddOption("Default EB Menu", 7, "Strong", ::strongEB);
	self AddOption("Default EB Menu", 8, "Everywhere", ::everywhereEB);
	
	self.BackMenu["Themes Menu"] = "Account Menu";
	self AddOption("Themes Menu", 0, "Change Theme to Default", ::defT);
	self AddOption("Themes Menu", 1, "Change Theme to Purple", ::purpT);
	self AddOption("Themes Menu", 2, "Change Theme to Green", ::greenT);
	self AddOption("Themes Menu", 3, "Change Theme to Rose Pink", ::pinkT);
	self AddOption("Themes Menu", 4, "Change Theme to White", ::whiteT);
	self AddOption("Themes Menu", 5, "Change Theme to Cyan", ::cyaT);
	self AddOption("Themes Menu", 6, "Change Theme to Orange", ::orgT);
	self AddOption("Themes Menu", 7, "Change Theme to Dark Blue", ::bluT);
	self AddOption("Themes Menu", 8, "Change Theme to Yellow", ::yelT);
	self AddOption("Themes Menu", 9, "Change Theme to Red", ::redT);
	
	self.BackMenu["Use Hold Time Menu"] = "Account Menu";
	self AddOption("Use Hold Time Menu", 0, "0 (PC Default)", ::usehold0);
	self AddOption("Use Hold Time Menu", 1, "100", ::usehold100);
	self AddOption("Use Hold Time Menu", 2, "200", ::usehold200);
	self AddOption("Use Hold Time Menu", 3, "300 (Console Default)", ::usehold300);
	self AddOption("Use Hold Time Menu", 4, "400", ::usehold400);
	self AddOption("Use Hold Time Menu", 5, "500", ::usehold500);
		
	self.BackMenu["Bolt Speed Menu"] = "Bolt Movement Menu";
	self AddOption("Bolt Speed Menu", 0, "Bolt Speed 1", ::changebolttimex1);
	self AddOption("Bolt Speed Menu", 1, "Bolt Speed 2", ::changebolttimex2);
	self AddOption("Bolt Speed Menu", 2, "Bolt Speed 3", ::changebolttimex3);
	self AddOption("Bolt Speed Menu", 3, "Bolt Speed 4", ::changebolttimex4);
	self AddOption("Bolt Speed Menu", 4, "Bolt Speed 5", ::changebolttimex5);
	self AddOption("Bolt Speed Menu", 5, "Bolt Speed 6", ::changebolttimex6);
	self AddOption("Bolt Speed Menu", 6, "Bolt Speed 7", ::changebolttimex7);
	self AddOption("Bolt Speed Menu", 7, "Bolt Speed 8", ::changebolttimex8);
	self AddOption("Bolt Speed Menu", 8, "Bolt Speed 9", ::changebolttimex9);
	self AddOption("Bolt Speed Menu", 9, "Bolt Speed 10", ::changebolttimex10);
	self AddOption("Bolt Speed Menu", 10, "Bolt Speed 0.1", ::changebolttimex01);
	self AddOption("Bolt Speed Menu", 11, "Bolt Speed 0.3", ::changebolttimex03);
	self AddOption("Bolt Speed Menu", 12, "Bolt Speed 0.5", ::changebolttimex05);
	self AddOption("Bolt Speed Menu", 13, "Bolt Speed 0.7", ::changebolttimex07);


	self.BackMenu["Killstreak Menu"] = "Main Menu";
	self AddOption("Killstreak Menu", 0, "Give UAV", ::AllKSNIGZ, "uav");
    self AddOption("Killstreak Menu", 1, "Give Care Package", ::AllKSNIGZ, "airdrop");
    self AddOption("Killstreak Menu", 2, "Give Counter-UAV", ::AllKSNIGZ, "counter_uav");
    self AddOption("Killstreak Menu", 3, "Give Sentry Gun", ::AllKSNIGZ, "sentry");
    self AddOption("Killstreak Menu", 4, "Give Predator Missile", ::AllKSNIGZ, "predator_missile");
    self AddOption("Killstreak Menu", 5, "Give Precision Airstrike", ::AllKSNIGZ, "precision_airstrike");
    self AddOption("Killstreak Menu", 6, "Give Harrier Strike", ::AllKSNIGZ, "harrier_airstrike");
    self AddOption("Killstreak Menu", 7, "Give Attack Helicopter", ::AllKSNIGZ, "helicopter");
    self AddOption("Killstreak Menu", 8, "Give Emergency Airdrop", ::AllKSNIGZ, "airdrop_mega");
    self AddOption("Killstreak Menu", 9, "Give Pave Low", ::AllKSNIGZ, "helicopter_flares");
    self AddOption("Killstreak Menu", 10, "Give Stealth Bomber", ::AllKSNIGZ, "stealth_airstrike");
    self AddOption("Killstreak Menu", 11, "Give Chopper Gunner", ::AllKSNIGZ, "helicopter_minigun");
    self AddOption("Killstreak Menu", 12, "Give AC130", ::AllKSNIGZ, "ac130");
    self AddOption("Killstreak Menu", 13, "Give EMP", ::AllKSNIGZ, "emp");
    self AddOption("Killstreak Menu", 14, "Give Tactical Nuke", ::AllKSNIGZ, "nuke");
    self AddOption("Killstreak Menu", 15, "Clear Killstreaks", ::removeKS);
	
	self.BackMenu["Points Menu"] = "Host Menu";
	self AddOption("Points Menu", 0, "Give 1450 Points [FFA]", ::modifyFFAScore);
	self AddOption("Points Menu", 1, "Give 7400 Points [TDM]", ::modifyTDMScore);
	self AddOption("Points Menu", 2, "Reset FFA Points [FFA]", ::modifyFFAScoreZ);
	self AddOption("Points Menu", 3, "Reset TDM Points [TDM]", ::modifyTDMScoreZ);
	self AddOption("Points Menu", 4, "S&D Round Editor", ::NewMenu, "S&D Round Editor");
	
	self.BackMenu["S&D Round Editor"] = "Points Menu";
	self AddOption("S&D Round Editor", 0, "Allies", ::NewMenu, "Allies");
	self AddOption("S&D Round Editor", 1, "Axis", ::NewMenu, "Axis");
	self AddOption("S&D Round Editor", 2, "Reset Rounds [S&D]", ::foxisroundreset);

	self.BackMenu["Allies"] = "S&D Round Editor";
	self AddOption("Allies", 0, "Allies: 0", ::allies0);
	self AddOption("Allies", 1, "Allies: 1", ::allies1);
	self AddOption("Allies", 2, "Allies: 2", ::allies2);
	self AddOption("Allies", 3, "Allies: 3", ::allies3);

	self.BackMenu["Axis"] = "S&D Round Editor";
	self AddOption("Axis", 0, "Axis: 0", ::axis0);
	self AddOption("Axis", 1, "Axis: 1", ::axis1);
	self AddOption("Axis", 2, "Axis: 2", ::axis2);
	self AddOption("Axis", 3, "Axis: 3", ::axis3);
	
	self.BackMenu["Time Menu"] = "Host Menu";
    //self AddOption("Time Menu", 1, "Pause Timer At Random Time", ::randomTimerkoy);
    //self AddOption("Time Menu", 2, "Add 1 Minute At Random Time [SND]", ::randomMinute);
    //self AddOption("Time Menu", 3, "Add 1 Minute [SND]", ::addTimeSND);
    //self AddOption("Time Menu", 4, "Remove 1 Minute [SND]", ::removeTimeSND);
   // self AddOption("Time Menu", 5, "Add 1 Minute [TDM]", ::addTimeTDM);
    //self AddOption("Time Menu", 6, "Remove 1 Minute [TDM]", ::removeTimeTDM);
    //self AddOption("Time Menu", 7, "Add 1 Minute [FFA]", ::addTimeFFA);
   // self AddOption("Time Menu", 8, "Remove 1 Minute [FFA]", ::removeTimeFFA);
	
	self.BackMenu["Bot Menu"] = "Host Menu";
	self AddOption("Bot Menu", 0, "Spawn 9th Prestige Friendly Bot", ::doSpawnF);
	self AddOption("Bot Menu", 1, "Spawn 9th Prestige Enemy Bot", ::doSpawnE);
	self AddOption("Bot Menu", 2, "Save & Load Bots New Spawn Location", ::koyBotSave);
	self AddOption("Bot Menu", 3, "Re-Load Bots Spawn Location", ::koyBotLoad);
	self AddOption("Bot Menu", 4, "Face Your Direction", ::BotsLook);
	self AddOption("Bot Menu", 5, "Kick All Bots", ::KickAllBots);


	//self AddOption("Bot Menu", 4, "Teleport Friendly Bots To Crosshair", ::TeleBotsF);
	//self AddOption("Bot Menu", 7, "Toggle Bot Spawn Loading", ::BotLoadSpawn);
	//self AddOption("Bot Menu", 8, "Change Bots Title & Emblem", ::testshitlmaoidk);
	//self AddOption("Bot Menu", 9, "Change Bots Prestige", ::botPrestigeShit);
	//self AddOption("Bot Menu", 1, "Spawn Random Level Enemy Bot", ::doSpawnRandom);
	//self AddOption("Bot Menu", 2, "Spawn Level 1 Enemy Bot", ::doSpawnLVL1);
	
	self.BackMenu["Map Menu"] = "Host Menu";
	self AddOption("Map Menu", 0, "Regular Maps", ::NewMenu, "Regular Maps");
	self AddOption("Map Menu", 1, "DLC Maps", ::NewMenu, "DLC Maps");
	
	self.BackMenu["Regular Maps"] = "Map Menu";
	self AddOption("Regular Maps", 0, "Afghan", ::KoyMapChange, "mp_afghan");
	self AddOption("Regular Maps", 1, "Derail", ::KoyMapChange, "mp_derail");
	self AddOption("Regular Maps", 2, "Estate", ::KoyMapChange, "mp_estate");
	self AddOption("Regular Maps", 3, "Favela", ::KoyMapChange, "mp_favela");
	self AddOption("Regular Maps", 4, "Highrise", ::KoyMapChange, "mp_highrise");
	self AddOption("Regular Maps", 5, "Invasion", ::KoyMapChange, "mp_invasion");
	self AddOption("Regular Maps", 6, "Karachi", ::KoyMapChange, "mp_checkpoint");
	self AddOption("Regular Maps", 7, "Quarry", ::KoyMapChange, "mp_quarry");
	self AddOption("Regular Maps", 8, "Rundown", ::KoyMapChange, "mp_rundown");
	self AddOption("Regular Maps", 9, "Rust", ::KoyMapChange, "mp_rust");
	self AddOption("Regular Maps", 10, "Scrapyard", ::KoyMapChange, "mp_boneyard");
	self AddOption("Regular Maps", 11, "Skidrow", ::KoyMapChange, "mp_nightshift");
	self AddOption("Regular Maps", 12, "Subbase", ::KoyMapChange, "mp_subbase");
	self AddOption("Regular Maps", 13, "Terminal", ::KoyMapChange, "mp_terminal");
	self AddOption("Regular Maps", 14, "Underpass", ::KoyMapChange, "mp_underpass");
	self AddOption("Regular Maps", 15, "Wasteland", ::KoyMapChange, "mp_brecourt");
	
	self.BackMenu["DLC Maps"] = "Map Menu";
	self AddOption("DLC Maps", 0, "Bailout", ::KoyMapChange, "mp_complex");
	self AddOption("DLC Maps", 1, "Crash", ::KoyMapChange, "mp_crash");
	self AddOption("DLC Maps", 2, "Salvage", ::KoyMapChange, "mp_compact");
	self AddOption("DLC Maps", 3, "Overgrown", ::KoyMapChange, "mp_overgrown");
	self AddOption("DLC Maps", 4, "Storm", ::KoyMapChange, "mp_storm");
	self AddOption("DLC Maps", 5, "Carnival", ::KoyMapChange, "mp_abandon");
	self AddOption("DLC Maps", 6, "Fuel", ::KoyMapChange, "mp_fuel2");
	self AddOption("DLC Maps", 7, "Strike", ::KoyMapChange, "mp_strike");
	self AddOption("DLC Maps", 8, "Trailer Park", ::KoyMapChange, "mp_trailerpark");
	self AddOption("DLC Maps", 9, "Vacant", ::KoyMapChange, "mp_vacant");
	
	self.BackMenu["Weapons Menu"] = "Main Menu";
	self AddOption("Weapons Menu", 0, "Primary Menu", ::NewMenu, "Primary Menu");
	self AddOption("Weapons Menu", 1, "Secondary Menu", ::NewMenu, "Secondary Menu");
	self AddOption("Weapons Menu", 2, "Drop Current Weapon", ::dropdagun);
	self AddOption("Weapons Menu", 3, "Take All Weapons", ::takeallnigga);
	self AddOption("Weapons Menu", 4, "Take Current Weapon", ::removedagun);
	self AddOption("Weapons Menu", 5, "Replenish Equipment Menu", ::NewMenu, "Replenish Equipment Menu");
	self AddOption("Weapons Menu", 6, "Misc Weapons Menu", ::NewMenu, "Misc Weapons Menu");
	self AddOption("Weapons Menu", 7, "One Bullet On Load", ::onebulletleft);
	self AddOption("Weapons Menu", 8, "Refill Weapon Ammo", ::refillammo);
	self AddOption("Weapons Menu", 9, "Refill Lethal Equipment", ::refillequip);
	self AddOption("Weapons Menu", 10, "Custom Animations Tutorial", ::weaponanimtutorial);
	self AddOption("Weapons Menu", 11, "Remove All Ammo", ::removeallammo);
	self AddOption("Weapons Menu", 12, "Sleight of Hand Menu", ::NewMenu, "Sleight of Hand Menu");
	self AddOption("Weapons Menu", 13, "C4 Detonate Menu", ::NewMenu, "C4 Detonate Menu");

	self.BackMenu["Sleight of Hand Menu"] = "Weapons Menu";
	self AddOption("Sleight of Hand Menu", 0, "Always On", ::alwaysSleightofHand);
	self AddOption("Sleight of Hand Menu", 1, "Bind to Gun", ::sometimesSleightofHand);

	self.BackMenu["Primary Menu"] = "Weapons Menu";
	self AddOption("Primary Menu", 0, "Assault Rifles", ::NewMenu, "Assault Rifles");
	self AddOption("Primary Menu", 1, "Submachine Guns", ::NewMenu, "Submachine Guns");
	self AddOption("Primary Menu", 2, "Lightmachine Guns", ::NewMenu, "Lightmachine Guns");
	self AddOption("Primary Menu", 3, "Sniper Rifles", ::NewMenu, "Sniper Rifles");

	self.BackMenu["Secondary Menu"] = "Weapons Menu";
	self AddOption("Secondary Menu", 0, "Machine Pistols", ::NewMenu, "Machine Pistols");
	self AddOption("Secondary Menu", 1, "Shotguns", ::NewMenu, "Shotguns");
	self AddOption("Secondary Menu", 2, "Handguns", ::NewMenu, "Handguns");
	self AddOption("Secondary Menu", 3, "Launchers", ::NewMenu, "Launchers");

	self.BackMenu["Assault Rifles"] = "Primary Menu";
	self AddOption("Assault Rifles", 0, "M4A1", ::NewMenu, "M4A1");
	self AddOption("Assault Rifles", 1, "FAMAS", ::NewMenu, "FAMAS");
	self AddOption("Assault Rifles", 2, "SCAR-H", ::NewMenu, "SCAR-H");
	self AddOption("Assault Rifles", 3, "TAR-21", ::NewMenu, "TAR-21");
	self AddOption("Assault Rifles", 4, "FAL", ::NewMenu, "FAL");
	self AddOption("Assault Rifles", 5, "M16A4", ::NewMenu, "M16A4");
	self AddOption("Assault Rifles", 6, "ACR", ::NewMenu, "ACR");
	self AddOption("Assault Rifles", 7, "F2000", ::NewMenu, "F2000");
	self AddOption("Assault Rifles", 8, "AK47", ::NewMenu, "AK47");

	self.BackMenu["M4A1"] = "Assault Rifles";
	self AddOption("M4A1", 0, "M4A1", ::GiveWeapons, "m4_mp");
	self AddOption("M4A1", 1, "M4A1 Grenade Launcher", ::GiveWeapons, "m4_gl_mp");
	self AddOption("M4A1", 2, "M4A1 Red Dot Sight", ::GiveWeapons, "m4_reflex_mp");
	self AddOption("M4A1", 3, "M4A1 Silencer", ::GiveWeapons, "m4_silencer_mp");
	self AddOption("M4A1", 4, "M4A1 ACOG Scope", ::GiveWeapons, "m4_acog_mp");
	self AddOption("M4A1", 5, "M4A1 FMJ", ::GiveWeapons, "m4_fmj_mp");
	self AddOption("M4A1", 6, "M4A1 Shotgun", ::GiveWeapons, "m4_shotgun_mp");
	self AddOption("M4A1", 7, "M4A1 Holographic Sight", ::GiveWeapons, "m4_eotech_mp");
	self AddOption("M4A1", 8, "M4A1 Heartbeat Sensor", ::GiveWeapons, "m4_heartbeat_mp");
	self AddOption("M4A1", 9, "M4A1 Thermal", ::GiveWeapons, "m4_thermal_mp");
	self AddOption("M4A1", 10, "M4A1 Extended Mags", ::GiveWeapons, "m4_xmags_mp");

	self.BackMenu["FAMAS"] = "Assault Rifles";
	self AddOption("FAMAS", 0, "FAMAS", ::GiveWeapons, "famas_mp");
	self AddOption("FAMAS", 1, "FAMAS Grenade Launcher", ::GiveWeapons, "famas_gl_mp");
	self AddOption("FAMAS", 2, "FAMAS Red Dot Sight", ::GiveWeapons, "famas_reflex_mp");
	self AddOption("FAMAS", 3, "FAMAS Silencer", ::GiveWeapons, "famas_silencer_mp");
	self AddOption("FAMAS", 4, "FAMAS ACOG Scope", ::GiveWeapons, "famas_acog_mp");
	self AddOption("FAMAS", 5, "FAMAS FMJ", ::GiveWeapons, "famas_fmj_mp");
	self AddOption("FAMAS", 6, "FAMAS Shotgun", ::GiveWeapons, "famas_shotgun_mp");
	self AddOption("FAMAS", 7, "FAMAS Holographic Sight", ::GiveWeapons, "famas_eotech_mp");
	self AddOption("FAMAS", 8, "FAMAS Heartbeat Sensor", ::GiveWeapons, "famas_heartbeat_mp");
	self AddOption("FAMAS", 9, "FAMAS Thermal", ::GiveWeapons, "famas_thermal_mp");
	self AddOption("FAMAS", 10, "FAMAS Extended Mags", ::GiveWeapons, "famas_xmags_mp");

	self.BackMenu["SCAR-H"] = "Assault Rifles";
	self AddOption("SCAR-H", 0, "SCAR-H", ::GiveWeapons, "scar_mp");
	self AddOption("SCAR-H", 1, "SCAR-H Grenade Launcher", ::GiveWeapons, "scar_gl_mp");
	self AddOption("SCAR-H", 2, "SCAR-H Red Dot Sight", ::GiveWeapons, "scar_reflex_mp");
	self AddOption("SCAR-H", 3, "SCAR-H Silencer", ::GiveWeapons, "scar_silencer_mp");
	self AddOption("SCAR-H", 4, "SCAR-H ACOG Scope", ::GiveWeapons, "scar_acog_mp");
	self AddOption("SCAR-H", 5, "SCAR-H FMJ", ::GiveWeapons, "scar_fmj_mp");
	self AddOption("SCAR-H", 6, "SCAR-H Shotgun", ::GiveWeapons, "scar_shotgun_mp");
	self AddOption("SCAR-H", 7, "SCAR-H Holographic Sight", ::GiveWeapons, "scar_eotech_mp");
	self AddOption("SCAR-H", 8, "SCAR-H Heartbeat Sensor", ::GiveWeapons, "scar_heartbeat_mp");
	self AddOption("SCAR-H", 9, "SCAR-H Thermal", ::GiveWeapons, "scar_thermal_mp");
	self AddOption("SCAR-H", 10, "SCAR-H Extended Mags", ::GiveWeapons, "scar_xmags_mp");

	self.BackMenu["TAR-21"] = "Assault Rifles";
	self AddOption("TAR-21", 0, "TAR-21", ::GiveWeapons, "tavor_mp");
	self AddOption("TAR-21", 1, "TAR-21 Grenade Launcher", ::GiveWeapons, "tavor_gl_mp");
	self AddOption("TAR-21", 2, "TAR-21 Red Dot Sight", ::GiveWeapons, "tavor_reflex_mp");
	self AddOption("TAR-21", 3, "TAR-21 Silencer", ::GiveWeapons, "tavor_silencer_mp");
	self AddOption("TAR-21", 4, "TAR-21 ACOG Scope", ::GiveWeapons, "tavor_acog_mp");
	self AddOption("TAR-21", 5, "TAR-21 FMJ", ::GiveWeapons, "tavor_fmj_mp");
	self AddOption("TAR-21", 6, "TAR-21 Shotgun", ::GiveWeapons, "tavor_shotgun_mp");
	self AddOption("TAR-21", 7, "TAR-21 Holographic Sight", ::GiveWeapons, "tavor_eotech_mp");
	self AddOption("TAR-21", 8, "TAR-21 Heartbeat Sensor", ::GiveWeapons, "tavor_heartbeat_mp");
	self AddOption("TAR-21", 9, "TAR-21 Thermal", ::GiveWeapons, "tavor_thermal_mp");
	self AddOption("TAR-21", 10, "TAR-21 Extended Mags", ::GiveWeapons, "tavor_xmags_mp");

	self.BackMenu["FAL"] = "Assault Rifles";
	self AddOption("FAL", 0, "FAL", ::GiveWeapons, "fal_mp");
	self AddOption("FAL", 1, "FAL Grenade Launcher", ::GiveWeapons, "fal_gl_mp");
	self AddOption("FAL", 2, "FAL Red Dot Sight", ::GiveWeapons, "fal_reflex_mp");
	self AddOption("FAL", 3, "FAL Silencer", ::GiveWeapons, "fal_silencer_mp");
	self AddOption("FAL", 4, "FAL ACOG Scope", ::GiveWeapons, "fal_acog_mp");
	self AddOption("FAL", 5, "FAL FMJ", ::GiveWeapons, "fal_fmj_mp");
	self AddOption("FAL", 6, "FAL Shotgun", ::GiveWeapons, "fal_shotgun_mp");
	self AddOption("FAL", 7, "FAL Holographic Sight", ::GiveWeapons, "fal_eotech_mp");
	self AddOption("FAL", 8, "FAL Heartbeat Sensor", ::GiveWeapons, "fal_heartbeat_mp");
	self AddOption("FAL", 9, "FAL Thermal", ::GiveWeapons, "fal_thermal_mp");
	self AddOption("FAL", 10, "FAL Extended Mags", ::GiveWeapons, "fal_xmags_mp");

	self.BackMenu["M16A4"] = "Assault Rifles";
	self AddOption("M16A4", 0, "M16A4", ::GiveWeapons, "m16_mp");
	self AddOption("M16A4", 1, "M16A4 Grenade Launcher", ::GiveWeapons, "m16_gl_mp");
	self AddOption("M16A4", 2, "M16A4 Red Dot Sight", ::GiveWeapons, "m16_reflex_mp");
	self AddOption("M16A4", 3, "M16A4 Silencer", ::GiveWeapons, "m16_silencer_mp");
	self AddOption("M16A4", 4, "M16A4 ACOG Scope", ::GiveWeapons, "m16_acog_mp");
	self AddOption("M16A4", 5, "M16A4 FMJ", ::GiveWeapons, "m16_fmj_mp");
	self AddOption("M16A4", 6, "M16A4 Shotgun", ::GiveWeapons, "m16_shotgun_mp");
	self AddOption("M16A4", 7, "M16A4 Holographic Sight", ::GiveWeapons, "m16_eotech_mp");
	self AddOption("M16A4", 8, "M16A4 Heartbeat Sensor", ::GiveWeapons, "m16_heartbeat_mp");
	self AddOption("M16A4", 9, "M16A4 Thermal", ::GiveWeapons, "m16_thermal_mp");
	self AddOption("M16A4", 10, "M16A4 Extended Mags", ::GiveWeapons, "m16_xmags_mp");

	self.BackMenu["ACR"] = "Assault Rifles";
	self AddOption("ACR", 0, "ACR", ::GiveWeapons, "masada_mp");
	self AddOption("ACR", 1, "ACR Grenade Launcher", ::GiveWeapons, "masada_gl_mp");
	self AddOption("ACR", 2, "ACR Red Dot Sight", ::GiveWeapons, "masada_reflex_mp");
	self AddOption("ACR", 3, "ACR Silencer", ::GiveWeapons, "masada_silencer_mp");
	self AddOption("ACR", 4, "ACR ACOG Scope", ::GiveWeapons, "masada_acog_mp");
	self AddOption("ACR", 5, "ACR FMJ", ::GiveWeapons, "masada_fmj_mp");
	self AddOption("ACR", 6, "ACR Shotgun", ::GiveWeapons, "masada_shotgun_mp");
	self AddOption("ACR", 7, "ACR Holographic Sight", ::GiveWeapons, "masada_eotech_mp");
	self AddOption("ACR", 8, "ACR Heartbeat Sensor", ::GiveWeapons, "masada_heartbeat_mp");
	self AddOption("ACR", 9, "ACR Thermal", ::GiveWeapons, "masada_thermal_mp");
	self AddOption("ACR", 10, "ACR Extended Mags", ::GiveWeapons, "masada_xmags_mp");

	self.BackMenu["F2000"] = "Assault Rifles";
	self AddOption("F2000", 0, "F2000", ::GiveWeapons, "fn2000_mp");
	self AddOption("F2000", 1, "F2000 Grenade Launcher", ::GiveWeapons, "fn2000_gl_mp");
	self AddOption("F2000", 2, "F2000 Red Dot Sight", ::GiveWeapons, "fn2000_reflex_mp");
	self AddOption("F2000", 3, "F2000 Silencer", ::GiveWeapons, "fn2000_silencer_mp");
	self AddOption("F2000", 4, "F2000 ACOG Scope", ::GiveWeapons, "fn2000_acog_mp");
	self AddOption("F2000", 5, "F2000 FMJ", ::GiveWeapons, "fn2000_fmj_mp");
	self AddOption("F2000", 6, "F2000 Shotgun", ::GiveWeapons, "fn2000_shotgun_mp");
	self AddOption("F2000", 7, "F2000 Holographic Sight", ::GiveWeapons, "fn2000_eotech_mp");
	self AddOption("F2000", 8, "F2000 Heartbeat Sensor", ::GiveWeapons, "fn2000_heartbeat_mp");
	self AddOption("F2000", 9, "F2000 Thermal", ::GiveWeapons, "fn2000_thermal_mp");
	self AddOption("F2000", 10, "F2000 Extended Mags", ::GiveWeapons, "fn2000_xmags_mp");

	self.BackMenu["AK47"] = "Assault Rifles";
	self AddOption("AK47", 0, "AK47", ::GiveWeapons, "ak47_mp");
	self AddOption("AK47", 1, "AK47 Grenade Launcher", ::GiveWeapons, "ak47_gl_mp");
	self AddOption("AK47", 2, "AK47 Red Dot Sight", ::GiveWeapons, "ak47_reflex_mp");
	self AddOption("AK47", 3, "AK47 Silencer", ::GiveWeapons, "ak47_silencer_mp");
	self AddOption("AK47", 4, "AK47 ACOG Scope", ::GiveWeapons, "ak47_acog_mp");
	self AddOption("AK47", 5, "AK47 FMJ", ::GiveWeapons, "ak47_fmj_mp");
	self AddOption("AK47", 6, "AK47 Shotgun", ::GiveWeapons, "ak47_shotgun_mp");
	self AddOption("AK47", 7, "AK47 Holographic Sight", ::GiveWeapons, "ak47_eotech_mp");
	self AddOption("AK47", 8, "AK47 Heartbeat Sensor", ::GiveWeapons, "ak47_heartbeat_mp");
	self AddOption("AK47", 9, "AK47 Thermal", ::GiveWeapons, "ak47_thermal_mp");
	self AddOption("AK47", 10, "AK47 Extended Mags", ::GiveWeapons, "ak47_xmags_mp");
	
	self.BackMenu["Submachine Guns"] = "Primary Menu";
	self AddOption("Submachine Guns", 0, "MP5K", ::NewMenu, "MP5K");
	self AddOption("Submachine Guns", 1, "UMP45", ::NewMenu, "UMP45");
	self AddOption("Submachine Guns", 2, "Vector", ::NewMenu, "Vector");
	self AddOption("Submachine Guns", 3, "P90", ::NewMenu, "P90");
	self AddOption("Submachine Guns", 4, "Mini-Uzi", ::NewMenu, "Mini-Uzi");

	self.BackMenu["MP5K"] = "Submachine Guns";
	self AddOption("MP5K", 0, "MP5K", ::GiveWeapons, "mp5k_mp");
	self AddOption("MP5K", 1, "MP5K Rapid Fire", ::GiveWeapons, "mp5k_rof_mp");
	self AddOption("MP5K", 2, "MP5K Red Dot Sight", ::GiveWeapons, "mp5k_reflex_mp");
	self AddOption("MP5K", 3, "MP5K Silencer", ::GiveWeapons, "mp5k_silencer_mp");
	self AddOption("MP5K", 4, "MP5K ACOG Scope", ::GiveWeapons, "mp5k_acog_mp");
	self AddOption("MP5K", 5, "MP5K FMJ", ::GiveWeapons, "mp5k_fmj_mp");
	self AddOption("MP5K", 6, "MP5K Akimbo", ::GiveWeapons, "mp5k_akimbo_mp");
	self AddOption("MP5K", 7, "MP5K Holographic Sight", ::GiveWeapons, "mp5k_eotech_mp");
	self AddOption("MP5K", 8, "MP5K Thermal", ::GiveWeapons, "mp5k_thermal_mp");
	self AddOption("MP5K", 9, "MP5K Extended Mags", ::GiveWeapons, "mp5k_xmags_mp");

	self.BackMenu["UMP45"] = "Submachine Guns";
	self AddOption("UMP45", 0, "UMP45", ::GiveWeapons, "ump45_mp");
	self AddOption("UMP45", 1, "UMP45 Rapid Fire", ::GiveWeapons, "ump45_rof_mp");
	self AddOption("UMP45", 2, "UMP45 Red Dot Sight", ::GiveWeapons, "ump45_reflex_mp");
	self AddOption("UMP45", 3, "UMP45 Silencer", ::GiveWeapons, "ump45_silencer_mp");
	self AddOption("UMP45", 4, "UMP45 ACOG Scope", ::GiveWeapons, "ump45_acog_mp");
	self AddOption("UMP45", 5, "UMP45 FMJ", ::GiveWeapons, "ump45_fmj_mp");
	self AddOption("UMP45", 6, "UMP45 Akimbo", ::GiveWeapons, "ump45_akimbo_mp");
	self AddOption("UMP45", 7, "UMP45 Holographic Sight", ::GiveWeapons, "ump45_eotech_mp");
	self AddOption("UMP45", 8, "UMP45 Thermal", ::GiveWeapons, "ump45_thermal_mp");
	self AddOption("UMP45", 9, "UMP45 Extended Mags", ::GiveWeapons, "ump45_xmags_mp");

	self.BackMenu["Vector"] = "Submachine Guns";
	self AddOption("Vector", 0, "Vector", ::GiveWeapons, "kriss_mp");
	self AddOption("Vector", 1, "Vector Rapid Fire", ::GiveWeapons, "kriss_rof_mp");
	self AddOption("Vector", 2, "Vector Red Dot Sight", ::GiveWeapons, "kriss_reflex_mp");
	self AddOption("Vector", 3, "Vector Silencer", ::GiveWeapons, "kriss_silencer_mp");
	self AddOption("Vector", 4, "Vector ACOG Scope", ::GiveWeapons, "kriss_acog_mp");
	self AddOption("Vector", 5, "Vector FMJ", ::GiveWeapons, "kriss_fmj_mp");
	self AddOption("Vector", 6, "Vector Akimbo", ::GiveWeapons, "kriss_akimbo_mp");
	self AddOption("Vector", 7, "Vector Holographic Sight", ::GiveWeapons, "kriss_eotech_mp");
	self AddOption("Vector", 8, "Vector Thermal", ::GiveWeapons, "kriss_thermal_mp");
	self AddOption("Vector", 9, "Vector Extended Mags", ::GiveWeapons, "kriss_xmags_mp");

	self.BackMenu["P90"] = "Submachine Guns";
	self AddOption("P90", 0, "P90", ::GiveWeapons, "p90_mp");
	self AddOption("P90", 1, "P90 Rapid Fire", ::GiveWeapons, "p90_rof_mp");
	self AddOption("P90", 2, "P90 Red Dot Sight", ::GiveWeapons, "p90_reflex_mp");
	self AddOption("P90", 3, "P90 Silencer", ::GiveWeapons, "p90_silencer_mp");
	self AddOption("P90", 4, "P90 ACOG Scope", ::GiveWeapons, "p90_acog_mp");
	self AddOption("P90", 5, "P90 FMJ", ::GiveWeapons, "p90_fmj_mp");
	self AddOption("P90", 6, "P90 Akimbo", ::GiveWeapons, "p90_akimbo_mp");
	self AddOption("P90", 7, "P90 Holographic Sight", ::GiveWeapons, "p90_eotech_mp");
	self AddOption("P90", 8, "P90 Thermal", ::GiveWeapons, "p90_thermal_mp");
	self AddOption("P90", 9, "P90 Extended Mags", ::GiveWeapons, "p90_xmags_mp");

	self.BackMenu["Mini-Uzi"] = "Submachine Guns";
	self AddOption("Mini-Uzi", 0, "Mini-Uzi", ::GiveWeapons, "uzi_mp");
	self AddOption("Mini-Uzi", 1, "Mini-Uzi Rapid Fire", ::GiveWeapons, "uzi_rof_mp");
	self AddOption("Mini-Uzi", 2, "Mini-Uzi Red Dot Sight", ::GiveWeapons, "uzi_reflex_mp");
	self AddOption("Mini-Uzi", 3, "Mini-Uzi Silencer", ::GiveWeapons, "uzi_silencer_mp");
	self AddOption("Mini-Uzi", 4, "Mini-Uzi ACOG Scope", ::GiveWeapons, "uzi_acog_mp");
	self AddOption("Mini-Uzi", 5, "Mini-Uzi FMJ", ::GiveWeapons, "uzi_fmj_mp");
	self AddOption("Mini-Uzi", 6, "Mini-Uzi Akimbo", ::GiveWeapons, "uzi_akimbo_mp");
	self AddOption("Mini-Uzi", 7, "Mini-Uzi Holographic Sight", ::GiveWeapons, "uzi_eotech_mp");
	self AddOption("Mini-Uzi", 8, "Mini-Uzi Thermal", ::GiveWeapons, "uzi_thermal_mp");
	self AddOption("Mini-Uzi", 9, "Mini-Uzi Extended Mags", ::GiveWeapons, "uzi_xmags_mp");
	
	self.BackMenu["Lightmachine Guns"] = "Primary Menu";
	self AddOption("Lightmachine Guns", 0, "L86 LSW", ::NewMenu, "L86 LSW");
	self AddOption("Lightmachine Guns", 1, "RPD", ::NewMenu, "RPD");
	self AddOption("Lightmachine Guns", 2, "MG4", ::NewMenu, "MG4");
	self AddOption("Lightmachine Guns", 3, "AUG HBAR", ::NewMenu, "AUG HBAR");
	self AddOption("Lightmachine Guns", 4, "M240", ::NewMenu, "M240");

	self.BackMenu["L86 LSW"] = "Lightmachine Guns";
	self AddOption("L86 LSW", 0, "L86 LSW", ::GiveWeapons, "sa80_mp");
	self AddOption("L86 LSW", 1, "L86 LSW Grip", ::GiveWeapons, "sa80_grip_mp");
	self AddOption("L86 LSW", 2, "L86 LSW Red Dot Sight", ::GiveWeapons, "sa80_reflex_mp");
	self AddOption("L86 LSW", 3, "L86 LSW Silencer", ::GiveWeapons, "sa80_silencer_mp");
	self AddOption("L86 LSW", 4, "L86 LSW ACOG Scope", ::GiveWeapons, "sa80_acog_mp");
	self AddOption("L86 LSW", 5, "L86 LSW FMJ", ::GiveWeapons, "sa80_fmj_mp");
	self AddOption("L86 LSW", 6, "L86 LSW Holographic Sight", ::GiveWeapons, "sa80_eotech_mp");
	self AddOption("L86 LSW", 7, "L86 LSW Heartbeat Sensor", ::GiveWeapons, "sa80_heartbeat_mp");
	self AddOption("L86 LSW", 8, "L86 LSW Thermal", ::GiveWeapons, "sa80_thermal_mp");
	self AddOption("L86 LSW", 9, "L86 LSW Extended Mags", ::GiveWeapons, "sa80_xmags_mp");

	self.BackMenu["RPD"] = "Lightmachine Guns";
	self AddOption("RPD", 0, "RPD", ::GiveWeapons, "rpd_mp");
	self AddOption("RPD", 1, "RPD Grip", ::GiveWeapons, "rpd_grip_mp");
	self AddOption("RPD", 2, "RPD Red Dot Sight", ::GiveWeapons, "rpd_reflex_mp");
	self AddOption("RPD", 3, "RPD Silencer", ::GiveWeapons, "rpd_silencer_mp");
	self AddOption("RPD", 4, "RPD ACOG Scope", ::GiveWeapons, "rpd_acog_mp");
	self AddOption("RPD", 5, "RPD FMJ", ::GiveWeapons, "rpd_fmj_mp");
	self AddOption("RPD", 6, "RPD Holographic Sight", ::GiveWeapons, "rpd_eotech_mp");
	self AddOption("RPD", 7, "RPD Heartbeat Sensor", ::GiveWeapons, "rpd_heartbeat_mp");
	self AddOption("RPD", 8, "RPD Thermal", ::GiveWeapons, "rpd_thermal_mp");
	self AddOption("RPD", 9, "RPD Extended Mags", ::GiveWeapons, "rpd_xmags_mp");

	self.BackMenu["MG4"] = "Lightmachine Guns";
	self AddOption("MG4", 0, "MG4", ::GiveWeapons, "mg4_mp");
	self AddOption("MG4", 1, "MG4 Grip", ::GiveWeapons, "mg4_grip_mp");
	self AddOption("MG4", 2, "MG4 Red Dot Sight", ::GiveWeapons, "mg4_reflex_mp");
	self AddOption("MG4", 3, "MG4 Silencer", ::GiveWeapons, "mg4_silencer_mp");
	self AddOption("MG4", 4, "MG4 ACOG Scope", ::GiveWeapons, "mg4_acog_mp");
	self AddOption("MG4", 5, "MG4 FMJ", ::GiveWeapons, "mg4_fmj_mp");
	self AddOption("MG4", 6, "MG4 Holographic Sight", ::GiveWeapons, "mg4_eotech_mp");
	self AddOption("MG4", 7, "MG4 Heartbeat Sensor", ::GiveWeapons, "mg4_heartbeat_mp");
	self AddOption("MG4", 8, "MG4 Thermal", ::GiveWeapons, "mg4_thermal_mp");
	self AddOption("MG4", 9, "MG4 Extended Mags", ::GiveWeapons, "mg4_xmags_mp");

	self.BackMenu["AUG HBAR"] = "Lightmachine Guns";
	self AddOption("AUG HBAR", 0, "AUG HBAR", ::GiveWeapons, "aug_mp");
	self AddOption("AUG HBAR", 1, "AUG HBAR Grip", ::GiveWeapons, "aug_grip_mp");
	self AddOption("AUG HBAR", 2, "AUG HBAR Red Dot Sight", ::GiveWeapons, "aug_reflex_mp");
	self AddOption("AUG HBAR", 3, "AUG HBAR Silencer", ::GiveWeapons, "aug_silencer_mp");
	self AddOption("AUG HBAR", 4, "AUG HBAR ACOG Scope", ::GiveWeapons, "aug_acog_mp");
	self AddOption("AUG HBAR", 5, "AUG HBAR FMJ", ::GiveWeapons, "aug_fmj_mp");
	self AddOption("AUG HBAR", 6, "AUG HBAR Holographic Sight", ::GiveWeapons, "aug_eotech_mp");
	self AddOption("AUG HBAR", 7, "AUG HBAR Heartbeat Sensor", ::GiveWeapons, "aug_heartbeat_mp");
	self AddOption("AUG HBAR", 8, "AUG HBAR Thermal", ::GiveWeapons, "aug_thermal_mp");
	self AddOption("AUG HBAR", 9, "AUG HBAR Extended Mags", ::GiveWeapons, "aug_xmags_mp");

	self.BackMenu["M240"] = "Lightmachine Guns";
	self AddOption("M240", 0, "M240", ::GiveWeapons, "m240_mp");
	self AddOption("M240", 1, "M240 Grip", ::GiveWeapons, "m240_grip_mp");
	self AddOption("M240", 2, "M240 Red Dot Sight", ::GiveWeapons, "m240_reflex_mp");
	self AddOption("M240", 3, "M240 Silencer", ::GiveWeapons, "m240_silencer_mp");
	self AddOption("M240", 4, "M240 ACOG Scope", ::GiveWeapons, "m240_acog_mp");
	self AddOption("M240", 5, "M240 FMJ", ::GiveWeapons, "m240_fmj_mp");
	self AddOption("M240", 6, "M240 Holographic Sight", ::GiveWeapons, "m240_eotech_mp");
	self AddOption("M240", 7, "M240 Heartbeat Sensor", ::GiveWeapons, "m240_heartbeat_mp");
	self AddOption("M240", 8, "M240 Thermal", ::GiveWeapons, "m240_thermal_mp");
	self AddOption("M240", 9, "M240 Extended Mags", ::GiveWeapons, "m240_xmags_mp");
	
	self.BackMenu["Sniper Rifles"] = "Primary Menu";
	self AddOption("Sniper Rifles", 0, "Intervention", ::NewMenu, "Intervention");
	self AddOption("Sniper Rifles", 1, "Barrett .50cal", ::NewMenu, "Barrett .50cal");
	self AddOption("Sniper Rifles", 2, "WA2000", ::NewMenu, "WA2000");
	self AddOption("Sniper Rifles", 3, "M21 EBR", ::NewMenu, "M21 EBR");

	self.BackMenu["Intervention"] = "Sniper Rifles";
	self AddOption("Intervention", 0, "Intervention", ::GiveWeapons, "cheytac_mp");
	self AddOption("Intervention", 1, "Intervention Silencer", ::GiveWeapons, "cheytac_silencer_mp");
	self AddOption("Intervention", 2, "Intervention ACOG Scope", ::GiveWeapons, "cheytac_acog_mp");
	self AddOption("Intervention", 3, "Intervention FMJ", ::GiveWeapons, "cheytac_fmj_mp");
	self AddOption("Intervention", 4, "Intervention Heartbeat Sensor", ::GiveWeapons, "cheytac_heartbeat_mp");
	self AddOption("Intervention", 5, "Intervention Thermal", ::GiveWeapons, "cheytac_thermal_mp");
	self AddOption("Intervention", 6, "Intervention Extended Mags", ::GiveWeapons, "cheytac_xmags_mp");

	self.BackMenu["Barrett .50cal"] = "Sniper Rifles";
	self AddOption("Barrett .50cal", 0, "Barrett .50cal", ::GiveWeapons, "barrett_mp");
	self AddOption("Barrett .50cal", 1, "Barrett .50cal Silencer", ::GiveWeapons, "barrett_silencer_mp");
	self AddOption("Barrett .50cal", 2, "Barrett .50cal ACOG Scope", ::GiveWeapons, "barrett_acog_mp");
	self AddOption("Barrett .50cal", 3, "Barrett .50cal FMJ", ::GiveWeapons, "barrett_fmj_mp");
	self AddOption("Barrett .50cal", 4, "Barrett .50cal Heartbeat Sensor", ::GiveWeapons, "barrett_heartbeat_mp");
	self AddOption("Barrett .50cal", 5, "Barrett .50cal Thermal", ::GiveWeapons, "barrett_thermal_mp");
	self AddOption("Barrett .50cal", 6, "Barrett .50cal Extended Mags", ::GiveWeapons, "barrett_xmags_mp");

	self.BackMenu["WA2000"] = "Sniper Rifles";
	self AddOption("WA2000", 0, "WA2000", ::GiveWeapons, "wa2000_mp");
	self AddOption("WA2000", 1, "WA2000 Silencer", ::GiveWeapons, "wa2000_silencer_mp");
	self AddOption("WA2000", 2, "WA2000 ACOG Scope", ::GiveWeapons, "wa2000_acog_mp");
	self AddOption("WA2000", 3, "WA2000 FMJ", ::GiveWeapons, "wa2000_fmj_mp");
	self AddOption("WA2000", 4, "WA2000 Heartbeat Sensor", ::GiveWeapons, "wa2000_heartbeat_mp");
	self AddOption("WA2000", 5, "WA2000 Thermal", ::GiveWeapons, "wa2000_thermal_mp");
	self AddOption("WA2000", 6, "WA2000 Extended Mags", ::GiveWeapons, "wa2000_xmags_mp");

	self.BackMenu["M21 EBR"] = "Sniper Rifles";
	self AddOption("M21 EBR", 0, "M21 EBR", ::GiveWeapons, "m21_mp");
	self AddOption("M21 EBR", 1, "M21 EBR Silencer", ::GiveWeapons, "m21_silencer_mp");
	self AddOption("M21 EBR", 2, "M21 EBR ACOG Scope", ::GiveWeapons, "m21_acog_mp");
	self AddOption("M21 EBR", 3, "M21 EBR FMJ", ::GiveWeapons, "m21_fmj_mp");
	self AddOption("M21 EBR", 4, "M21 EBR Heartbeat Sensor", ::GiveWeapons, "m21_heartbeat_mp");
	self AddOption("M21 EBR", 5, "M21 EBR Thermal", ::GiveWeapons, "m21_thermal_mp");
	self AddOption("M21 EBR", 6, "M21 EBR Extended Mags", ::GiveWeapons, "m21_xmags_mp");

	self.BackMenu["Machine Pistols"] = "Secondary Menu";
	self AddOption("Machine Pistols", 0, "PP2000", ::NewMenu, "PP2000");
	self AddOption("Machine Pistols", 1, "G18", ::NewMenu, "G18");
	self AddOption("Machine Pistols", 2, "M93 Raffica", ::NewMenu, "M93 Raffica");
	self AddOption("Machine Pistols", 3, "TMP", ::NewMenu, "TMP");

	self.BackMenu["PP2000"] = "Machine Pistols";
	self AddOption("PP2000", 0, "PP2000", ::GiveWeapons, "pp2000_mp");
	self AddOption("PP2000", 1, "PP2000 Red Dot Sight", ::GiveWeapons, "pp2000_reflex_mp");
	self AddOption("PP2000", 2, "PP2000 Silencer", ::GiveWeapons, "pp2000_silencer_mp");
	self AddOption("PP2000", 3, "PP2000 FMJ", ::GiveWeapons, "pp2000_fmj_mp");
	self AddOption("PP2000", 4, "PP2000 Akimbo", ::GiveWeapons, "pp2000_akimbo_mp");
	self AddOption("PP2000", 5, "PP2000 Holographic Sight", ::GiveWeapons, "pp2000_eotech_mp");
	self AddOption("PP2000", 6, "PP2000 Extended Mags", ::GiveWeapons, "pp2000_xmags_mp");

	self.BackMenu["G18"] = "Machine Pistols";
	self AddOption("G18", 0, "G18", ::GiveWeapons, "glock_mp");
	self AddOption("G18", 1, "G18 Red Dot Sight", ::GiveWeapons, "glock_reflex_mp");
	self AddOption("G18", 2, "G18 Silencer", ::GiveWeapons, "glock_silencer_mp");
	self AddOption("G18", 3, "G18 FMJ", ::GiveWeapons, "glock_fmj_mp");
	self AddOption("G18", 4, "G18 Akimbo", ::GiveWeapons, "glock_akimbo_mp");
	self AddOption("G18", 5, "G18 Holographic", ::GiveWeapons, "glock_eotech_mp");
	self AddOption("G18", 6, "G18 Extended Mags", ::GiveWeapons, "glock_xmags_mp");

	self.BackMenu["M93 Raffica"] = "Machine Pistols";
	self AddOption("M93 Raffica", 0, "M93 Raffica", ::GiveWeapons, "beretta393_mp");
	self AddOption("M93 Raffica", 1, "M93 Raffica Red Dot Sight", ::GiveWeapons, "beretta393_reflex_mp");
	self AddOption("M93 Raffica", 2, "M93 Raffica Silencer", ::GiveWeapons, "beretta393_silencer_mp");
	self AddOption("M93 Raffica", 3, "M93 Raffica FMJ", ::GiveWeapons, "beretta393_fmj_mp");
	self AddOption("M93 Raffica", 4, "M93 Raffica Akimbo", ::GiveWeapons, "beretta393_akimbo_mp");
	self AddOption("M93 Raffica", 5, "M93 Raffica Holographic", ::GiveWeapons, "beretta393_eotech_mp");
	self AddOption("M93 Raffica", 6, "M93 Raffica Extended Mags", ::GiveWeapons, "beretta393_xmags_mp");

	self.BackMenu["TMP"] = "Machine Pistols";
	self AddOption("TMP", 0, "TMP", ::GiveWeapons, "tmp_mp");
	self AddOption("TMP", 1, "TMP Red Dot Sight", ::GiveWeapons, "tmp_reflex_mp");
	self AddOption("TMP", 2, "TMP Silencer", ::GiveWeapons, "tmp_silencer_mp");
	self AddOption("TMP", 3, "TMP FMJ", ::GiveWeapons, "tmp_fmj_mp");
	self AddOption("TMP", 4, "TMP Akimbo", ::GiveWeapons, "tmp_akimbo_mp");
	self AddOption("TMP", 5, "TMP Holographic", ::GiveWeapons, "tmp_eotech_mp");
	self AddOption("TMP", 6, "TMP Extended Mags", ::GiveWeapons, "tmp_xmags_mp");
	
	self.BackMenu["Shotguns"] = "Secondary Menu";
	self AddOption("Shotguns", 0, "SPAS-12", ::NewMenu, "SPAS-12");
	self AddOption("Shotguns", 1, "AA-12", ::NewMenu, "AA-12");
	self AddOption("Shotguns", 2, "Striker", ::NewMenu, "Striker");
	self AddOption("Shotguns", 3, "Ranger", ::NewMenu, "Ranger");
	self AddOption("Shotguns", 4, "M1014", ::NewMenu, "M1014");
	self AddOption("Shotguns", 5, "Model 1887", ::NewMenu, "Model 1887");

	self.BackMenu["SPAS-12"] = "Shotguns";
	self AddOption("SPAS-12", 0, "SPAS-12", ::GiveWeapons, "spas12_mp");
	self AddOption("SPAS-12", 1, "SPAS-12 Red Dot Sight", ::GiveWeapons, "spas12_reflex_mp");
	self AddOption("SPAS-12", 2, "SPAS-12 Silencer", ::GiveWeapons, "spas12_silencer_mp");
	self AddOption("SPAS-12", 3, "SPAS-12 Grip", ::GiveWeapons, "spas12_grip_mp");
	self AddOption("SPAS-12", 4, "SPAS-12 FMJ", ::GiveWeapons, "spas12_fmj_mp");
	self AddOption("SPAS-12", 5, "SPAS-12 Holographic Sight", ::GiveWeapons, "spas12_eotech_mp");
	self AddOption("SPAS-12", 6, "SPAS-12 Extended Mags", ::GiveWeapons, "spas12_xmags_mp");

	self.BackMenu["AA-12"] = "Shotguns";
	self AddOption("AA-12", 0, "AA-12", ::GiveWeapons, "aa12_mp");
	self AddOption("AA-12", 1, "AA-12 Red Dot Sight", ::GiveWeapons, "aa12_reflex_mp");
	self AddOption("AA-12", 2, "AA-12 Silencer", ::GiveWeapons, "aa12_silencer_mp");
	self AddOption("AA-12", 3, "AA-12 Grip", ::GiveWeapons, "aa12_grip_mp");
	self AddOption("AA-12", 4, "AA-12 FMJ", ::GiveWeapons, "aa12_fmj_mp");
	self AddOption("AA-12", 5, "AA-12 Holographic Sight", ::GiveWeapons, "aa12_eotech_mp");
	self AddOption("AA-12", 6, "AA-12 Extended Mags", ::GiveWeapons, "aa12_xmags_mp");

	self.BackMenu["Striker"] = "Shotguns";
	self AddOption("Striker", 0, "Striker", ::GiveWeapons, "striker_mp");
	self AddOption("Striker", 1, "Striker Red Dot Sight", ::GiveWeapons, "striker_reflex_mp");
	self AddOption("Striker", 2, "Striker Silencer", ::GiveWeapons, "striker_silencer_mp");
	self AddOption("Striker", 3, "Striker Grip", ::GiveWeapons, "striker_grip_mp");
	self AddOption("Striker", 4, "Striker FMJ", ::GiveWeapons, "striker_fmj_mp");
	self AddOption("Striker", 5, "Striker Holographic Sight", ::GiveWeapons, "striker_eotech_mp");
	self AddOption("Striker", 6, "Striker Extended Mags", ::GiveWeapons, "striker_xmags_mp");

	self.BackMenu["Ranger"] = "Shotguns";
	self AddOption("Ranger", 0, "Ranger", ::GiveWeapons, "ranger_mp");
	self AddOption("Ranger", 1, "Ranger Akimbo", ::GiveWeapons, "ranger_akimbo_mp");
	self AddOption("Ranger", 2, "Ranger FMJ", ::GiveWeapons, "ranger_fmj_mp");

	self.BackMenu["M1014"] = "Shotguns";
	self AddOption("M1014", 0, "M1014", ::GiveWeapons, "m1014_mp");
	self AddOption("M1014", 1, "M1014 Red Dot Sight", ::GiveWeapons, "m1014_reflex_mp");
	self AddOption("M1014", 2, "M1014 Silencer", ::GiveWeapons, "m1014_silencer_mp");
	self AddOption("M1014", 3, "M1014 Grip", ::GiveWeapons, "m1014_grip_mp");
	self AddOption("M1014", 4, "M1014 FMJ", ::GiveWeapons, "m1014_fmj_mp");
	self AddOption("M1014", 5, "M1014 Holographic Sight", ::GiveWeapons, "m1014_eotech_mp");
	self AddOption("M1014", 6, "M1014 Extended Mags", ::GiveWeapons, "m1014_xmags_mp");

	self.BackMenu["Model 1887"] = "Shotguns";
	self AddOption("Model 1887", 0, "Model 1887", ::GiveWeapons, "model1887_mp");
	self AddOption("Model 1887", 1, "Model 1887 Akimbo", ::GiveWeapons, "model1887_akimbo_mp");
	self AddOption("Model 1887", 2, "Model 1887 FMJ", ::GiveWeapons, "model1887_fmj_mp");
	
	self.BackMenu["Handguns"] = "Secondary Menu";
	self AddOption("Handguns", 0, "USP .45", ::NewMenu, "USP .45");
	self AddOption("Handguns", 1, "44 Magnum", ::NewMenu, "44 Magnum");
	self AddOption("Handguns", 2, "M9", ::NewMenu, "M9");
	self AddOption("Handguns", 3, "Desert Eagle", ::NewMenu, "Desert Eagle");

	self.BackMenu["USP .45"] = "Handguns";
	self AddOption("USP .45", 0, "USP", ::GiveWeapons, "usp_mp");
	self AddOption("USP .45", 1, "USP FMJ", ::GiveWeapons, "usp_fmj_mp");
	self AddOption("USP .45", 2, "USP Silencer", ::GiveWeapons, "usp_silencer_mp");
	self AddOption("USP .45", 3, "USP Akimbo", ::GiveWeapons, "usp_akimbo_mp");
	self AddOption("USP .45", 4, "USP Tactical Knife", ::GiveWeapons, "usp_tactical_mp");
	self AddOption("USP .45", 5, "USP Extended Mags", ::GiveWeapons, "usp_xmags_mp");

	self.BackMenu["44 Magnum"] = "Handguns";
	self AddOption("44 Magnum", 0, "44 Magnum", ::GiveWeapons, "coltanaconda_mp");
	self AddOption("44 Magnum", 1, "44 Magnum FMJ", ::GiveWeapons, "coltanaconda_fmj_mp");
	self AddOption("44 Magnum", 2, "44 Magnum Akimbo", ::GiveWeapons, "coltanaconda_akimbo_mp");
	self AddOption("44 Magnum", 3, "44 Magnum Tactical Knife", ::GiveWeapons, "coltanaconda_tactical_mp");

	self.BackMenu["M9"] = "Handguns";
	self AddOption("M9", 0, "M9", ::GiveWeapons, "beretta_mp");
	self AddOption("M9", 1, "M9 FMJ", ::GiveWeapons, "beretta_fmj_mp");
	self AddOption("M9", 2, "M9 Silencer", ::GiveWeapons, "beretta_silencer_mp");
	self AddOption("M9", 3, "M9 Akimbo", ::GiveWeapons, "beretta_akimbo_mp");
	self AddOption("M9", 4, "M9 Tactical Knife", ::GiveWeapons, "beretta_tactical_mp");
	self AddOption("M9", 5, "M9 Extended Mags", ::GiveWeapons, "beretta_xmags_mp");

	self.BackMenu["Desert Eagle"] = "Handguns";
	self AddOption("Desert Eagle", 0, "Desert Eagle", ::GiveWeapons, "deserteagle_mp");
	self AddOption("Desert Eagle", 1, "Desert Eagle FMJ", ::GiveWeapons, "deserteagle_fmj_mp");
	self AddOption("Desert Eagle", 2, "Desert Eagle Akimbo", ::GiveWeapons, "deserteagle_akimbo_mp");
	self AddOption("Desert Eagle", 3, "Desert Eagle Tactical Knife", ::GiveWeapons, "deserteagle_tactical_mp");
	
	self.BackMenu["Launchers"] = "Secondary Menu";
	self AddOption("Launchers", 0, "AT4-HS", ::GiveWeapons, "at4_mp");
	self AddOption("Launchers", 1, "Thumper", ::GiveWeapons, "m79_mp");
	self AddOption("Launchers", 2, "Stinger", ::GiveWeapons, "stinger_mp");
	self AddOption("Launchers", 3, "Javelin", ::GiveWeapons, "javelin_mp");
	self AddOption("Launchers", 4, "RPG", ::GiveWeapons, "rpg_mp");
	
	self.BackMenu["Misc Weapons Menu"] = "Weapons Menu";
	self AddOption("Misc Weapons Menu", 0, "Riot Shield", ::GiveWeapons, "riotshield_mp");
	self AddOption("Misc Weapons Menu", 1, "Gold Desert Eagle", ::GiveWeapons, "deserteaglegold_mp");
	self AddOption("Misc Weapons Menu", 2, "Default Weapon", ::GiveWeapons, "defaultweapon_mp");
	self AddOption("Misc Weapons Menu", 3, "Glow Stick", ::lightsticktestwtf);

	self.BackMenu["DPAD Bind Menu"] = "Elevator Menu";
	self AddOption("DPAD Bind Menu", 0, "Elevator Bind [{+actionslot 1}]", ::elevatordpadbind1);
	self AddOption("DPAD Bind Menu", 1, "Elevator Bind [{+actionslot 2}]", ::elevatordpadbind2);
	self AddOption("DPAD Bind Menu", 2, "Elevator Bind [{+actionslot 3}]", ::elevatordpadbind3);
	self AddOption("DPAD Bind Menu", 3, "Elevator Bind [{+actionslot 4}]", ::elevatordpadbind4);
	self AddOption("DPAD Bind Menu", 4, "Unbind Elevator", ::unbindelebind);	
	
	self.BackMenu["Elevator Menu"] = "Binds & Extras Menu";
	self AddOption("Elevator Menu", 0, "DPAD Bind Menu", ::NewMenu, "DPAD Bind Menu");
    self AddOption("Elevator Menu", 1, "Terminal", ::NewMenu, "Terminal Eles");
    self AddOption("Elevator Menu", 2, "Highrise", ::NewMenu, "Highrise Eles");
    self AddOption("Elevator Menu", 3, "Derail", ::NewMenu, "Derail Eles");
    self AddOption("Elevator Menu", 4, "Karachi", ::NewMenu, "Karachi Eles");
    self AddOption("Elevator Menu", 5, "Quarry", ::NewMenu, "Quarry Eles");
    self AddOption("Elevator Menu", 6, "Storm", ::NewMenu, "Storm Eles");
	self AddOption("Elevator Menu", 7, "Crash", ::NewMenu, "Crash Eles");
	self AddOption("Elevator Menu", 8, "Favela", ::NewMenu, "Favela Eles");
	self AddOption("Elevator Menu", 9, "Afghan", ::NewMenu, "Afghan Eles");
	self AddOption("Elevator Menu", 10, "Sub Base", ::NewMenu, "Sub Base Eles");
	self AddOption("Elevator Menu", 11, "Trailer Park", ::NewMenu, "Trailer Park Eles");
	self AddOption("Elevator Menu", 12, "Salvage", ::NewMenu, "Salvage Eles");
	self AddOption("Elevator Menu", 13, "Jump Crouch Elevators", ::doelevate1);
	self AddOption("Elevator Menu", 14, "Find Elevator Menu", ::NewMenu, "Find Elevator Menu");

		self.BackMenu["Find Elevator Menu"] = "Elevator Menu";
	self AddOption("Find Elevator Menu", 0, "Move North", ::EleMoveNorth);
    self AddOption("Find Elevator Menu", 1, "Move South", ::EleMoveSouth);
    self AddOption("Find Elevator Menu", 2, "Move East", ::EleMoveEast);
    self AddOption("Find Elevator Menu", 3, "Move West", ::EleMoveWest);
    self AddOption("Find Elevator Menu", 4, "Print Elevator Coordinates", ::printElevCoords);	

    self.BackMenu["Terminal Eles"] = "Elevator Menu";
    self AddOption("Terminal Eles", 0, "Plane Entrance", ::terminalele1); 
    self AddOption("Terminal Eles", 1, "Plane Entrance [Main Ele]", ::terminalele2); 
    self AddOption("Terminal Eles", 2, "Luggage Ele", ::terminalele3); 
    self AddOption("Terminal Eles", 3, "Luggage [Main Ele]", ::terminalele5); 
    self AddOption("Terminal Eles", 4, "Ladder Ele", ::terminalele4); 
	self AddOption("Terminal Eles", 5, "Hallway Ele", ::terminalele6); 
	self AddOption("Terminal Eles", 6, "Jump Ele Ele", ::terminalele7);
	self AddOption("Terminal Eles", 7, "Part 2 of Jump Ele", ::terminalele8);

    self.BackMenu["Highrise Eles"] = "Elevator Menu";
    self AddOption("Highrise Eles", 0, "Main Ele", ::highriseele1); 

    self.BackMenu["Derail Eles"] = "Elevator Menu";
    self AddOption("Derail Eles", 0, "Main Ele", ::derailele1); 
    self AddOption("Derail Eles", 1, "Water Tower Ele", ::derailele2); 

    self.BackMenu["Karachi Eles"] = "Elevator Menu";
    self AddOption("Karachi Eles", 0, "Spawn Ele", ::karachiele1); 
    self AddOption("Karachi Eles", 1, "Clocktower Ele", ::karachiele2);
    self AddOption("Karachi Eles", 2, "Chicken Ele", ::karachiele3);

    self.BackMenu["Quarry Eles"] = "Elevator Menu";
    self AddOption("Quarry Eles", 0, "Main Ladder Ele", ::quarryele1);

    self.BackMenu["Storm Eles"] = "Elevator Menu";
    self AddOption("Storm Eles", 0, "Ele", ::stormele1);
	
	self.BackMenu["Crash Eles"] = "Elevator Menu";
    self AddOption("Crash Eles", 0, "Ele", ::crashele1);
	
	self.BackMenu["Favela Eles"] = "Elevator Menu";
    self AddOption("Favela Eles", 0, "Ele", ::favelaele1);
	
	self.BackMenu["Afghan Eles"] = "Elevator Menu";
    self AddOption("Afghan Eles", 0, "Ele", ::afghanele1);
	
    self.BackMenu["Sub Base Eles"] = "Elevator Menu";
    self AddOption("Sub Base Eles", 0, "B Bomb Ele", ::subbaseele1); 
    self AddOption("Sub Base Eles", 1, "A Bomb Ele", ::subbaseele2); 
	
    self.BackMenu["Invasion Eles"] = "Elevator Menu";
    self AddOption("Invasion Eles", 0, "Main Ele", ::invasionele1); 
    self AddOption("Invasion Eles", 1, "Alt Ele", ::invasionele2); 
	
	self.BackMenu["Trailer Park Eles"] = "Elevator Menu";
    self AddOption("Trailer Park Eles", 0, "Ele", ::trailerparkele1);
	
    self.BackMenu["Salvage Eles"] = "Elevator Menu";
    self AddOption("Salvage Eles", 0, "Main Ele", ::salvageele1); 
    self AddOption("Salvage Eles", 1, "Alt Ele", ::salvageele2);
		
	self.BackMenu["Players Menu"] = "Main Menu";
	self endon("death");
	self endon("Closed");
	self endon("disconnect");
	for(;;)
	{
		self AddOption("Players Menu", 0, level.players[0].name, ::NewMenu, level.players[0].name);
		self AddOption("Players Menu", 1, level.players[1].name, ::NewMenu, level.players[1].name);
		self AddOption("Players Menu", 2, level.players[2].name, ::NewMenu, level.players[2].name);
		self AddOption("Players Menu", 3, level.players[3].name, ::NewMenu, level.players[3].name);
		self AddOption("Players Menu", 4, level.players[4].name, ::NewMenu, level.players[4].name);
		self AddOption("Players Menu", 5, level.players[5].name, ::NewMenu, level.players[5].name);
		self AddOption("Players Menu", 6, level.players[6].name, ::NewMenu, level.players[6].name);
		self AddOption("Players Menu", 7, level.players[7].name, ::NewMenu, level.players[7].name);
		self AddOption("Players Menu", 8, level.players[8].name, ::NewMenu, level.players[8].name);
		self AddOption("Players Menu", 9, level.players[9].name, ::NewMenu, level.players[9].name);
		self AddOption("Players Menu", 10, level.players[10].name, ::NewMenu, level.players[10].name);
		self AddOption("Players Menu", 11, level.players[11].name, ::NewMenu, level.players[11].name);
		self AddOption("Players Menu", 12, level.players[12].name, ::NewMenu, level.players[12].name);
		self AddOption("Players Menu", 13, level.players[13].name, ::NewMenu, level.players[13].name);
		self AddOption("Players Menu", 14, level.players[14].name, ::NewMenu, level.players[14].name);
		self AddOption("Players Menu", 15, level.players[15].name, ::NewMenu, level.players[15].name);
		self AddOption("Players Menu", 16, level.players[16].name, ::NewMenu, level.players[16].name);
		self AddOption("Players Menu", 17, level.players[17].name, ::NewMenu, level.players[17].name);
		
		for(i = 0;i < level.players.size;i++)
		{
			self.BackMenu[level.players[i].name] = "Players Menu";
			self AddOption(level.players[i].name, 0, "Save to Crosshairs", ::toCross, level.players[i]);
			self AddOption(level.players[i].name, 1, "Face Your Direction", ::BotsLook);
			self AddOption(level.players[i].name, 2, "Kick Player", ::kickPlayer, level.players[i]);
			self AddOption(level.players[i].name, 3, "Kill Player", ::killPlayer, level.players[i]);
			self AddOption(level.players[i].name, 4, "Bot Mantle [{+actionslot 1}]", ::forcemantletest1, level.players[i]);
			self AddOption(level.players[i].name, 5, "Bot Mantle [{+actionslot 2}]", ::forcemantletest2, level.players[i]);
			self AddOption(level.players[i].name, 6, "Bot Mantle [{+actionslot 3}]", ::forcemantletest3, level.players[i]);
			self AddOption(level.players[i].name, 7, "Bot Mantle [{+actionslot 4}]", ::forcemantletest4, level.players[i]);
			self AddOption(level.players[i].name, 8, "Disable Mantle Bind", ::forcemantletest5, level.players[i]);
			self AddOption(level.players[i].name, 9, "Bot North", ::botforward, level.players[i]);
			self AddOption(level.players[i].name, 10, "Bot South", ::botbackward, level.players[i]);
			self AddOption(level.players[i].name, 11, "Bot East", ::botleft, level.players[i]);
			self AddOption(level.players[i].name, 12, "Bot West", ::botright, level.players[i]);
			self AddOption(level.players[i].name, 13, "Give Riot Shield", ::riotbot, level.players[i]);
			self AddOption(level.players[i].name, 14, "+botknock", ::botKnock, level.players[i]);
		}
		wait 0.7;
	}
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//																																		//
//					///////////////			\\\\\\\\\\\\\		\\\\\        /////	  |||||||		///////////////						//
//					\\\\\\\\\\\\\\\      //////////////////		 \\\\\	    /////	  |||||||       \\\\\\\\\\\\\\\                     //
//					/////				 \\\\		   \\\\		  \\\\\    /////      |||||||       //////                              //
//					\\\\\\\\\\\\\\\		 ////		   ////		   \\\\\  /////       |||||||       \\\\\\                              //
//					///////////////      \\\\		   \\\\			\\\\\/////        |||||||       ///////////////                     //
//					\\\\\				 ////		   ////          \\\\\\\/         |||||||       \\\\\\\\\\\\\\\                     //
//					/////                \\\\		   \\\\          ///\\\\\         |||||||                //////                     //
//					\\\\\                ////		   ////         /////\\\\\        |||||||                \\\\\\                     //
//					/////				 \\\\\\\\\\\\\\\\\\        /////  \\\\\       |||||||       ///////////////                     //
//					\\\\\				    /////////////         /////    \\\\\      |||||||       \\\\\\\\\\\\\\\                     //
// 																																		//
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

monitorButtons( buttonIndex )
{
        self endon( "disconnect" );
 
        self notifyOnPlayerCommand( "action_made_" + self.buttonAction[buttonIndex], self.buttonAction[buttonIndex] );
        for( ;; )
        {
                self waittill( "action_made_" + self.buttonAction[buttonIndex] );
                self.buttonPressed[self.buttonAction[buttonIndex]] = true;
                waitframe();
                self.buttonPressed[self.buttonAction[buttonIndex]] = false;
        }
}

AddOption(Menu, Option, Text, Func, Arg)
{
	self.Assuming[Menu][Option] = Text;
	self.AssumingFunc[Menu][Option] = Func;
	self.AssumingArg[Menu][Option] = Arg;
}
NewMenu(Menu)
{
	self.CurrentMenu = Menu;
	self.CurrentOpt = 0;
	self.MenuText Destroy();
	for(i = 0;i < 32;i++)
	{
		self.MenuText[i] Destroy();
	}
	self.Title setText(self.CurrentMenu);
	for(i = 0;i < self.Assuming[self.CurrentMenu].size;i++)
	{
		self.MenuText[i] = createFontString("DEFAULT", 1.2);
		self.MenuText[i] setPoint("LEFT", "CENTER", 170, -145 + i * 14);
		self.MenuText[i] setText(self.Assuming[self.CurrentMenu][i]);
		self.MenuText[i].alpha = 0;
		self.MenuText[i] FadeOverTime(0.1);
		self.MenuText[i].alpha = 1;
		self.MenuText[i].archived = self.NotStealth;
	}
	self thread UpdateScroller();
	self thread UpdateScroller();
	self thread UpdateScroller();
}

_CloseMenu()
{
	self.CurrentMenu = "Closed";
	self.MenuText Destroy();
	self iprintln(" ");
	self iprintln(" ");
	self iprintln(" ");
	self iprintln(" ");
	self iprintln(" ");
	self iprintln(" ");
	self iprintln(" ");
	self notify("stopMusic");
	self notify("Closed");
	self thread closeMenuLag();
	self thread BuildMenus();
	self.MenuText Destroy();
	self.MenuOpen = false;
	self.SupremacyBG Destroy();
	self.SupremacySC Destroy();
	self.SupremacyLine Destroy();
	self.SupremacyLine2 Destroy();
	self.Title Destroy();
	self.Title1 Destroy();
	self.Title3 Destroy();
	self.foxislogo Destroy();
	self.foxislogo1 Destroy();
	self.MenuText Destroy();
	self.coordtext Destroy();
	for(i = 0;i < 40;i++)
	{
		self.MenuText[i] Destroy();
		self.MenuText Destroy();
	}
	wait .2;
	self.MenuText[i] Destroy();
	self.SupremacyBG Destroy();
	self.SupremacySC Destroy();
	self.SupremacyLine Destroy();
	self.SupremacyLine2 Destroy();
	self.Title Destroy();
	self.Title1 Destroy();
	self.Title3 Destroy();
	self.foxislogo Destroy();
	self.foxislogo1 Destroy();
	self.coordtext Destroy();
	//self playLocalSound( "foly_onemanarmy_bag3_plr" );	
}

menumusic()
{
	//self playsoundtoplayer("foly_onemanarmy_bag3_plr", self);
	
}



_OpenMenu()
{
	self.MenuText Destroy();
	wait .05;
	self thread openMenuLag();
	setSlowMotion( 25, 1, 0.01 );
	setDvar ("cg_drawgun", 1);
	self thread menumusic();
	self.CurrentMenu = "Main Menu";
	self.CurrentOpt = 0;
	self.MenuOpen = true;
	if(self GetStance() == "crouch")
	{
	self.iscrouching123 = true;
	}
	if(self GetStance() == "stand")
	{
	self.iscrouching123 = false;
	}
	if(self GetStance() == "prone")
	{
	self.iscrouching123 = false;
	}
	wait .001;
	if(self.iscrouching123 == true)
	{
	}
	else if(self.iscrouching123 == false)
	{
	self unlink();
	}
	//self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 1000, (0, 0, 0), 0.8, -1 );
	//self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (0, 1, 1), 1, 0 );
	//self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, 0, "white", 2, 1000, (0, 1, 1), 1, 0 );
	
if (self.purp == 1)
{

	// all color shit
	self.SupremacyBG.color=(0.4980392156862745,1,0.8313725490196078);
	self.SupremacySC.color=(0.4980392156862745,1,0.8313725490196078);
	self.SupremacyLine.color=(0.4980392156862745,1,0.8313725490196078);
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 0.8, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (0.7, 0, 1), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (0.7, 0, 1), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (0.7, 0, 1), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (0.7, 0, 1);
	self.Title1.glowColor = (0.7, 0, 1);
	self.Title3.Color = (0.7, 0, 1);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (0.7, 0, 1), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
	
}
if (self.red == 1)
{
	// all color shit
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 0.8, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (1, 0, 0), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (1, 0, 0), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (1, 0, 0), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (1, 0, 0);
	self.Title1.glowColor = (1, 0, 0);
	self.Title3.Color = (1, 0, 0);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (1, 0, 0), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
		
}
if (self.white == 1)
{
	// all color shit
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 0.8, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (1, 1, 1), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (1, 1, 1), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (1, 1, 1), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (1, 1, 1);
	self.Title1.glowColor = (1, 1, 1);
	self.Title3.Color = (1, 1, 1);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (1, 1, 1), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
}
if (self.org == 1)
{

	// all color shit
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 0.8, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (1, 0.4, 0), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (1, 0.4, 0), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (1, 0.4, 0), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (1, 0.4, 0);
	self.Title1.glowColor = (1, 0.4, 0);
	self.Title3.Color = (1, 0.4, 0);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (1, 0.4, 0), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
		
}
if (self.green == 1)
{

	// all color shit
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 0.8, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (0, 1, 0), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (0, 1, 0), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (0, 1, 0), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (0, 1, 0);
	self.Title1.glowColor = (0, 1, 0);
	self.Title3.Color = (0, 1, 0);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (0, 1, 0), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
}
if (self.pink == 1)
{

	// all color shit
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 1, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (1, 0.4, 0.7), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (1, 0.4, 0.7), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (1, 0.4, 0.7), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (1, 0.4, 0.7);
	self.Title1.glowColor = (1, 0.4, 0.7);
	self.Title3.Color = (1, 0.4, 0.7);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (1, 0.4, 0.7), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
		
}
if (self.yel == 1)
{

	// all color shit
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 0.8, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (1, 1, 0), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (1, 1, 0), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (1, 1, 0), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (1, 1, 0);
	self.Title1.glowColor = (1, 1, 0);
	self.Title3.Color = (1, 1, 0);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (1, 1, 0), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
			
}
if (self.blu == 1)
{
	// all color shit
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 0.8, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (0.3, 0, 1), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (0.3, 0, 1), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (0.3, 0, 1), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (0.3, 0, 1);
	self.Title1.glowColor = (0.3, 0, 1);
	self.Title3.Color = (0.3, 0, 1);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (0.3, 0, 1), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
	
}
if (self.def == 1)
{

	// all color shit
	self.SupremacyBG.color=(0.4980392156862745,1,0.8313725490196078);
	self.SupremacySC.color=(0.4980392156862745,1,0.8313725490196078);
	self.SupremacyLine.color=(0.4980392156862745,1,0.8313725490196078);
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 0.8, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (0.5, 0, 1), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (0.5, 0, 1), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (0.5, 0, 1), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (0.5, 0, 1);
	self.Title1.glowColor = (0.5, 0, 1);
	self.Title3.Color = (0.5, 0, 1);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (0.5, 0, 1), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
	
}
if (self.cya == 1)
{
	// all color shit
	self.SupremacyBG fadeovertime(.3);
	self.SupremacySC fadeovertime(.3);
	self.SupremacyLine fadeovertime(.3);
	self.Title fadeovertime(.3);
	self.Title1 fadeovertime(.3);
	self.Title3 fadeovertime(.3);
	self.SupremacyBG = self createRectangle( "LEFT", "CENTER", 160, -80, "white", 300, 380, (0, 0, 0), 0.8, -1 );
	self.SupremacySC = self createRectangle( "LEFT", "CENTER", 160, 0, "white", 300, 14, (0, 1, 1), 1, 0 );
	self.SupremacyLine = self createRectangle( "CENTER", "CENTER", 160, -80, "white", 2, 380, (0, 1, 1), 1, 0 );
	self.SupremacyLine2 = self createRectangle( "CENTER", "CENTER", 348.8, 109.5, "white", 380, 2, (0, 1, 1), 1, 0 );
	self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	//self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 322, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	//self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 407.5, 102);
	self.Title3 setText("By Foxis");
	//self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;
	self.Title.glowColor = (0, 1, 1);
	self.Title1.glowColor = (0, 1, 1);
	self.Title3.Color = (0, 1, 1);
	self.foxislogo = self createRectangle( "LEFT", "CENTER", 195, -203, "cardtitle_blackcat", 200, 50, (12, 12, 12), 1, 1 );
	self.foxislogo1 = self createRectangle( "LEFT", "CENTER", 193, -203.45, "cardtitle_blackcat", 204, 56, (0, 1, 1), .5, 0 );
	self.foxislogo1.glowColor = (0, 0, 0);
	self.foxislogo1.Color = (0, 0, 0);
}
	/*self.Title = createFontString("DEFAULT", 1.4);
	self.Title setPoint("LEFT", "CENTER", 170, -170);
	self.Title setText(self.CurrentMenu);
	self.Title.glowAlpha = 1;
	self.Title.glowColor = (0, 1, 1);
	self.Title.archived = self.NotStealth;
	self.Title1 = createFontString("DEFAULT", 2);
	self.Title1 setPoint("CENTER", "CENTER", 290, -200);
	self.Title1 setText("Serpentine");
	self.Title1.glowAlpha = 1;
	self.Title1.glowColor = (0, 1, 1);
	self.Title1.archived = self.NotStealth;
	self thread BuildMenus();
	self.Title3 = createFontString("DEFAULT", 1);
	self.Title3 setPoint("CENTER", "CENTER", 290, -186);
	self.Title3 setText("By Foxis");
	self.Title3.Color = (0, 1, 1);
	self.Title3.archived = self.NotStealth;*/
	for(i = 0;i < self.Assuming[self.CurrentMenu].size;i++)
	{
		self.MenuText[i] = createFontString("DEFAULT", 1.2);
		self.MenuText[i] setPoint("LEFT", "CENTER", 170, -145 + i * 14);
		self.MenuText[i] setText(self.Assuming[self.CurrentMenu][i]);
		self.MenuText[i].alpha = 0;
		self.MenuText[i] FadeOverTime(0.1);
		self.MenuText[i].alpha = 1;
		self.MenuText[i].archived = self.NotStealth;
	}
	self thread UpdateScroller();
	self thread UpdateScroller();
	self thread UpdateScroller();
}


//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//																																		//
//					///////////////			\\\\\\\\\\\\\		\\\\\        /////	  |||||||		///////////////						//
//					\\\\\\\\\\\\\\\      //////////////////		 \\\\\	    /////	  |||||||       \\\\\\\\\\\\\\\                     //
//					/////				 \\\\		   \\\\		  \\\\\    /////      |||||||       //////                              //
//					\\\\\\\\\\\\\\\		 ////		   ////		   \\\\\  /////       |||||||       \\\\\\                              //
//					///////////////      \\\\		   \\\\			\\\\\/////        |||||||       ///////////////                     //
//					\\\\\				 ////		   ////          \\\\\\\/         |||||||       \\\\\\\\\\\\\\\                     //
//					/////                \\\\		   \\\\          ///\\\\\         |||||||                //////                     //
//					\\\\\                ////		   ////         /////\\\\\        |||||||                \\\\\\                     //
//					/////				 \\\\\\\\\\\\\\\\\\        /////  \\\\\       |||||||       ///////////////                     //
//					\\\\\				    /////////////         /////    \\\\\      |||||||       \\\\\\\\\\\\\\\                     //
// 																																		//
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

gravitytextinmenu()
{
	for(;;)
	{
	if(self.CurrentMenu == "Gravity Menu")
	{
	self.gravtext = createFontString("DEFAULT", 1.1);
	self.gravtext setPoint("CENTER", "CENTER", 330, -40);
	self.gravtext setText("Gravity Level: " + self.gravitysay + " ");
	self.gravtext.archived = self.NotStealth;
	self notifyOnPlayerCommand("getouttahere", "+melee");
    self waittill("getouttahere");
	self.gravtext Destroy();
	}
	else
	{
	
	}
	wait .2;
	}
}

lagtextinmenu()
{
	for(;;)
	{
	if(self.CurrentMenu == "Lag Menu")
	{
	self.lagtext = createFontString("DEFAULT", 1.1);
	self.lagtext setPoint("CENTER", "CENTER", 330, -40);
	self.lagtext setText("Lag: " + self.lagsay + " ");
	self.lagtext.archived = self.NotStealth;
	self notifyOnPlayerCommand("getouttahere1", "+melee");
    self waittill("getouttahere1");
	self.lagtext Destroy();
	}
	else
	{
	
	}
	wait .2;
	}
}

velotextinmenu()
{
	for(;;)
	{
	if(isSubStr(self.CurrentMenu, "Velo"))
	{
	self.velotext = createFontString("DEFAULT", 1.1);
	self.velotext setPoint("CENTER", "CENTER", 330, -40);
	self.velotext setText("Velocity: " + self.FoxisVelocity + " ");
	self.velotext.archived = self.NotStealth;
	self notifyOnPlayerCommand("getouttahere4", "+melee");
    self waittill("getouttahere4");
	self.velotext Destroy();
	}
	else
	{

	}
	waitframe();
	}
}

coordinatetextinmenu()
{
	for(;;)
	{
	if(self.CurrentMenu != "Closed")
	{
	self.newCoords = self.origin;
	setDvar("cg_hudproneY", self.newCoords[0]);
	self.coord1 = getDvarInt("cg_hudproneY");
	waitframe();
	setDvar("cg_hudproneY", self.newCoords[1]);
	self.coord2 = getDvarInt("cg_hudproneY");
	waitframe();
	setDvar("cg_hudproneY", self.newCoords[2]);
	self.coord3 = getDvarInt("cg_hudproneY");
	waitframe();
	self.coordtext = createFontString("DEFAULT", 1.1);
	self.coordtext setPoint("CENTER", "CENTER", 230, 102);
	self.coordtext setText("Coordinates: " + self.coord1 + ", " + self.coord2 + ", " + self.coord3 + " ");
	self.coordtext.archived = self.NotStealth;
	self notifyOnPlayerCommand("getouttahere112", "+melee");
    self waittill("getouttahere112");
	self.coordtext Destroy();
	}
	else
	{
	
	}
	wait .05;
	}
}

anglestextinmenu()
{
	for(;;)
	{
	if(self.CurrentMenu != "Closed")
	{
	//self.foxangles = self getPlayerAngles();
	//self.angletext = createFontString("DEFAULT", 1.1);
	//self.angletext setPoint("CENTER", "CENTER", 333, 64);
	//self.angletext setText("Angles: " + self.foxangles + " ");
	//self.angletext.archived = self.NotStealth;
	//self notifyOnPlayerCommand("getouttahere112", "+melee");
    //self waittill("getouttahere112");
	//self.angletext Destroy();
	}
	else
	{
	
	}
	wait .1;
	}
}

coordinatesubmenutextinmenu()
{
	for(;;)
	{
	if(isSubStr(self.CurrentMenu, "Position"))
	{
	waitframe();
	self.coordtext1 Destroy();
	self.coordtext1 = createFontString("DEFAULT", 1.1);
	self.coordtext1 setPoint("CENTER", "CENTER", 330, -40);
	self.coordtext1 setText("Custom Coordinates: " + self.customCoords + " ");
	self.coordtext1.archived = self.NotStealth;
	}
	else if(isSubStr(self.CurrentMenu, "Host"))
	{
	self.coordtext1 Destroy();
	}
	wait .1;
	}
}

openMenuLag()
{
waitframe();
setDvar("sv_padPackets", 0);
}

closeMenuLag(lagmenu)
{
waitframe();
setDvar("sv_padPackets", self.pers["lagmenu"]);
}

UpdateScroller()
{
	self thread BuildMenus();
	self playLocalSound( "CHOICE_FOCUS_SOUND" );
	for(i = 0;i < self.Assuming[self.CurrentMenu].size;i++)
	{
		if(i == self.CurrentOpt)
		{
			self.SupremacySC.y = self.MenuText[i].y;
		}
		else
		{
			self.MenuText[i].Color = (1, 1, 1);
			self.MenuText[i].glowAlpha = 0;
		}
	}
}

disablemenu123()
{
self notify ("foxisend");
wait .1;
self thread _CloseMenu();
}

ButtonMonitoring()
{
	self endon("death");
	self endon("Taken");
	self endon("foxisend");
	self endon("disconnect");
	for(;;)
	{
	if(self.disablemenu123 == true)
	{
	continue;
	}
	if(self AdsButtonPressed() && self isButtonPressed("+actionslot 2") && self.MenuOpen == false)
	{
	self thread _OpenMenu();
	}
	else if(self isButtonPressed("+melee") && self.MenuOpen == true)
	{
	if(self.CurrentMenu == "Main Menu")
	{
	self thread _CloseMenu();
	}
	else if(self.CurrentMenu == "Closed")
	{
	
	}
	else
	{
	self thread NewMenu(self.BackMenu[self.CurrentMenu]);
	
	}
	}
	else if(self isButtonPressed("+actionslot 1") && self.MenuOpen == true)
	{
	self.CurrentOpt --;
	if(self.CurrentOpt < 0)
			{
				self.CurrentOpt = self.Assuming[self.CurrentMenu].size - 1;
			}
			self thread UpdateScroller();
		}
		else if(self isButtonPressed("+actionslot 2") && self.MenuOpen == true)
		{
			self.CurrentOpt++;
			if(self.CurrentOpt > self.Assuming[self.CurrentMenu].size - 1)
			{
				self.CurrentOpt = 0;
			}
			self thread UpdateScroller();
		}
		else if((self isButtonPressed("+go") && self.MenuOpen == true) || (self isButtonPressed("+reload") && self.MenuOpen == true) || (self isButtonPressed("+usereload") && self.MenuOpen == true))
		{
			if(isDefined(self.AssumingArg))
			{
				self thread [[self.AssumingFunc[self.CurrentMenu][self.CurrentOpt]]](self.AssumingArg[self.CurrentMenu][self.CurrentOpt]);
			}
			else
			{
				self thread [[self.AssumingFunc[self.CurrentMenu][self.CurrentOpt]]]();
			}
		}
		wait 0.001;
	}
}
createRectangle( align, relative, x, y, shader, width, height, color, alpha, sort )
{
        barElemBG = newClientHudElem( self );
        barElemBG.elemType = "bar";
        if ( !level.splitScreen )
        {
                barElemBG.x = -2;
                barElemBG.y = -2;
        }
        barElemBG.width = width;
        barElemBG.height = height;
        barElemBG.align = align;
        barElemBG.relative = relative;
        barElemBG.xOffset = 0;
        barElemBG.yOffset = 0;
        barElemBG.children = [];
        barElemBG.sort = sort;
        barElemBG.color = color;
        barElemBG.alpha = alpha;
		barElemBG.archived = self.NotStealth;
        barElemBG setParent( level.uiParent );
        barElemBG setShader( shader, width , height );
        barElemBG.hidden = false;
        barElemBG setPoint(align,relative,x,y);
        return barElemBG;
}

cycletheme()
{
	if (self.def == 1)
	{
		self.purp = 1;
		self.def = 0;
		self iprintln("^1Theme Color is now: Purple, please close the menu and re-open.");
	}
	else if (self.purp == 1)
	{
		self.purp = 0;
		self.red = 1;
		self iprintln("^1Theme Color is now: Red, please close the menu and re-open.");
	}
	else if (self.red == 1)
	{
		self.red = 0;
		self.white = 1;
		self iprintln("^1Theme Color is now: White, please close the menu and re-open.");
	}
	else if (self.white == 1)
	{
		self.white = 0;
		self.org = 1;
		self iprintln("^1Theme Color is now: Orange, please close the menu and re-open.");
	}
	else if (self.org == 1)
	{
		self.org = 0;
		self.green = 1;
		self iprintln("^1Theme Color is now: Green, please close the menu and re-open.");
	}
	else if (self.green == 1)
	{
		self.green = 0;
		self.pink = 1;
		self iprintln("^1Theme Color is now: Pink, please close the menu and re-open.");
	}
	else if (self.pink == 1)
	{
		self.pink = 0;
		self.yel = 1;
		self iprintln("^1Theme Color is now: Yellow, please close the menu and re-open.");
	}
	else if (self.yel == 1)
	{
		self.yel = 0;
		self.blu = 1;
		self iprintln("^1Theme Color is now: Blue, please close the menu and re-open.");
	}
	else if (self.blu == 1)
	{
		self.blu = 0;
		self.cya = 1;
		self iprintln("^1Theme Color is now: Default, please close the menu and re-open.");
	}
	else if (self.cya == 1)
	{
		self.cya = 0;
		self.def = 1;
		self iprintln("^1Theme Color is now: Cyan, please close the menu and re-open.");
	}
}
defT()
{
	self.purp = 0;
	self.red = 0;
	self.green = 0;
	self.pink = 0;
	self.white = 0;
	self.org = 0;
	self.blu = 0;
	self.yel = 0;
	self.cya = 0;
	self.def = 1;
	setDvar("hud_fade_stance", 1);
	wait 0.1;
	self thread _CloseMenu();
	wait 0.4;
	self thread _OpenMenu();
}
purpT()
{
	self.red = 0;
	self.green = 0;
	self.pink = 0;
	self.white = 0;
	self.org = 0;
	self.blu = 0;
	self.yel = 0;
	self.cya = 0;
	self.def = 0;
	self.purp = 1;
	setDvar("hud_fade_stance", 2);
	wait 0.1;
	self thread _CloseMenu();
	wait 0.4;
	self thread _OpenMenu();

	wait 0.5;
}
redT()
{
	self.purp = 0;
	self.green = 0;
	self.pink = 0;
	self.white = 0;
	self.org = 0;
	self.blu = 0;
	self.yel = 0;
	self.cya = 0;
	self.def = 0;
	self.red = 1;
	setDvar("hud_fade_stance", 10);
	wait 0.1;
	self thread _CloseMenu();
	wait 0.1;
	self thread _OpenMenu();
	wait 0.5;
}
whiteT()
{
	self.purp = 0;
	self.green = 0;
	self.pink = 0;
	self.org = 0;
	self.blu = 0;
	self.yel = 0;
	self.cya = 0;
	self.def = 0;
	self.red = 0;
	self.white = 1;
	setDvar("hud_fade_stance", 3);
	wait 0.1;
	self thread _CloseMenu();
	wait 0.4;
	self thread _OpenMenu();
	wait 0.5;
}
orgT()
{
	self.purp = 0;
	self.green = 0;
	self.pink = 0;
	self.blu = 0;
	self.yel = 0;
	self.cya = 0;
	self.def = 0;
	self.red = 0;
	self.white = 0;
	self.org = 1;
	wait 0.1;
	setDvar("hud_fade_stance", 4);
	self thread _CloseMenu();
	wait 0.4;
	self thread _OpenMenu();
	
	wait 0.5;
}
greenT()
{
	self.purp = 0;
	self.pink = 0;
	self.blu = 0;
	self.yel = 0;
	self.cya = 0;
	self.def = 0;
	self.red = 0;
	self.white = 0;
	self.org = 0;
	self.green = 1;
	setDvar("hud_fade_stance", 5);
	wait 0.1;
	self thread _CloseMenu();
	wait 0.1;
	self thread _OpenMenu();
	
	wait 0.5;
}
pinkT()
{
	self.purp = 0;
	self.blu = 0;
	self.yel = 0;
	self.cya = 0;
	self.def = 0;
	self.red = 0;
	self.white = 0;
	self.org = 0;
	self.green = 0;
	self.pink = 1;
	wait 0.1;
	setDvar("hud_fade_stance", 6);
	self thread _CloseMenu();
	wait 0.4;
	self thread _OpenMenu();
	
	wait 0.5;
}
yelT()
{
	self.purp = 0;
	self.blu = 0;
	self.def = 0;
	self.red = 0;
	self.white = 0;
	self.org = 0;
	self.green = 0;
	self.pink = 0;
	self.cya = 0;
	self.yel = 1;
	wait 0.1;
	self thread _CloseMenu();
	wait 0.4;
	setDvar("hud_fade_stance", 7);
	self thread _OpenMenu();
	wait 0.5;
	
}
bluT()
{
	self.purp = 0;
	self.def = 0;
	self.red = 0;
	self.white = 0;
	self.org = 0;
	self.green = 0;
	self.pink = 0;
	self.yel = 0;
	self.cya = 0;
	self.blu = 1;
	setDvar("hud_fade_stance", 8);
	wait 0.1;
	self thread _CloseMenu();
	wait 0.4;
	self thread _OpenMenu();
	wait 0.5;
}
cyaT()
{
	self.purp = 0;
	self.def = 0;
	self.red = 0;
	self.white = 0;
	self.org = 0;
	self.green = 0;
	self.pink = 0;
	self.yel = 0;
	self.blu = 0;
	self.cya = 1;
	wait 0.1;
	setDvar("hud_fade_stance", 9);
	self thread _CloseMenu();
	wait 0.4;
	self thread _OpenMenu();
	wait 0.5;

	
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//																																		//
//					///////////////			\\\\\\\\\\\\\		\\\\\        /////	  |||||||		///////////////						//
//					\\\\\\\\\\\\\\\      //////////////////		 \\\\\	    /////	  |||||||       \\\\\\\\\\\\\\\                     //
//					/////				 \\\\		   \\\\		  \\\\\    /////      |||||||       //////                              //
//					\\\\\\\\\\\\\\\		 ////		   ////		   \\\\\  /////       |||||||       \\\\\\                              //
//					///////////////      \\\\		   \\\\			\\\\\/////        |||||||       ///////////////                     //
//					\\\\\				 ////		   ////          \\\\\\\/         |||||||       \\\\\\\\\\\\\\\                     //
//					/////                \\\\		   \\\\          ///\\\\\         |||||||                //////                     //
//					\\\\\                ////		   ////         /////\\\\\        |||||||                \\\\\\                     //
//					/////				 \\\\\\\\\\\\\\\\\\        /////  \\\\\       |||||||       ///////////////                     //
//					\\\\\				    /////////////         /////    \\\\\      |||||||       \\\\\\\\\\\\\\\                     //
// 																																		//
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


initButtons()
{
        self endon( "disconnect" );
 
        self.buttonAction = strTok( "+usereload|weapnext|+gostand|+melee|+actionslot 1|+actionslot 2|+actionslot 3|+actionslot 4|+frag|+smoke|+use|+attack|+speed_throw|+stance|+breathe_sprint|togglecrouch|+reload|+forward|+back|+moveup|+movedown|+moveleft|+moveright|+sprint", "|" );
        self.buttonPressed = [];
        for( i = 0; i < self.buttonAction.size; i++ )
        {
                self.buttonPressed[self.buttonAction[i]] = false;
                self thread monitorButtons( i );
        }
}



////////////////////////////////////////////////////////////////////////////////////////////////	
	/////UNUSED/////
	//self AddOption("Binds & Extras Menu", 17, "Cowboy", ::AMMOToggler);
	//self AddOption("Binds & Extras Menu", 18, "1-Handed Akimbo", ::akmboToggler);
	//self AddOption("Main Menu", 4, "Bot Menu", ::NewMenu, "Bot Menu");
	//self AddOption("Main Menu", 5, "Host Menu", ::NewMenu, "Host Menu");
	//self AddOption("Main Menu", 12, "Spawn Menu", ::NewMenu, "Spawn Menu");
	//self AddOption("Main Menu", 13, "Bolt Movement Menu", ::NewMenu, "Bolt Movement Menu 2");	
	//self AddOption("Main Menu", 9, "Visions Menu", ::NewMenu, "Visions Menu");
	//self AddOption("Main Menu", 10, "Time Menu", ::NewMenu, "Time Menu");
	//self AddOption("Main Menu", 7, "Position Menu", ::NewMenu, "Position Menu");
	//self AddOption("Main Menu", 8, "Map Menu", ::NewMenu, "Map Menu");
	//self AddOption("Main Menu", 15, "Lobby Menu", ::NewMenu, "Lobby Menu");
	//self AddOption("Main Menu", 16, "Points Menu", ::NewMenu, "Points Menu");
	//self AddOption("Main Menu", 18, "All Players Menu", ::NewMenu, "All Players Menu");
	//self AddOption("Main Menu", 4, "Aimbot Menu", ::NewMenu, "Aimbot Menu");
	//self AddOption("Host Menu", 0, "Toggle Colored Killfeed", ::KillFeedLel);
	//self AddOption("Host Menu", 1, "Toggle Colored Names Toggler", ::NamesLel);
	//self AddOption("Host Menu", 12, "Toggle Spawn Dvars", ::spawnShit1);
	//self.BackMenu["Aimbot Menu"] = "Main Menu";
	//self AddOption("Aimbot Menu", 0, "Toggle Spawn Aimbot", ::EBSpawn);
	//self AddOption("Aimbot Menu", 1, "Toggle Aimbot Strength", ::EBChange);
	//self AddOption("Aimbot Menu", 2, "Toggle Aimbot Timer", ::fakelagtoh);
	//self AddOption("Aimbot Menu", 3, "Toggle Mid-Air Aimbot", ::MidAir);
	//self AddOption("Aimbot Menu", 4, "Toggle Aimbot Tagging", ::EBTAGGIN);
	//self AddOption("Aimbot Menu", 5, "Toggle Equipment Aimbot", ::EQUIPTOG);
	/////Theme Menu/////
	//self AddOption("Main Menu", 4, "Theme Menu", ::NewMenu, "Themes Menu");

	////////////////

