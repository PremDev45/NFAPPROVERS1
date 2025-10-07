sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'approvers1',
            componentId: 'RulesList',
            contextPath: '/Rules'
        },
        CustomPageDefinitions
    );
});