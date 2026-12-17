/*
_________________________________________________________________________________________________________________________________

(c)2012-2017 elastify 
All rights reserved.

<aura:componentHelper name="" longname="">
    <description>

		C A U T I O N  !
		==============================================================================================
		
		██████╗  ██████╗ ███╗   ██╗██╗████████╗    ███████╗██████╗ ██╗████████╗    ████████╗██╗  ██╗██╗███████╗    ███████╗██╗██╗     ███████╗    ██╗
		██╔══██╗██╔═══██╗████╗  ██║██║╚══██╔══╝    ██╔════╝██╔══██╗██║╚══██╔══╝    ╚══██╔══╝██║  ██║██║██╔════╝    ██╔════╝██║██║     ██╔════╝    ██║
		██║  ██║██║   ██║██╔██╗ ██║╚═╝   ██║       █████╗  ██║  ██║██║   ██║          ██║   ███████║██║███████╗    █████╗  ██║██║     █████╗      ██║
		██║  ██║██║   ██║██║╚██╗██║      ██║       ██╔══╝  ██║  ██║██║   ██║          ██║   ██╔══██║██║╚════██║    ██╔══╝  ██║██║     ██╔══╝      ╚═╝
		██████╔╝╚██████╔╝██║ ╚████║      ██║       ███████╗██████╔╝██║   ██║          ██║   ██║  ██║██║███████║    ██║     ██║███████╗███████╗    ██╗
		╚═════╝  ╚═════╝ ╚═╝  ╚═══╝      ╚═╝       ╚══════╝╚═════╝ ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝╚══════╝    ╚═╝     ╚═╝╚══════╝╚══════╝    ╚═╝

		(IF YOU ARE NO FRAMEWORK AUTHOR)

    </description>
    <require>
    </require>
    <changelog>
        <v n="0.2.0"> added attribute border, cleanup, css-classes changed to elfLCX						(2020-03-20, heim) </v>
        <v n="0.1.8"> added componentName, guid, cssPrefix and made wrapper more standard, cleanup			(2019-07-03, heim) </v>
        <v n="0.1.1"> refactoring classnames																(2017-08-22, heim) </v>
        <v n="0.1.0"> created                                                                               (2016-12-01, heim) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/

({
	expand: function(cmp,evt,hlp){
		// var $this = $( evt.srcElement ).closest('.elfLCXLayoutSection' );
		var $this = $( cmp.find("container").getElement() ).find('.elfLCXLayoutSection');
		var speed = 400; //typeof(speed)!='undefined' ? speed : elfVCX.components.layoutSection.defaultSpeed;
		$this.find('.elfLCXLayoutSection_Body').show(speed,function(){
			$this.removeClass('collapsed');
			$this.addClass('expanded');
		});
	//	$this.find( '.elfLCXLayoutSection_Body > * ' ).trigger( "elf:show" );
		$this.find( '.elfLCXLayoutSection_Body > * ' ).trigger( "elf:expand" );
		// console.log('elfLCXLayoutSection.expand :: ', $this.find( '.elfLCXLayoutSection_Body * ' ) ); 
	},

	collapse: function(cmp,evt,hlp){
		// var $this = $( evt.srcElement ).closest('.elfLCXLayoutSection' );
		var $this = $( cmp.find("container").getElement() ).find('.elfLCXLayoutSection');
		var speed = 400; //typeof(speed)!='undefined' ? speed : elfVCX.components.layoutSection.defaultSpeed;
		$this.find('.elfLCXLayoutSection_Body').hide(speed,function(){
			$this.removeClass('expanded');
			$this.addClass('collapsed');
		});
		// $this.find( '.elfLCXLayoutSection_Body > * ' ).trigger( "elf:hide" );
		$this.find( '.elfLCXLayoutSection_Body > * ' ).trigger( "elf:collapse" );
	},

	toggle: function(cmp,evt,hlp){
		// var $this = $( evt.srcElement ).closest('.elfLCXLayoutSection' ); 
		var $this = $( cmp.find("container").getElement() ).find('.elfLCXLayoutSection');
		//console.log('$this', $this ); 
		if($this.hasClass('expanded')) {
			// hlp.collapse($this);
			hlp.collapse(cmp,evt,hlp);
		} else {
			// hlp.expand($this);
			hlp.expand(cmp,evt,hlp);
		}
	}, 
})