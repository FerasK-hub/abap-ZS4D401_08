@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZD401_08_VEHICLE'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_D401_08_VEHICLE
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_D401_08_VEHICLE
  association [1..1] to ZR_D401_08_VEHICLE as _BaseEntity on $projection.VEHICLEUUID = _BaseEntity.VEHICLEUUID
{
  key VehicleUUID,
  VehicleType,
  Make,
  Model,
  Color,
  @Semantics: {
    Amount.Currencycode: 'CurrencyCode'
  }
  Price,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  CurrencyCode,
  Cargo,
  Seats,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
