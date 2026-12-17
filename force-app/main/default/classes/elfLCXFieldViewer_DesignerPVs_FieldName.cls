//_______________________________________________________________________________________________________________
/*
* (c)2012-2021 elastify GmbH & Co. KG
* All rights reserved.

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
		<v n="0.1.0"> created																				(2021-02-11, villalta)></v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________


global class elfLCXFieldViewer_DesignerPVs_FieldName extends VisualEditor.DynamicPicklist {
	VisualEditor.DesignTimePageContext context;
	
	global elfLCXFieldViewer_DesignerPVs_FieldName(VisualEditor.DesignTimePageContext context) {
		this.context = context;
	}
	
	global override VisualEditor.DataRow getDefaultValue(){
		VisualEditor.DataRow defaultValue = new VisualEditor.DataRow('Id','Id'); //We don't need a default value but it is Required
		return defaultValue;
	}
	
	global override VisualEditor.DynamicPickListRows getValues() {
		VisualEditor.DynamicPickListRows values = new VisualEditor.DynamicPickListRows();
		List<String> objFields = xs.org.get(context.entityName).getFieldNames(); //How do we get the value of the 'fieldName' attribute from cmp?
		for(String field : objFields) {
			VisualEditor.DataRow value = new VisualEditor.DataRow(field, field);
			values.addRow(value);
			}
		return values;
	}
	}