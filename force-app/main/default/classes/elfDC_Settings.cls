//_______________________________________________________________________________________________________________
/*
* (c)2012-2016 elastify GmbH & Co. KG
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
		
		This file controlls the layouts for DC record edits.
		CANDIDATE FOR REFACTORING: there should be a base-layout, which can be overriden by clients.

	</description>
	<require>
	</require>
	<changelog>
		<v n="0.1.5"> added fields to quote																	(2018-12-19, heim) </v>
		<v n="0.1.4"> added elfCMCampaignMember__c and elfCMCampaignMemberStatus__c							(2018-06-26, heim) </v>
		<v n="0.1.3"> added elfBCProjectPhase__c and elfBCObjectElement__c									(2018-06-21, heim) </v>
		<v n="0.1.2"> added OpportunityContactRole															(2017-10-23, heim) </v>
		<v n="0.1.1"> added Opportunity																		(2017-10-01, heim) </v>
		<v n="0.1.0"> start track																			(2016-12-01, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________



public class elfDC_Settings extends xt.InitBase { 
	
	public static Map<String,Object> org = new Map<String, elfDC.layout>{null=>null

	 // Project Layouts
		,'elfBCProject__c.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Project'
			,'icon' 									=> 'custom/custom85'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Name'
									,'required'			=> true
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCBuildingSite__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCAccount__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCCloseDate__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCStatus__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCAmountEstimated__c'
								})
							}	
						})
					}
				})	

			}
		})	

	 // Quote Layouts
		,'elfBCQuote__c.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Quote'
			,'icon' 									=> 'custom/custom41'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Name'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCProject__c'
									,'required'			=> true
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCAccount__c'
									,'lookupColumns' 	=> 'Name,BillingCity'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCAmountEstimated__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCAmount__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCAlternative__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCStatus__c'
								})
							}	
						})
					}
				})	

			}
		})	

	 // Quote Line Item Layouts
		,'elfBCQuoteLineItem__c.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Quote Line Item'
			,'icon' 									=> 'custom/custom41'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCProduct__c'
									,'required'			=> true
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCName__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCQuote__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCQuantity__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCUnitPrice__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCDescription__c'
								})
							}	
						})
					}
				})	

			}
		})	

	 // Quote Line Item Group Layouts
		,'elfBCQuoteLineItemGroup__c.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Quote Line Item Group'
			,'icon' 									=> 'custom/custom41'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCName__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCQuote__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCDescription__c'
								})
							}	
						})
					}
				})	

			}
		})	

	 // Object Layouts
		,'elfBCObject__c.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Object'
			,'icon' 									=> 'custom/custom24'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Name'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCProject__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCStartDate__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCEndDate__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCStatus__c'
								})
							}	
						})
					}
				})	

			}
		})	

	 // Object Element Layouts
		,'elfBCObjectElement__c.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Object Element'
			,'icon' 									=> 'custom/custom24'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						// ,new elfDC.row(new Map<String,Object> {null=>null
						// 	,'components'				=> new elfDC.field[] {null
						// 		,new elfDC.field(new Map<String,Object>{null=>null
						// 			,'name'				=> 'Name'
						// 		})
						// 	}	
						// })
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCObject__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCProduct__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCQuantity__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCListPriceProduct__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCUnitPrice__c'
								})
							}	
						})
					}
				})	

			}
		})	
		
	 // Project Phase Layouts
		,'elfBCProjectPhase__c.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Project Phase'
			,'icon' 									=> 'custom/custom24'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Name'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCObject__c'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCStartDate__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCEndDate__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCType__c'
								})
							}	
						})
					}
				})	

			}
		})	


	 // Contact Layout
		,'Contact.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Contact'
			,'icon' 									=> 'standard/contact'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'FirstName'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'LastName'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Salutation'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'AccountId'
								})
							}	
						})
					}
				})	

			}
		})	

	 // Opportunity Layout
		,'Opportunity.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Opportunity'
			,'icon' 									=> 'standard/opportunity'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Name'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'StageName'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Amount'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'CloseDate'
								})
							}	
						})
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'AccountId'
								})
							}	
						})
					}
				})	

			}
		})	

	 // Opportunity Layout
		,'OpportunityContactRole.New' => new elfDC.layout(new Map<String,Object>{null=>null
			,'name' 									=> 'New Opportunity Contact Role'
			,'icon' 									=> 'standard/opportunity'
			,'components' 								=> new elfDC.section[] {null   

				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'ContactId'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Role'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'IsPrimary'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'OpportunityId'
								})
							}	
						})
					}
				})	

			}
		})	


	 // Campaign Member Layouts
		,'elfCMCampaignMember__c.New' => new elfDC.layout(new Map<String,Object>{null=>null
			// ,'name' 									=> 'New Member'
			// ,'icon' 									=> 'custom/custom24'
			,'components' 								=> new elfDC.section[] {null   
				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Name'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfBCProjectParticipant__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfCMStatus__c'
								})
							}	
						})
					}
				})	

			}
		})	

	 // Campaign Member Status Layouts
		,'elfCMCampaignMemberStatus__c.New' => new elfDC.layout(new Map<String,Object>{null=>null
			// ,'name' 									=> 'New Member'
			// ,'icon' 									=> 'custom/custom24'
			,'components' 								=> new elfDC.section[] {null   
				,new elfDC.section(new Map<String,Object> {null=>null
					,'name' 							=> 'Main Information'
					,'components'						=> new elfDC.row[] {null
						,new elfDC.row(new Map<String,Object> {null=>null
							,'components'				=> new elfDC.field[] {null
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'Name'
								})
								// ,new elfDC.field(new Map<String,Object>{null=>null
								// 	,'name'				=> 'elfCMCampaign__c'
								// })
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfCMOrder__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfCMDefault__c'
								})
								,new elfDC.field(new Map<String,Object>{null=>null
									,'name'				=> 'elfCMResponded__c'
								})
							}	
						})
					}
				})	

			}
		})	





	// Other Layouts come here
		
};



}