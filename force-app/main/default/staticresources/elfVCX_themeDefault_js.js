/*
* (c)2012-2016 elastify GmbH & Co. KG
* All rights reserved.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
* ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
* OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL
* THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
* EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
* OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY
* OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.


<resource name="" >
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
		<v n="0.1.1"> added boostrap checkboxes																(2017-07-30) </v>
		<v n="0.1.0"> start track 																			(2016-12-01) </v>
	</changelog>
</resource>
*/
/*_______________________________________________________________________________________________________________*/



$(document).ready( function(){
	
	
	$('body').on("elfVCX:bootstrap.apply.after", function(e) { // this event will be fired after eflVFX.bootstrap.apply has kicked in
		$('input[type="checkbox"].elfBoostrapCheckbox').not('.elfVCXProcessed').each(function(){
			// $(this).addClass('')
			var $checkbox = $(this);
			$checkbox.wrap(''
				+'<div '
					+'class="checkbox '
						+($checkbox.hasClass('primary')		? ' checkbox-primary ':'')
						+($checkbox.hasClass('success')		? ' checkbox-success ':'')
						+($checkbox.hasClass('warning')		? ' checkbox-warning ':'')
						+($checkbox.hasClass('error')		? ' checkbox-error ':'')
						+($checkbox.hasClass('gray')		? ' checkbox-gray ':'')
					+'" '
					+'style="margin:0; display:inline;" '
				+'>'
			);
			$checkbox.after('<label style="padding:0;"></label>');
			$checkbox.addClass('elfVCXProcessed');
		});
	
	
// console.log('TEST', 122233 ); 	
		// console.log('elfVCX_default : on(elfVCX.bootstrap.apply.after) ' ); 
		// onResize();
		// onScroll();
		// elfVCX.spinner.hide();
	});
	
/*
	// console.log('elfVFT_default_js : document.ready()');

	var scrollTopOld 		= null;

	var setContentHeight = function(){
		if( ! $('body').hasClass('hasMotif') ) {
			// $('.elfContent').css('padding-top', $('.elfHeader').outerHeight()+10 );	
		}
	}
	
	var setCaptionMobileVisibility = function() {
		var scrollTop =  $(window).scrollTop();
		if( !($('body').hasClass('hasMotif')) )  {		
			if(scrollTop != scrollTopOld) { 
				if(scrollTop < 3 && ( $('body').hasClass('xs') || $('body').hasClass('sm') ) ) {
					$('.elfScrollHide').show();
					setContentHeight();
				} else {
					$('.elfScrollHide').hide();
					setContentHeight();
				}
			}
		}		
		scrollTopOld = scrollTop;
		console.log('elfVFT_default : window.scroll : ',' new=',scrollTop,' old=',scrollTopOld);
	}

	var onResize = function (){
		// setContentHeight();
		// scrollTopOld 		= null; // force recal in setCaptionMobileVisibility
		// setCaptionMobileVisibility();
	}
	
	var onScroll = function (){
		// setCaptionMobileVisibility();
	}

	$(window).resize(function(e){ onResize(e); }); 
	$(window).scroll(function(e){ onScroll(e); }); 
	

*/
	
	
	
	
});