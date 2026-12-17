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


<class name="elfVCX" >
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
		
	<description>
	<require>
	</require>
	<changelog>
		<v n="0.5.1"> added warning																			(2017-06-13) </v>
		<v n="0.5.0"> DESTRUCTIVE Changes: this is now baseclass for page-controllers using the framework	(2017-01-15) </v>
		<v n="0.4.0"> forked from elfVFX.component as elfLEX.component										(2017-01-05) </v>
		<v n="0.4.0"> forked from elfVFX.page as elfVFX.component 											(2016-10-01) </v>
		<v n="0.2.1"> added theme detectors																	(2016-08-04) </v>
		<v n="0.2.0"> new file structure																	(2015-11-04) </v>
		<v n="0.1.1"> forked elfTemplate into elfVFXTemplate												(2015-08-15) </v>
		<v n="0.1.0"> started as elfVFX.page																(2015-07-31) </v>
	</changelog>
</class>
*/

public virtual class elfVCX { public elfVCX(ApexPages.StandardController sc) { }


	public class toast {
		public String							message								{ get; set; }
		public String							type								{ get; set; }
	} 

    public static toast[]						staticToasts						= new toast[]{};				

	public toast[]								toasts								{ get { return staticToasts; } }

	public static void message(String message) {
		message(message,'Other');
	}

	public static void message(String message, String type) {
		toast toast = new toast();
		toast.message 	= message; 
		toast.type 		= type; 
		staticToasts.add( toast );
	}


	public elfVCX() {
	}



}