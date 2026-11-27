*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_vehicle  DEFINITION CREATE PUBLIC.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        iv_make  TYPE string
        iv_model TYPE string
        iv_price TYPE i
        iv_color TYPE string.

    METHODS display_attributes
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

  PROTECTED SECTION.
    DATA mv_make  TYPE string.
    DATA mv_model TYPE string.
    DATA mv_price TYPE i.
    DATA mv_color TYPE string.

  PRIVATE SECTION.

ENDCLASS.


CLASS lcl_vehicle IMPLEMENTATION.

  METHOD constructor.
    mv_make  = iv_make.
    mv_model = iv_model.
    mv_price = iv_price.
    mv_color = iv_color.
  ENDMETHOD.

  METHOD display_attributes.
    io_out->write( |Marke: { mv_make }| ).
    io_out->write( |Modell: { mv_model }| ).
    io_out->write( |Preis: { mv_price }| ).
    io_out->write( |Farbe: { mv_color }| ).
  ENDMETHOD.

ENDCLASS.


**********************************************************************

CLASS lcl_truck DEFINITION INHERITING FROM lcl_vehicle CREATE PRIVATE.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        iv_make  TYPE string
        iv_model TYPE string
        iv_price TYPE i
        iv_color TYPE string
        iv_cargo TYPE i.

    CLASS-METHODS create
      IMPORTING
                iv_make         TYPE string
                iv_model        TYPE string
                iv_price        TYPE i
                iv_color        TYPE string
                iv_cargo        TYPE i
      RETURNING VALUE(ro_truck) TYPE REF TO lcl_truck.

    METHODS get_cargo
      RETURNING VALUE(rv_cargo) TYPE i.

    METHODS display_attributes REDEFINITION.

    METHODS check_cargo
      RAISING zcx_d401_08_failed.

  PRIVATE SECTION.
    DATA mv_cargo TYPE i.
ENDCLASS.

CLASS lcl_truck IMPLEMENTATION.

  METHOD constructor.

    super->constructor( iv_make = iv_make
                        iv_model = iv_model
                        iv_price = iv_price
                        iv_color = iv_color ).
    mv_cargo = iv_cargo.

  ENDMETHOD.

  METHOD get_cargo.
    rv_cargo = mv_cargo.
  ENDMETHOD.

  METHOD display_attributes.

    super->display_attributes( io_out = io_out ).
    io_out->write( |Frachtkapazität: { mv_cargo } t| ).

  ENDMETHOD.

  METHOD check_cargo.
    IF mv_cargo < 2.
      RAISE EXCEPTION TYPE zcx_d401_08_failed.
    ENDIF.
  ENDMETHOD.

  METHOD create.
    ro_truck = NEW lcl_truck(
      iv_make  = iv_make
      iv_model = iv_model
      iv_price = iv_price
      iv_color = iv_color
      iv_cargo = iv_cargo ).
  ENDMETHOD.

ENDCLASS.

**********************************************************************

CLASS lcl_bus DEFINITION INHERITING FROM lcl_vehicle CREATE PRIVATE.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        iv_make  TYPE string
        iv_model TYPE string
        iv_price TYPE i
        iv_color TYPE string
        iv_seats TYPE i.

    CLASS-METHODS create
      IMPORTING
                iv_make       TYPE string
                iv_model      TYPE string
                iv_price      TYPE i
                iv_color      TYPE string
                iv_seats      TYPE i
      RETURNING VALUE(ro_bus) TYPE REF TO lcl_bus.

    METHODS get_seats
      RETURNING VALUE(rv_seats) TYPE i.

    METHODS display_attributes REDEFINITION.

  PRIVATE SECTION.
    DATA mv_seats TYPE i.
ENDCLASS.

CLASS lcl_bus IMPLEMENTATION.
  METHOD constructor.
    super->constructor(
      iv_make  = iv_make
      iv_model = iv_model
      iv_price = iv_price
      iv_color = iv_color ).

    mv_seats = iv_seats.
  ENDMETHOD.

  METHOD get_seats.
    rv_seats = mv_seats.
  ENDMETHOD.


  METHOD display_attributes.
    super->display_attributes( io_out = io_out ).
    io_out->write( |Sitzplätze: { mv_seats }| ).
  ENDMETHOD.

  METHOD create.
    ro_bus = NEW lcl_bus(
      iv_make  = iv_make
      iv_model = iv_model
      iv_price = iv_price
      iv_color = iv_color
      iv_seats = iv_seats ).
  ENDMETHOD.

ENDCLASS.

**********************************************************************

CLASS lcl_rental DEFINITION.

  PUBLIC SECTION.

    METHODS add_vehicle
      IMPORTING io_vehicle TYPE REF TO lcl_vehicle.

    METHODS display_vehicles
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

    METHODS get_max_cargo
      RETURNING VALUE(ro_truck) TYPE REF TO lcl_truck.

  PRIVATE SECTION.
    DATA mt_vehicles TYPE STANDARD TABLE OF REF TO lcl_vehicle
                     WITH DEFAULT KEY.
ENDCLASS.

CLASS lcl_rental IMPLEMENTATION.

  METHOD add_vehicle.
    APPEND io_vehicle TO mt_vehicles.
  ENDMETHOD.


  METHOD display_vehicles.
    LOOP AT mt_vehicles INTO DATA(lo_vehicle).

      lo_vehicle->display_attributes( io_out = io_out ).

      IF lo_vehicle IS INSTANCE OF lcl_truck.

        DATA(lo_truck) = CAST lcl_truck( lo_vehicle ).

        TRY.
            lo_truck->check_cargo( ).
          CATCH zcx_d401_08_failed.
            io_out->write(
              `Hinweis: Dieser Lkw transportiert weniger als zwei Tonnen.................` ).
        ENDTRY.
      ENDIF.

      io_out->write( `--------------------` ).

    ENDLOOP.
  ENDMETHOD.


  METHOD get_max_cargo.
    DATA lv_max_cargo TYPE i VALUE 1.

    LOOP AT mt_vehicles INTO DATA(lo_vehicle).
      IF lo_vehicle IS INSTANCE OF lcl_truck.

        DATA(lo_truck) = CAST lcl_truck( lo_vehicle ).

        IF lo_truck->get_cargo( ) > lv_max_cargo.
          lv_max_cargo = lo_truck->get_cargo( ).
          ro_truck = lo_truck.
        ENDIF.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

**********************************************************************

CLASS lcl_demo_data DEFINITION ABSTRACT CREATE PRIVATE.

  PUBLIC SECTION.
    CLASS-METHODS fill_rental
      IMPORTING io_rental TYPE REF TO lcl_rental.

ENDCLASS.

CLASS lcl_demo_data IMPLEMENTATION.

  METHOD fill_rental.

    io_rental->add_vehicle( lcl_truck=>create(
        iv_make = `MAN` iv_model = `TGX`
        iv_price = 140 iv_color = `Rot` iv_cargo = 15 ) ).

    io_rental->add_vehicle( lcl_truck=>create(
      iv_make = `MAN` iv_model = `TGX`
      iv_price = 140 iv_color = `Weiß` iv_cargo = 1 ) ).

    io_rental->add_vehicle( lcl_truck=>create(
      iv_make = `Volvo` iv_model = `FH`
      iv_price = 160 iv_color = `Rot` iv_cargo = 25 ) ).

    io_rental->add_vehicle( lcl_truck=>create(
      iv_make = `Mercedes` iv_model = `Sprinter`
      iv_price = 80 iv_color = `Silber` iv_cargo = 2 ) ).

    io_rental->add_vehicle( lcl_truck=>create(
      iv_make = `Iveco` iv_model = `Daily`
      iv_price = 75 iv_color = `Blau` iv_cargo = 1 ) ).

    io_rental->add_vehicle( lcl_bus=>create(
      iv_make = `Mercedes` iv_model = `Citaro`
      iv_price = 200 iv_color = `Gelb` iv_seats = 40 ) ).

    io_rental->add_vehicle( lcl_bus=>create(
      iv_make = `MAN` iv_model = `Lion's Coach`
      iv_price = 250 iv_color = `Weiß` iv_seats = 50 ) ).

    io_rental->add_vehicle( lcl_bus=>create(
      iv_make = `Setra` iv_model = `S 515 HD`
      iv_price = 280 iv_color = `Silber` iv_seats = 49 ) ).

    io_rental->add_vehicle( lcl_bus=>create(
      iv_make = `Volvo` iv_model = `9700`
      iv_price = 260 iv_color = `Blau` iv_seats = 55 ) ).

    io_rental->add_vehicle( lcl_bus=>create(
      iv_make = `Neoplan` iv_model = `Skyliner`
      iv_price = 320 iv_color = `Rot` iv_seats = 80 ) ).

  ENDMETHOD.

ENDCLASS.





