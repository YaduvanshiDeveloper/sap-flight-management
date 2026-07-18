@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZFLIGHT_MSTR'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_FLIGHT_MSTR
  as select from zflight_mstr
{
  key flight_id as FlightID,
  flight_no as FlightNo,
  airline_id as AirlineID,
  source_airport as SourceAirport,
  dest_airport as DestAirport,
  departure_date as DepartureDate,
  departure_time as DepartureTime,
  arrival_time as ArrivalTime,
 @Semantics.amount.currencyCode: 'Currency'
 price as Price,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]

  currency as Currency,
  status as Status,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
