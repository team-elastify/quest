public with sharing virtual class elfVCXController extends elfVCX { 

/*
* (c)2012-2017 elastify GmbH & Co. KG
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

<class name="" longname="">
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
		<v n="0.1.2"> added warning																			(2017-06-13, heim) </v>
		<v n="0.1.1"> cleanups																				(2017-03-25, heim) </v>
		<v n="0.1.0"> created																				(2016-12-15, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________


	public SObject 			aObject									{ get; set; }
	public String 			aField									{ get; set; }
	public String 			aSpan									{ get; set; }
	// public Boolean 			aReadonly								{ get; set; }

	public String 			objectType		 						{ get { return string.valueOf(xs.getType(aObject)); } }	
	public String 			spanRendered							{ get { return this.spanRenderedGet(); }} 
	
	public String			controlId								{ get { return this.elfId; } }



	public String spanRenderedGet() {
		String result = ' ';
		String[] parts = xt.explode(' ',aSpan);
		for(String part : parts) {
			result += (!part.startsWith('col')) ? ' col-'+part+' ' : ' '+part+' ';
		}
		return result;
	}





// older stuff from VFX (only used by layoutpanel)

	public static String							ControlPrefix						= 'elfVCX_';
	public static Integer							ControlCount						= 1000;			
	public String									elfId								{ get; set; }

	public elfVCXController() {
		this.elfId 				= elfVCXController.registerControlAndGetId();
	}

	public static String registerControlAndGetId() {
		elfVCXController.ControlCount++;
		return ''
			+elfVCXController.ControlPrefix 
			+ elfVCXController.ControlCount
			+'-'
			+EncodingUtil.convertToHex(
				Crypto.generateDigest('MD5'
					,Blob.valueOf(''
						+ 'test' 
						+ xt.getMicroTime() 
						+ Math.round( Math.random()*100000000 ) 
					)
				)
			);
	}


}