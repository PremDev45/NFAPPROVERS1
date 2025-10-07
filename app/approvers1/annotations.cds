using NfaForm as service from '../../srv/service';
using from '../../db/schema';

annotate service.Rules with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'ruleName',
                Value : ruleName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'activeStatus',
                Value : activeStatus,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Rules Condition',
            ID : 'RulesCondition',
            Target : 'RulesToRulesCondition/@UI.LineItem#RulesCondition',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Rules Levels',
            ID : 'RulesLevels',
            Target : 'RulesToRulesLevels/@UI.LineItem#RulesLevels',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'ruleName',
            Value : ruleName,
        },
    ],
);

annotate service.RulesCondition with @(
    UI.LineItem #RulesCondition : [
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Rule Approvers',
            ID : 'RuleApprovers',
            Target : '@UI.FieldGroup#RuleApprovers',
        },
    ],
    UI.FieldGroup #RuleApprovers : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
);

annotate service.RulesLevels with @(
    UI.LineItem #RulesLevels : [
        {
            $Type : 'UI.DataField',
            Value : level,
            Label : 'level',
        },
        {
            $Type : 'UI.DataField',
            Value : ruleName,
            Label : 'ruleName',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Rule Approvers',
            ID : 'RuleApprovers',
            Target : 'RulesLevelsToRulesApprovers/@UI.LineItem#RuleApprovers',
        },
    ],
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'GeneralSection',
            ID : 'GeneralSection',
            Target : '@UI.FieldGroup#GeneralSection',
        },
    ],
    UI.FieldGroup #GeneralSection : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : level,
                Label : 'level',
            },
            {
                $Type : 'UI.DataField',
                Value : ruleName,
                Label : 'ruleName',
            },
        ],
    },
);

annotate service.RulesApprovers with @(
    UI.LineItem #RulesApprovers : [
    ],
    UI.LineItem #RulesLevels : [
        {
            $Type : 'UI.DataField',
            Value : RulesApproversToRulesLevels.level,
            Label : 'level',
        },
        {
            $Type : 'UI.DataField',
            Value : RulesApproversToRulesLevels.ruleName,
            Label : 'ruleName',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Rule Approvers',
            ID : 'RuleApprovers',
            Target : '@UI.FieldGroup#RuleApprovers',
        },
    ],
    UI.FieldGroup #RuleApprovers : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : EmployeeID,
                Label : 'EmployeeID',
            },
            {
                $Type : 'UI.DataField',
                Value : EmployeeName,
                Label : 'EmployeeName',
            },
            {
                $Type : 'UI.DataField',
                Value : level,
                Label : 'level',
            },
            {
                $Type : 'UI.DataField',
                Value : ruleName,
                Label : 'ruleName',
            },
        ],
    },
    UI.LineItem #RuleApprovers : [
        {
            $Type : 'UI.DataField',
            Value : EmployeeID,
            Label : 'EmployeeID',
        },
        {
            $Type : 'UI.DataField',
            Value : EmployeeName,
            Label : 'EmployeeName',
        },
        {
            $Type : 'UI.DataField',
            Value : level,
            Label : 'level',
        },
        {
            $Type : 'UI.DataField',
            Value : ruleName,
            Label : 'ruleName',
        },
    ],
);

annotate service.RulesApprovers with {
    EmployeeID @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Approvers',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : EmployeeID,
                    ValueListProperty : 'EmployeeID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'EmployeeName',
                },
            ],
            Label : 'approvers valuehelp',
        },
        Common.ValueListWithFixedValues : true,
)};

