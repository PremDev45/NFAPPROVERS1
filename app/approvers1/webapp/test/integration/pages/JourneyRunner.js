sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"approvers1/test/integration/pages/RulesList",
	"approvers1/test/integration/pages/RulesObjectPage"
], function (JourneyRunner, RulesList, RulesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('approvers1') + '/test/flp.html#app-preview',
        pages: {
			onTheRulesList: RulesList,
			onTheRulesObjectPage: RulesObjectPage
        },
        async: true
    });

    return runner;
});

