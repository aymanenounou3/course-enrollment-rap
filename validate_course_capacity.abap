METHOD validateCourseCapacity.

  READ ENTITIES OF Z_I_PRJ_ENROLL IN LOCAL MODE
    ENTITY Z_I_PRJ_ENROLL
    FIELDS ( EnrollmentId CourseId )
    WITH CORRESPONDING #( keys )
    RESULT DATA(enrollments).

  LOOP AT enrollments INTO DATA(enrollment).

    SELECT SINGLE max_participants
      FROM zprj_course
      WHERE course_id = @enrollment-CourseId
      INTO @DATA(max_participants).

    IF sy-subrc <> 0.
      CONTINUE.
    ENDIF.

    SELECT COUNT( * )
      FROM zprj_enroll
      WHERE course_id = @enrollment-CourseId
      INTO @DATA(current_participants).

    IF current_participants >= max_participants.

      APPEND VALUE #(
        %tky = enrollment-%tky
      ) TO failed-Z_I_PRJ_ENROLL.

      APPEND VALUE #(
        %tky = enrollment-%tky

        %msg = new_message_with_text(
          severity = if_abap_behv_message=>severity-error
          text     = |Course { enrollment-CourseId } ist bereits voll|
        )

        %element-CourseId = if_abap_behv=>mk-on

      ) TO reported-Z_I_PRJ_ENROLL.

    ENDIF.

  ENDLOOP.

ENDMETHOD.