//_______________________________________________________________________________________________________________
public class xcron { 
//_______________________________________________________________________________________________________________
/*
* (c)2012-2017 elastify GmbH & Co. KG
* All rights reserved.
* Redistribution and use in source and binary forms, with or without modification,
* are permitted provided that the following conditions are met:
*
* Redistributions of source code must retain the above copyright notice,
* this list of conditions and the following disclaimer.
* Redistributions in binary form must reproduce the above copyright notice,
* this list of conditions and the following disclaimer in the documentation
* and/or other materials provided with the distribution.
* 
* Neither the name of elastify GmbH & Co. KG nor the names of its contributors
* may be used to endorse or promote products derived from this software without
* specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
* ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
* OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL
* THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
* EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
* OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY
* OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.


<class name="xcron" longname="xcron">
	<description>

		Tools for Apex Cron Jobs
		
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
		<v n="0.0.3"> improved header: added warning														(2017-06-13, heim) </v>
		<v n="0.0.2"> updated for new xt: replaced xt.getFrom to xt.initFrom								(2016-07-04, heim) </v>
		<v n="0.0.1"> start track 																			(2016-06-25, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________
	
	public static void dump() {
		xt.log(  xs.query('select *, CronJobDetail.* from CronTrigger ') );
	}

	public static void add(Map<String,Object> params) { xt.initParams(params);
		
		String name 		= String.valueOf( xt.initFrom(params, 'name'			, 'xcron_'+xt.randMd5() ));
		String executeClass	= String.valueOf( xt.initFrom(params, 'executeClass'	, null ));
		
		String second 		= String.valueOf( xt.initFrom(params, 'second'			, '0' ));
		String minute 		= String.valueOf( xt.initFrom(params, 'minute'			, '0' ));
		String hour 		= String.valueOf( xt.initFrom(params, 'hour'				, '*' ));
		String day 			= String.valueOf( xt.initFrom(params, 'day' 				, '*' ));
		String month 		= String.valueOf( xt.initFrom(params, 'month' 			, '*' ));
		String dayOfWeek 	= String.valueOf( xt.initFrom(params, 'dayOfWeek' 		, '?' ));
		String year 		= String.valueOf( xt.initFrom(params, 'year' 			, '' ));
		
		String interval 	= String.valueOf( xt.initFrom(params, 'interval' 		, null ));

		if(interval==null) {
			System.schedule(name, (''+second+' '+minute+' '+hour+' '+day+' '+month+' '+dayOfWeek+' '+year+'').trim(), (Schedulable) xs.newObject( executeClass ) );  
		} else {
			Integer intInterval = null;
			try { intInterval = Integer.valueOf( math.round( Decimal.valueOf(interval) ) ); } catch(Exception e) {}
			if(intInterval != null && intInterval < 60 && intInterval > 0) {
				for(Integer i=0; i < 60; i=i+intInterval ) {
					System.schedule(name+'_'+(i+'').leftPad(2,'0'), '0 '+i+' * * * ?', (Schedulable) xs.newObject( executeClass ) );  
				}
			}
		}
		// System.schedule('AccountSellingAreaOwnerUpdate', '0 0 * * * ?', new elfSchedule_elfSellingArea() );  
	}
	
	public static void del(Map<String,Object> params) { xt.initParams(params);
		String name			= (String) xt.initFrom(params, 'name'			, '*' );
		
		name = name.replace('*','%');
		
		CronTrigger[] cts = Database.query( xs.soql('SELECT *, CronJobDetail.* from CronTrigger WHERE CronJobDetail.Name like :name ') );
		
		for(CronTrigger ct : cts) {
			System.abortJob( ct.Id );
		}
		// xt.log(cts);
		
	}	
	
	
}