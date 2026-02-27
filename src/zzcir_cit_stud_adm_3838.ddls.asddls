@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZZCICIT_STUD_ADM_3838'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZZCIR_CIT_STUD_ADM_3838
  as select from ZCIT_STUD_ADM_38
{
  key student_id as StudentID,
  first_name as FirstName,
  last_name as LastName,
  course_id as CourseID,
  course_name as CourseName,
  dept_name as DeptName,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  cuky_field as CukyField,
  @Semantics.amount.currencyCode: 'CukyField'
  total_fees as TotalFees,
  @Semantics.amount.currencyCode: 'CukyField'
  fees_paid as FeesPaid,
  @Semantics.amount.currencyCode: 'CukyField'
  balance_fees as BalanceFees,
  @Semantics.user.createdBy: true
  local_created_by as LocalCreatedBy,
  @Semantics.systemDateTime.createdAt: true
  local_created_at as LocalCreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt
}
