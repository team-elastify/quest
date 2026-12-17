public class elfVCXLookupOld { 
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
		<v n="0.1.0"> created																				(2017-03-24, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________


	public String 								labelFieldVar						{ get; set; }
	public String 								valueFieldVar						{ get; set; }
	public String 								sObjVal								{ get; set; }
	public Integer 								randomJsIden						{ get; set; }
	public Object 								cacheField							{ get; private set; }
	private Object 								targetFieldVar;

	public elfVCXLookupOld(){
		randomJsIden 			= getRandomNumber(1000000);
		sObjVal					= 'Account';
		labelFieldVar			= 'Name';
		valueFieldVar			= 'Id';
	}

    /*Dummy setter Method*/
	public void setCacheField(Object cacheField){}

	public void setTargetFieldVar(Object targetFieldVar){
		if(targetFieldVar != this.targetFieldVar){
			cacheField = getCacheFieldValue(targetFieldVar);
			this.targetFieldVar = targetFieldVar;
		}
	}

	public Object getTargetFieldVar(){
		return targetFieldVar;
	}

	private Object getCacheFieldValue(Object targetFieldVar){
		Object retVal = targetFieldVar;
		if(targetFieldVar!=null){
			for(sObject sObj : Database.query('SELECT '+valueFieldVar+','+labelFieldVar+' FROM '+sObjVal+' WHERE '+valueFieldVar+' =:targetFieldVar')){
				retVal = sObj.get(labelFieldVar);
				break;
			}
		}
		return retVal;
	}

    /* Random number generator to change the js function name if multiple components us **/
	private Integer getRandomNumber(Integer size){
		Double d = Math.random() * size;
		return d.intValue();
	}

    /*This method queries data according to the passed parameters **/
	@RemoteAction public static List<AutoCompleteData> getData(String sObjVal,String labelFieldVar,String valueFieldVar,String param){
		List<AutoCompleteData> AutoCompleteDatas = new List<AutoCompleteData>();
		param = String.escapeSingleQuotes(param);
		for( Sobject sObj : Database.query('SELECT '+valueFieldVar+','+labelFieldVar+' FROM '+sObjVal+' WHERE '+labelFieldVar+' LIKE \'%'+param+'%\'')){
			AutoCompleteDatas.add(new AutoCompleteData(sObj.get(valueFieldVar),sObj.get(labelFieldVar)));
		}
		return AutoCompleteDatas;
	}

	public class AutoCompleteData{
		public String id;
		public String text;
		public AutoCompleteData(Object id, Object text){
			this.id = String.valueOf(id);
			this.text = String.valueOf(text);
		}
	}


}