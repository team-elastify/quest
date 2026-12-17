global class elfVCXFieldLookup extends elfVCXController { 
//_______________________________________________________________________________________________________________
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
		<v n="0.1.1"> added warning																			(2017-06-13, heim) </v>
		<v n="0.1.0"> created																				(2017-03-24, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

	public String 			lookupObjectType						{ get { return string.valueOf( xs.org.get( objectType ).get( aField ).referenceType  ); } }

    // This method queries data according to the passed parameters 
	@RemoteAction global static Object getData(Map<String,Object> params){
		String 				objectName 			= (String)		xt.initFrom(params, 'object'				, null );
		String 				id		 			= (String)		xt.initFrom(params, 'id'					, null ); // selected recordId
		String 				columnsText		 	= (String)		xt.initFrom(params, 'columns'				, null );
		String[]			columns				= new String[]{};	
		String 				search	 			= (String)		xt.initFrom(params, 'search'				, null );
		String 				searchColumnsText	= (String)		xt.initFrom(params, 'searchColumns'			, '' );
		String[]			searchColumns		= new String[]{};
		String 				filter				= (String)		xt.initFrom(params, 'filter'				, '' );
		String 				order				= (String)		xt.initFrom(params, 'order'					, '' );
		SObject[]			results				= null;
		String 				soql				= '';

		try {		
			search 				= (search!=null ? search.replace(' ','%') : null );
			if(searchColumnsText!='') for(String searchColumn : searchColumnsText.split(',')) { 
				searchColumns.add( searchColumn.trim() +' like \'%'+search+'%\' ' );
			} 
			if(columnsText!='') for(String column : columnsText.split(',')) { 
				column 			= column.trim();
				if( xs.getField(objectName+'.'+column).type == 'picklist' ) {
					columns.add( ' toLabel(' + column + ') ' );	
				} else {
					columns.add( ' ' + column + ' ' );	
				}
			} 
			soql 				= xs.soql(''
				+' SELECT ' + xt.implode( ', ',columns ) + ' FROM '+objectName+' '
				+' WHERE Id!=null '
					+( id		!=null ? ' AND Id=\''+Id+'\' ' : '' )
					+( search	!=null ? ' AND ( '+xt.implode(' OR ',searchColumns)+' ) ' : '' )
					+( filter   !='' ? ' AND ( ' + filter + ' ) ': '' )
				+( order !='' ? '' 
					+' ORDER BY ' + order + ' '
				:'')
				+' LIMIT 1000 '
			);
			results 			= Database.query( soql );
			// xt.logMail('results',results);			
		} catch(Exception e) {
			 xt.logMail('soql',xt.dump0(e)+'\n\n\n\n'+xt.dump0(soql) );
		}
		return results;
	}

	@RemoteAction global static Object getColumns(Map<String,Object> params){
		String 				objectName 			= (String)		xt.initFrom(params, 'object'				, null );
		String 				columnsText		 	= (String)		xt.initFrom(params, 'columns'				, null );
		String[]			columns				= new String[]{};	
		Map<String,Object>	results				= new Map<String,Object>();
		for(String column : columnsText.split(',')) { columns.add( column.trim() );	} 
		for(String column : columns) {
			Map<String,Object> result = xt.denull(new Map<String,Object>{ null => null
				,'type'					=> xs.getField(objectName+'.'+column).type
				,'label'				=> xs.getField(objectName+'.'+column).label
			});
			results.put(column,result);
		}
		return results;
	}

}