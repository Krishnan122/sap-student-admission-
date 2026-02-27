@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZZCICIT_STUD_ADM_3838'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZZCIC_CIT_STUD_ADM_3838
  provider contract TRANSACTIONAL_QUERY
  as projection on ZZCIR_CIT_STUD_ADM_3838
  association [1..1] to ZZCIR_CIT_STUD_ADM_3838 as _BaseEntity on $projection.STUDENTID = _BaseEntity.STUDENTID
{
  key StudentID,
  FirstName,
  LastName,
  CourseID,
  CourseName,
  DeptName,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  CukyField,
  @Semantics: {
    Amount.Currencycode: 'CukyField'
  }
  TotalFees,
  @Semantics: {
    Amount.Currencycode: 'CukyField'
  }
  FeesPaid,
  @Semantics: {
    Amount.Currencycode: 'CukyField'
  }
  BalanceFees,
  @Semantics: {
    User.Createdby: true
  }
  LocalCreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  LocalCreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LocalLastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  _BaseEntity
}
