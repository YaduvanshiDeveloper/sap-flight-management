CLASS LHC_ZR_FLIGHT_MSTR DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrFlightMstr
        RESULT result,
      setInitialStatus FOR DETERMINE ON SAVE
            IMPORTING keys FOR ZrFlightMstr~setInitialStatus,
      validateAirports FOR VALIDATE ON SAVE
            IMPORTING keys FOR ZrFlightMstr~validateAirports.

          METHODS validatePrice FOR VALIDATE ON SAVE
            IMPORTING keys FOR ZrFlightMstr~validatePrice.
ENDCLASS.

CLASS LHC_ZR_FLIGHT_MSTR IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD setInitialStatus.
  READ ENTITIES OF ZR_FLIGHT_MSTR IN LOCAL MODE
    ENTITY ZrFlightMstr
      FIELDS ( Status )
      WITH CORRESPONDING #( keys )
    RESULT DATA(flights).

  DELETE flights WHERE Status IS NOT INITIAL.
  CHECK flights IS NOT INITIAL.

  MODIFY ENTITIES OF ZR_FLIGHT_MSTR IN LOCAL MODE
    ENTITY ZrFlightMstr
      UPDATE FIELDS ( Status )
      WITH VALUE #(
        FOR flight IN flights (
          %tky   = flight-%tky
          Status = 'Scheduled'
        )
      )
    REPORTED DATA(update_reported).

  reported = CORRESPONDING #( DEEP update_reported ).


  ENDMETHOD.

  METHOD validateAirports.

  READ ENTITIES OF ZR_FLIGHT_MSTR IN LOCAL MODE
    ENTITY ZrFlightMstr
    FIELDS ( SourceAirport DestAirport )
    WITH CORRESPONDING #( keys )
    RESULT DATA(flights).

  LOOP AT flights INTO DATA(flight).

    IF flight-SourceAirport = flight-DestAirport.

      APPEND VALUE #(
        %tky = flight-%tky
      ) TO failed-ZrFlightMstr.

      APPEND VALUE #(
        %tky = flight-%tky
        %msg = new_message_with_text(
                 severity = if_abap_behv_message=>severity-error
                 text     = 'Source and Destination Airport cannot be the same'
               )
      ) TO reported-ZrFlightMstr.

    ENDIF.

  ENDLOOP.

ENDMETHOD.




  METHOD validatePrice.

  READ ENTITIES OF ZR_FLIGHT_MSTR IN LOCAL MODE
    ENTITY ZrFlightMstr
    FIELDS ( Price )
    WITH CORRESPONDING #( keys )
    RESULT DATA(flights).

  LOOP AT flights INTO DATA(flight).

    IF flight-Price <= 0.

      APPEND VALUE #(
        %tky = flight-%tky
      ) TO failed-ZrFlightMstr.

      APPEND VALUE #(
        %tky = flight-%tky
        %msg = new_message_with_text(
                 severity = if_abap_behv_message=>severity-error
                 text     = 'Price must be greater than zero'
               )
      ) TO reported-ZrFlightMstr.

    ENDIF.

  ENDLOOP.

ENDMETHOD.


ENDCLASS.
