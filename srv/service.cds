using { RiskManagement as my } from '../db/schema.cds';

@path : '/service/RiskManagementService'
service RiskManagementService
{
    annotate Risk with @restrict :
    [
        { grant : [ '*' ], to : [ 'RiskSaver' ] },
        { grant : [ '*' ], to : [ 'authenticated-user' ] },
        { grant : [ '*' ], to : [ 'RiskManager' ] },
        { grant : [ '*' ], to : [ 'Riskviewer' ] },
        { grant : [ 'READ' ], to : [ 'RiskViewer' ] }
    ];

    @odata.draft.enabled
    entity Risk as
        projection on my.Risk;

    @odata.draft.enabled
    entity Mitigations as
        projection on my.Mitigations;
}

annotate RiskManagementService with @requires :
[
    'authenticated-user',
    'RiskSaver',
    'any',
    'RiskManager',
    'RiskViewer'
];
