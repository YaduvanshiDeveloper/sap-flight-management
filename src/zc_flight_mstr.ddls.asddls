@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZFLIGHT_MSTR'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_FLIGHT_MSTR
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_FLIGHT_MSTR
  association [1..1] to ZR_FLIGHT_MSTR as _BaseEntity on $projection.FLIGHTID = _BaseEntity.FLIGHTID
{
  key FlightID,
  FlightNo,
  AirlineID,
  SourceAirport,
  DestAirport,
  DepartureDate,
  DepartureTime,
  ArrivalTime,
  Price,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  Currency,
  Status,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
