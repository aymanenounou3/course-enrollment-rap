CLASS zcl_prj_eml_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS ZCL_PRJ_EML_TEST IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


*---------------------------------------------------------------------*
* NEGATIVER STATUS-TEST
*
* E0007 hat bereits Status CANCELLED.
*
* approve darf deshalb NICHT funktionieren.
*---------------------------------------------------------------------*

    READ ENTITIES OF z_i_prj_enroll
      ENTITY z_i_prj_enroll
      ALL FIELDS
      WITH VALUE #(
        (
          EnrollmentId = 'E0007'
        )
      )
      RESULT DATA(before_test)
      FAILED DATA(before_failed)
      REPORTED DATA(before_reported).

    out->write( |--- VOR DEM TEST ---| ).
    out->write( before_test ).


*---------------------------------------------------------------------*
* APPROVE AUF CANCELLED AUSFÜHREN
*---------------------------------------------------------------------*

    MODIFY ENTITIES OF z_i_prj_enroll
      ENTITY z_i_prj_enroll
      EXECUTE approve
      FROM VALUE #(
        (
          EnrollmentId = 'E0007'
        )
      )
      RESULT DATA(action_result)
      FAILED DATA(action_failed)
      REPORTED DATA(action_reported).

    out->write( |--- UNGUELTIGER APPROVE TEST ---| ).

    out->write( |FAILED:| ).
    out->write( action_failed ).

    out->write( |REPORTED:| ).
    out->write( action_reported ).

    out->write( |RESULT:| ).
    out->write( action_result ).


*---------------------------------------------------------------------*
* COMMIT
*---------------------------------------------------------------------*

    COMMIT ENTITIES
      RESPONSE OF z_i_prj_enroll
      FAILED DATA(commit_failed)
      REPORTED DATA(commit_reported).

    out->write( |--- COMMIT ---| ).
    out->write( commit_failed ).
    out->write( commit_reported ).


*---------------------------------------------------------------------*
* DANACH NOCHMAL LESEN
*
* E0007 muss weiterhin CANCELLED sein.
*---------------------------------------------------------------------*

    READ ENTITIES OF z_i_prj_enroll
      ENTITY z_i_prj_enroll
      ALL FIELDS
      WITH VALUE #(
        (
          EnrollmentId = 'E0007'
        )
      )
      RESULT DATA(after_test)
      FAILED DATA(after_failed)
      REPORTED DATA(after_reported).

    out->write( |--- NACH DEM TEST ---| ).
    out->write( after_test ).


  ENDMETHOD.
ENDCLASS.