.MODEL SMALL
.STACK 100H

.DATA
    MENU_MSG DB 13,10,'===== STUDENT RESULT MANAGEMENT SYSTEM =====',13,10
             DB '1. Add Student',13,10,'2. Display All',13,10,'3. Search',13,10
             DB '4. Update',13,10,'5. Delete',13,10,'6. Generate Result',13,10
             DB '7. Top Performers',13,10,'8. Export Report',13,10,'9. Exit',13,10,'Choice: $'
    
    SEARCH_MENU DB 13,10,'1. By ID  2. By Name: $'
    UPDATE_MENU DB 13,10,'===== UPDATE MENU =====',13,10
                DB '1. ID',13,10
                DB '2. Name',13,10
                DB '3. Father Name',13,10
                DB '4. DOB',13,10
                DB '5. Semester',13,10
                DB '6. Subject',13,10
                DB '7. Address',13,10
                DB 'Choice: $'
    SUBJ_MENU DB 13,10,'Which Subject (1-5): $'
    FIELD_MENU DB 13,10,'===== UPDATE SUBJECT =====',13,10
               DB '1. Subject Name',13,10
               DB '2. Marks',13,10
               DB '3. Teacher',13,10
               DB 'Choice: $'
    
    ID_MSG DB 13,10,'Student ID: $'
    NAME_MSG DB 13,10,'Name (Letters & Spaces only): $'
    FNAME_MSG DB 13,10,'Father Name (Letters & Spaces only): $'
    DOB_MSG DB 13,10,'DOB (DD/MM/YYYY - Numbers & / only): $'
    ADDR_MSG DB 13,10,'Address: $'
    SEM_MSG DB 13,10,'Semester (1-8): $'
    SUBJ_COUNT_MSG DB 13,10,'Subjects (Max 5): $'
    SUBJ_NAME_MSG DB 13,10,'Subject Name (Letters & Spaces only): $'
    MARKS_MSG DB 13,10,'Marks (out of 100): $'
    TEACHER_MSG DB 13,10,'Teacher (Letters & Spaces only): $'
    TOP_MSG DB 13,10,'===== TOP 2 PERFORMERS =====',13,10,'$'
    REPORT_MSG DB 13,10,'===== COMPLETE CLASS REPORT =====',13,10,'$'
    REPORT_LINE DB '============================================',13,10,'$'
    RANK_MSG DB 'Rank #$'
    GRADE_MSG DB ' - Grade: $'
    STUDENT_AVERAGES DW 10 DUP(0)
    LBL_ID DB 13,10,13,10,'ID: $'
    LBL_NAME DB 13,10,'Name: $'
    LBL_FNAME DB 13,10,'Father: $'
    LBL_DOB DB 13,10,'DOB: $'
    LBL_ADDR DB 13,10,'Address: $'
    LBL_SEM DB 13,10,'Semester: $'
    LBL_SUBJECTS DB 13,10,'Subjects:',13,10,'$'
    LBL_SUBJ DB '  - $'
    LBL_MARKS DB ' (Marks: $'
    LBL_TEACHER DB ', Teacher: $'
    LBL_CLOSE DB ')$'
    
    RESULT_MSG DB 13,10,'===== RESULT =====',13,10,'$'
    GPA_MSG DB 13,10,'GPA: $'
    TOTAL_MSG DB 13,10,'Total Marks: $'
    AVG_MSG DB 13,10,'Average: $'
    OUTOF_MSG DB '/4.00$'
    PERCENT_MSG DB '%$'
    DOT_MSG DB '.$'
    
    SUCCESS_MSG DB 13,10,'Success!$'
    NOT_FOUND_MSG DB 13,10,'Not Found!$'
    FULL_MSG DB 13,10,'Database Full! (Max 10 students)$'
    INVALID_MSG DB 13,10,'Invalid!$'
    INVALID_CHAR_MSG DB 13,10,'ERROR: Invalid character! Only letters and spaces allowed.',13,10,'Please enter again: $'
    INVALID_NUM_MSG DB 13,10,'ERROR: Invalid input! Only numbers (0-9) allowed.',13,10,'Please enter again: $'
    INVALID_DOB_MSG DB 13,10,'ERROR: Invalid character! Only numbers (0-9) and / allowed.',13,10,'Please enter again: $'
    INVALID_DATE_MSG DB 13,10,'ERROR: Invalid date! Check day/month/year values.',13,10,'Please enter again: $'
    INVALID_FORMAT_MSG DB 13,10,'ERROR: Wrong format! Use DD/MM/YYYY (e.g., 15/08/2000).',13,10,'Please enter again: $'
    EMPTY_INPUT_MSG DB 13,10,'ERROR: Input cannot be empty! Please enter again: $'
    MARKS_RANGE_MSG DB 13,10,'ERROR: Marks must be between 0 and 100!',13,10,'Please enter again: $'
    PRESS_KEY DB 13,10,'Press key...$'
    NO_RECORDS DB 13,10,'No records!$'
    NL DB 13,10,'$'
    
    MAX_STUDENTS EQU 10
    STUDENT_COUNT DW 0
    
    STUDENT_IDS DW 10 DUP(0)
    STUDENT_NAMES DB 300 DUP('$')
    FATHER_NAMES DB 300 DUP('$')
    DOBS DB 150 DUP('$')
    ADDRESSES DB 500 DUP('$')
    SEMESTERS DB 10 DUP(0)
    SUBJ_COUNTS DB 10 DUP(0)
    
    SUBJ_NAMES DB 1000 DUP('$')
    SUBJ_MARKS DW 50 DUP(0)
    SUBJ_TEACHERS DB 1250 DUP('$')
    
    TEMP_MARKS DW 0
    TEMP_NAME DB 30 DUP('$')
    TEMP_DOB DB 15 DUP('$')
    CURRENT_INDEX DW 0
    CURRENT_SUBJECT DW 0
    INPUT_VALID DB 0
    NUMBER_VALID DB 0
    
    ; For date validation
    DAY_VAL DW 0
    MONTH_VAL DW 0
    YEAR_VAL DW 0
    MAX_DAY DW 0   
    
    
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX
    
MAIN_LOOP:
    CALL CLEAR_SCREEN
    LEA DX, MENU_MSG
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    
    CMP AL, '1'
    JE ADD_REC
    CMP AL, '2'
    JE DISP_REC
    CMP AL, '3'
    JE SEARCH_REC
    CMP AL, '4'
    JE UPDATE_REC
    CMP AL, '5'
    JE DEL_REC
    CMP AL, '6'
    JE CALC_REC 
    CMP AL, '7'
    JE TOP_REC
    CMP AL, '8'
    JE EXPORT_REC
    CMP AL, '9'
    JE EXIT_PRG
      
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP MAIN_LOOP

ADD_REC:
    CALL ADD_STUDENT
    JMP MAIN_LOOP
DISP_REC:
    CALL DISPLAY_ALL
    JMP MAIN_LOOP
SEARCH_REC:
    CALL SEARCH_STUDENT
    JMP MAIN_LOOP
UPDATE_REC:
    CALL UPDATE_STUDENT
    JMP MAIN_LOOP
DEL_REC:
    CALL DELETE_STUDENT
    JMP MAIN_LOOP
CALC_REC:
    CALL CALCULATE_RESULT
    JMP MAIN_LOOP     
TOP_REC:
    CALL SHOW_TOP_PERFORMERS
    JMP MAIN_LOOP
EXPORT_REC:
    CALL EXPORT_REPORT
    JMP MAIN_LOOP
EXIT_PRG:
    MOV AH, 4CH
    INT 21H
MAIN ENDP

CLEAR_SCREEN PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    MOV AH, 06H
    MOV AL, 0
    MOV BH, 07H
    MOV CX, 0
    MOV DX, 184FH
    INT 10H
    MOV AH, 02H
    MOV BH, 0
    MOV DX, 0
    INT 10H
    POP DX
    POP CX
    POP BX
    POP AX
    RET
CLEAR_SCREEN ENDP

PAUSE PROC
    PUSH AX
    PUSH DX
    LEA DX, PRESS_KEY
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    POP DX
    POP AX
    RET
PAUSE ENDP

CLEAR_BUFFER PROC
    PUSH AX
    PUSH CX
    PUSH DI
    
CB_LOOP:
    MOV BYTE PTR [DI], '$'
    INC DI
    LOOP CB_LOOP
    
    POP DI
    POP CX
    POP AX
    RET
CLEAR_BUFFER ENDP

CHECK_LEAP_YEAR PROC
    PUSH BX
    PUSH CX
    PUSH DX
    
    MOV AX, YEAR_VAL
    
    MOV BX, 4
    XOR DX, DX
    DIV BX
    CMP DX, 0
    JNE CLY_NOT_LEAP
    
    MOV AX, YEAR_VAL
    MOV BX, 100
    XOR DX, DX
    DIV BX
    CMP DX, 0
    JNE CLY_IS_LEAP
    
    MOV AX, YEAR_VAL
    MOV BX, 400
    XOR DX, DX
    DIV BX
    CMP DX, 0
    JE CLY_IS_LEAP
    
CLY_NOT_LEAP:
    MOV AX, 0
    JMP CLY_END
    
CLY_IS_LEAP:
    MOV AX, 1
    
CLY_END:
    POP DX
    POP CX
    POP BX
    RET
CHECK_LEAP_YEAR ENDP

GET_MAX_DAYS PROC
    PUSH AX
    PUSH BX
    
    MOV AX, MONTH_VAL
    
    CMP AX, 1
    JE GMD_31
    CMP AX, 2
    JE GMD_FEB
    CMP AX, 3
    JE GMD_31
    CMP AX, 4
    JE GMD_30
    CMP AX, 5
    JE GMD_31
    CMP AX, 6
    JE GMD_30
    CMP AX, 7
    JE GMD_31
    CMP AX, 8
    JE GMD_31
    CMP AX, 9
    JE GMD_30
    CMP AX, 10
    JE GMD_31
    CMP AX, 11
    JE GMD_30
    CMP AX, 12
    JE GMD_31
    
    MOV MAX_DAY, 0
    JMP GMD_END
    
GMD_30:
    MOV MAX_DAY, 30
    JMP GMD_END
    
GMD_31:
    MOV MAX_DAY, 31
    JMP GMD_END
    
GMD_FEB:
    CALL CHECK_LEAP_YEAR
    CMP AX, 1
    JE GMD_FEB_LEAP
    
    MOV MAX_DAY, 28
    JMP GMD_END
    
GMD_FEB_LEAP:
    MOV MAX_DAY, 29
    
GMD_END:
    POP BX
    POP AX
    RET
GET_MAX_DAYS ENDP

READ_STRING_ALPHA PROC
    PUSH AX
    PUSH BX
    PUSH DI
    
RSA_START:
    MOV BX, DI
    MOV INPUT_VALID, 0
    
RSA_LOOP:
    MOV AH, 01H
    INT 21H
    
    CMP AL, 13
    JE RSA_CHECK_EMPTY
    
    CMP AL, 08H
    JE RSA_BACKSPACE
    
    CMP AL, 32
    JE RSA_VALID_CHAR
    
    CMP AL, 'A'
    JB RSA_INVALID_CHAR
    CMP AL, 'Z'
    JBE RSA_VALID_CHAR
    
    CMP AL, 'a'
    JB RSA_INVALID_CHAR
    CMP AL, 'z'
    JBE RSA_VALID_CHAR
    
RSA_INVALID_CHAR:
    PUSH DI
    MOV CX, 30
    MOV DI, BX
    CALL CLEAR_BUFFER
    POP DI
    
    LEA DX, INVALID_CHAR_MSG
    MOV AH, 09H
    INT 21H
    
    MOV DI, BX
    JMP RSA_LOOP

RSA_BACKSPACE:
    CMP DI, BX
    JE RSA_LOOP
    
    DEC DI
    
    PUSH DX
    MOV DL, 08H
    MOV AH, 02H
    INT 21H
    MOV DL, ' '
    INT 21H
    MOV DL, 08H
    INT 21H
    POP DX
    JMP RSA_LOOP

RSA_VALID_CHAR:
    MOV [DI], AL
    INC DI
    JMP RSA_LOOP
    
RSA_CHECK_EMPTY:
    CMP DI, BX
    JE RSA_EMPTY
    
    MOV BYTE PTR [DI], '$'
    MOV INPUT_VALID, 1
    JMP RSA_DONE

RSA_EMPTY:
    PUSH DI
    MOV CX, 30
    MOV DI, BX
    CALL CLEAR_BUFFER
    POP DI
    
    LEA DX, EMPTY_INPUT_MSG
    MOV AH, 09H
    INT 21H
    
    MOV DI, BX
    JMP RSA_LOOP
    
RSA_DONE:
    POP DI
    POP BX
    POP AX
    RET
READ_STRING_ALPHA ENDP

VALIDATE_DATE PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    
    LEA SI, TEMP_DOB
    MOV INPUT_VALID, 0
    
    MOV AL, [SI]
    CMP AL, '$'
    JE VD_FORMAT_ERROR
    CMP AL, '0'
    JB VD_FORMAT_ERROR
    CMP AL, '9'
    JA VD_FORMAT_ERROR
    SUB AL, '0'
    MOV AH, 0
    MOV BX, 10
    MUL BX
    MOV DAY_VAL, AX
    
    INC SI
    MOV AL, [SI]
    CMP AL, '$'
    JE VD_FORMAT_ERROR
    CMP AL, '0'
    JB VD_FORMAT_ERROR
    CMP AL, '9'
    JA VD_FORMAT_ERROR
    SUB AL, '0'
    MOV AH, 0
    ADD DAY_VAL, AX
    
    INC SI
    MOV AL, [SI]
    CMP AL, '/'
    JNE VD_FORMAT_ERROR
    
    INC SI
    MOV AL, [SI]
    CMP AL, '$'
    JE VD_FORMAT_ERROR
    CMP AL, '0'
    JB VD_FORMAT_ERROR
    CMP AL, '9'
    JA VD_FORMAT_ERROR
    SUB AL, '0'
    MOV AH, 0
    MOV BX, 10
    MUL BX
    MOV MONTH_VAL, AX
    
    INC SI
    MOV AL, [SI]
    CMP AL, '$'
    JE VD_FORMAT_ERROR
    CMP AL, '0'
    JB VD_FORMAT_ERROR
    CMP AL, '9'
    JA VD_FORMAT_ERROR
    SUB AL, '0'
    MOV AH, 0
    ADD MONTH_VAL, AX
    
    INC SI
    MOV AL, [SI]
    CMP AL, '/'
    JNE VD_FORMAT_ERROR
    
    INC SI
    MOV AL, [SI]
    CMP AL, '$'
    JE VD_FORMAT_ERROR
    CMP AL, '0'
    JB VD_FORMAT_ERROR
    CMP AL, '9'
    JA VD_FORMAT_ERROR
    SUB AL, '0'
    MOV AH, 0
    MOV BX, 1000
    MUL BX
    MOV YEAR_VAL, AX
    
    INC SI
    MOV AL, [SI]
    CMP AL, '$'
    JE VD_FORMAT_ERROR
    CMP AL, '0'
    JB VD_FORMAT_ERROR
    CMP AL, '9'
    JA VD_FORMAT_ERROR
    SUB AL, '0'
    MOV AH, 0
    MOV BX, 100
    MUL BX
    ADD YEAR_VAL, AX
    
    INC SI
    MOV AL, [SI]
    CMP AL, '$'
    JE VD_FORMAT_ERROR
    CMP AL, '0'
    JB VD_FORMAT_ERROR
    CMP AL, '9'
    JA VD_FORMAT_ERROR
    SUB AL, '0'
    MOV AH, 0
    MOV BX, 10
    MUL BX
    ADD YEAR_VAL, AX
    
    INC SI
    MOV AL, [SI]
    CMP AL, '$'
    JE VD_FORMAT_ERROR
    CMP AL, '0'
    JB VD_FORMAT_ERROR
    CMP AL, '9'
    JA VD_FORMAT_ERROR
    SUB AL, '0'
    MOV AH, 0
    ADD YEAR_VAL, AX
    
    INC SI
    MOV AL, [SI]
    CMP AL, '$'
    JNE VD_FORMAT_ERROR
    
    MOV AX, MONTH_VAL
    CMP AX, 1
    JL VD_RANGE_ERROR
    CMP AX, 12
    JG VD_RANGE_ERROR
    
    MOV AX, YEAR_VAL
    CMP AX, 1900
    JL VD_RANGE_ERROR
    CMP AX, 2025
    JG VD_RANGE_ERROR
    
    MOV AX, DAY_VAL
    CMP AX, 1
    JL VD_RANGE_ERROR
    
    CALL GET_MAX_DAYS
    
    MOV AX, DAY_VAL
    CMP AX, MAX_DAY
    JG VD_RANGE_ERROR
    
    MOV INPUT_VALID, 1
    JMP VD_END

VD_FORMAT_ERROR:
    LEA DX, INVALID_FORMAT_MSG
    MOV AH, 09H
    INT 21H
    JMP VD_END

VD_RANGE_ERROR:
    LEA DX, INVALID_DATE_MSG
    MOV AH, 09H
    INT 21H
    
VD_END:
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
VALIDATE_DATE ENDP

READ_STRING_DOB PROC
    PUSH AX
    PUSH BX
    PUSH DI
    
RSD_START:
    MOV BX, DI
    MOV INPUT_VALID, 0
    
RSD_LOOP:
    MOV AH, 01H
    INT 21H
    
    CMP AL, 13
    JE RSD_CHECK_EMPTY
    
    CMP AL, 08H
    JE RSD_BACKSPACE
    
    CMP AL, '/'
    JE RSD_VALID_CHAR
    
    CMP AL, '0'
    JB RSD_INVALID_CHAR
    CMP AL, '9'
    JBE RSD_VALID_CHAR
    
RSD_INVALID_CHAR:
    PUSH DI
    MOV CX, 15
    MOV DI, BX
    CALL CLEAR_BUFFER
    POP DI
    
    LEA DX, INVALID_DOB_MSG
    MOV AH, 09H
    INT 21H
    
    MOV DI, BX
    JMP RSD_LOOP

RSD_BACKSPACE:
    CMP DI, BX
    JE RSD_LOOP
    
    DEC DI
    
    PUSH DX
    MOV DL, 08H
    MOV AH, 02H
    INT 21H
    MOV DL, ' '
    INT 21H
    MOV DL, 08H
    INT 21H
    POP DX
    JMP RSD_LOOP

RSD_VALID_CHAR:
    MOV [DI], AL
    INC DI
    JMP RSD_LOOP
    
RSD_CHECK_EMPTY:
    CMP DI, BX
    JE RSD_EMPTY
    
    MOV BYTE PTR [DI], '$'
    
    PUSH SI
    PUSH DI
    PUSH CX
    MOV SI, BX
    LEA DI, TEMP_DOB
    MOV CX, 15
RSD_COPY:
    MOV AL, [SI]
    MOV [DI], AL
    CMP AL, '$'
    JE RSD_COPY_DONE
    INC SI
    INC DI
    LOOP RSD_COPY
RSD_COPY_DONE:
    POP CX
    POP DI
    POP SI
    
    CALL VALIDATE_DATE
    
    CMP INPUT_VALID, 0
    JE RSD_START
    
    JMP RSD_DONE

RSD_EMPTY:
    PUSH DI
    MOV CX, 15
    MOV DI, BX
    CALL CLEAR_BUFFER
    POP DI
    
    LEA DX, EMPTY_INPUT_MSG
    MOV AH, 09H
    INT 21H
    
    MOV DI, BX
    JMP RSD_LOOP
    
RSD_DONE:
    POP DI
    POP BX
    POP AX
    RET
READ_STRING_DOB ENDP

READ_STRING PROC
    PUSH AX
    PUSH BX
    
RS_START:
    MOV BX, DI
    
RS_LOOP:
    MOV AH, 01H
    INT 21H
    
    CMP AL, 13
    JE RS_CHECK_EMPTY
    
    CMP AL, 08H
    JE RS_BACKSPACE
    
    MOV [DI], AL
    INC DI
    JMP RS_LOOP

RS_BACKSPACE:
    CMP DI, BX
    JE RS_LOOP
    
    DEC DI
    
    PUSH DX
    MOV DL, 08H
    MOV AH, 02H
    INT 21H
    MOV DL, ' '
    INT 21H
    MOV DL, 08H
    INT 21H
    POP DX
    JMP RS_LOOP

RS_CHECK_EMPTY:
    CMP DI, BX
    JE RS_EMPTY
    MOV INPUT_VALID, 1
    JMP RS_DONE

RS_EMPTY:
    PUSH DI
    MOV CX, 50
    MOV DI, BX
    CALL CLEAR_BUFFER
    POP DI
    
    LEA DX, EMPTY_INPUT_MSG
    MOV AH, 09H
    INT 21H
    
    MOV DI, BX
    JMP RS_LOOP

RS_DONE:
    MOV BYTE PTR [DI], '$'
    POP BX
    POP AX
    RET
READ_STRING ENDP

READ_NUMBER PROC
    PUSH BX
    PUSH CX
    PUSH DX
    
RN_START:
    XOR BX, BX
    MOV CX, 10
    MOV NUMBER_VALID, 0
    
RN_LOOP:
    MOV AH, 01H
    INT 21H
    
    CMP AL, 13
    JE RN_CHECK_EMPTY
    
    CMP AL, 08H
    JE RN_BACKSPACE
    
    CMP AL, '0'
    JB RN_INVALID_CHAR
    CMP AL, '9'
    JA RN_INVALID_CHAR
    
    SUB AL, '0'
    PUSH AX
    MOV AX, BX
    MUL CX
    MOV BX, AX
    POP AX
    XOR AH, AH
    ADD BX, AX
    JMP RN_LOOP

RN_INVALID_CHAR:
    XOR BX, BX
    
    LEA DX, INVALID_NUM_MSG
    MOV AH, 09H
    INT 21H
    
    JMP RN_LOOP

RN_BACKSPACE:
    CMP BX, 0
    JE RN_LOOP
    
    MOV AX, BX
    XOR DX, DX
    DIV CX
    MOV BX, AX
    
    PUSH DX
    MOV DL, 08H
    MOV AH, 02H
    INT 21H
    MOV DL, ' '
    INT 21H
    MOV DL, 08H
    INT 21H
    POP DX
    JMP RN_LOOP

RN_CHECK_EMPTY:
    CMP BX, 0
    JE RN_CHECK_IF_REALLY_EMPTY
    MOV NUMBER_VALID, 1
    JMP RN_DONE

RN_CHECK_IF_REALLY_EMPTY:
    MOV NUMBER_VALID, 1
    
RN_DONE:
    MOV AX, BX
    POP DX
    POP CX
    POP BX
    RET
READ_NUMBER ENDP

READ_MARKS PROC
    PUSH BX
    
RM_START:
    CALL READ_NUMBER
    
    CMP AX, 100
    JG RM_INVALID_RANGE
    
    JMP RM_DONE

RM_INVALID_RANGE:
    LEA DX, MARKS_RANGE_MSG
    MOV AH, 09H
    INT 21H
    JMP RM_START

RM_DONE:
    POP BX
    RET
READ_MARKS ENDP

PRINT_NUMBER PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    CMP AX, 0
    JNE PN_NOT_ZERO
    MOV DL, '0'
    MOV AH, 02H
    INT 21H
    JMP PN_END
PN_NOT_ZERO:
    MOV BX, 10
    XOR CX, CX
PN_DIV:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE PN_DIV
PN_PRINT:
    POP DX
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    LOOP PN_PRINT
PN_END:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUMBER ENDP

FIND_STUDENT_BY_ID PROC
    PUSH AX
    PUSH CX
    PUSH SI
    
    MOV CX, STUDENT_COUNT
    CMP CX, 0
    JE FSBI_NOT_FOUND
    
    LEA SI, STUDENT_IDS
    XOR BX, BX
FSBI_LOOP:
    CMP AX, [SI]
    JE FSBI_FOUND
    ADD SI, 2
    INC BX
    LOOP FSBI_LOOP
    
FSBI_NOT_FOUND:
    MOV BX, -1
FSBI_FOUND:
    POP SI
    POP CX
    POP AX
    RET
FIND_STUDENT_BY_ID ENDP

ADD_STUDENT PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    MOV AX, STUDENT_COUNT
    CMP AX, MAX_STUDENTS
    JGE AS_FULL
    
    LEA DX, ID_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_NUMBER
    
    CMP AX, 0
    JE AS_INVALID_ID
    
    PUSH AX
    CALL FIND_STUDENT_BY_ID
    CMP BX, -1
    JNE AS_EXISTS
    POP AX
    
    MOV BX, STUDENT_COUNT
    MOV CURRENT_INDEX, BX
    
    SHL BX, 1
    LEA SI, STUDENT_IDS
    ADD SI, BX
    MOV [SI], AX
    
    MOV BX, CURRENT_INDEX
    MOV AX, 30
    MUL BX
    LEA DI, STUDENT_NAMES
    ADD DI, AX
    LEA DX, NAME_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_ALPHA
    
    MOV BX, CURRENT_INDEX
    MOV AX, 30
    MUL BX
    LEA DI, FATHER_NAMES
    ADD DI, AX
    LEA DX, FNAME_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_ALPHA
    
    MOV BX, CURRENT_INDEX
    MOV AX, 15
    MUL BX
    LEA DI, DOBS
    ADD DI, AX
    LEA DX, DOB_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_DOB
    
    MOV BX, CURRENT_INDEX
    MOV AX, 50
    MUL BX
    LEA DI, ADDRESSES
    ADD DI, AX
    LEA DX, ADDR_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING
    
AS_GET_SEM:
    LEA DX, SEM_MSG
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'
    
    CMP AL, 1
    JL AS_INVALID_SEM
    CMP AL, 8
    JG AS_INVALID_SEM
    
    MOV BX, CURRENT_INDEX
    LEA SI, SEMESTERS
    ADD SI, BX
    MOV [SI], AL
    JMP AS_SEM_OK

AS_INVALID_SEM:
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    JMP AS_GET_SEM

AS_SEM_OK:
    
AS_GET_SUBJ_COUNT:
    LEA DX, SUBJ_COUNT_MSG
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'
    
    CMP AL, 0
    JLE AS_INVALID_SUBJ_COUNT
    CMP AL, 5
    JG AS_INVALID_SUBJ_COUNT
    
    MOV BX, CURRENT_INDEX
    LEA SI, SUBJ_COUNTS
    ADD SI, BX
    MOV [SI], AL
    
    MOV CL, AL
    XOR CH, CH
    MOV BYTE PTR [TEMP_MARKS], 0
    JMP AS_SUBJ_COUNT_OK

AS_INVALID_SUBJ_COUNT:
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    JMP AS_GET_SUBJ_COUNT

AS_SUBJ_COUNT_OK:

AS_SUBJ_LOOP:
    PUSH CX
    
    MOV BX, CURRENT_INDEX
    MOV AX, 100
    MUL BX
    MOV BX, AX
    MOV AL, BYTE PTR [TEMP_MARKS]
    MOV AH, 0
    MOV DX, 20
    MUL DX
    ADD BX, AX
    LEA DI, SUBJ_NAMES
    ADD DI, BX
    LEA DX, SUBJ_NAME_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_ALPHA
    
    MOV BX, CURRENT_INDEX
    MOV AX, 10
    MUL BX
    MOV BX, AX
    MOV AL, BYTE PTR [TEMP_MARKS]
    MOV AH, 0
    SHL AX, 1
    ADD BX, AX
    LEA SI, SUBJ_MARKS
    ADD SI, BX
    
    LEA DX, MARKS_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_MARKS
    
    MOV [SI], AX
    
    MOV BX, CURRENT_INDEX
    MOV AX, 125
    MUL BX
    MOV BX, AX
    MOV AL, BYTE PTR [TEMP_MARKS]
    MOV AH, 0
    MOV DX, 25
    MUL DX
    ADD BX, AX
    LEA DI, SUBJ_TEACHERS
    ADD DI, BX
    LEA DX, TEACHER_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_ALPHA
    
    INC BYTE PTR [TEMP_MARKS]
    POP CX
    LOOP AS_SUBJ_LOOP
    
    INC STUDENT_COUNT
    LEA DX, SUCCESS_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP AS_END

AS_INVALID_ID:
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP AS_END
    
AS_EXISTS:
    POP AX
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP AS_END
    
AS_FULL:
    LEA DX, FULL_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
AS_END:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
ADD_STUDENT ENDP

DISPLAY_ALL PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    CALL CLEAR_SCREEN
    CMP STUDENT_COUNT, 0
    JE DA_NO_REC
    
    MOV CX, STUDENT_COUNT
    XOR BX, BX
    
DA_STUDENT_LOOP:
    PUSH CX
    PUSH BX
    
    LEA DX, NL
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_ID
    MOV AH, 09H
    INT 21H
    SHL BX, 1
    LEA SI, STUDENT_IDS
    ADD SI, BX
    MOV AX, [SI]
    CALL PRINT_NUMBER
    SHR BX, 1
    
    LEA DX, LBL_NAME
    MOV AH, 09H
    INT 21H
    MOV AX, 30
    MUL BX
    LEA DX, STUDENT_NAMES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_FNAME
    MOV AH, 09H
    INT 21H
    MOV AX, 30
    MUL BX
    LEA DX, FATHER_NAMES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_DOB
    MOV AH, 09H
    INT 21H
    MOV AX, 15
    MUL BX
    LEA DX, DOBS
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_ADDR
    MOV AH, 09H
    INT 21H
    MOV AX, 50
    MUL BX
    LEA DX, ADDRESSES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_SEM
    MOV AH, 09H
    INT 21H
    LEA SI, SEMESTERS
    ADD SI, BX
    MOV AL, [SI]
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    LEA SI, SUBJ_COUNTS
    ADD SI, BX
    MOV CL, [SI]
    CMP CL, 0
    JE DA_NO_SUBJ
    
    LEA DX, LBL_SUBJECTS
    MOV AH, 09H
    INT 21H
    
    XOR CH, CH
    PUSH BX
    PUSH CX
    
    MOV AX, 100
    MUL BX
    LEA DI, SUBJ_NAMES
    ADD DI, AX
    
    MOV AX, 10
    MUL BX
    LEA SI, SUBJ_MARKS
    ADD SI, AX
    
    MOV AX, 125
    MUL BX
    PUSH AX
    LEA BP, SUBJ_TEACHERS
    POP AX
    ADD BP, AX
    
    POP CX
    
DA_SUBJ_LOOP:
    PUSH CX
    
    LEA DX, LBL_SUBJ
    MOV AH, 09H
    INT 21H
    
    PUSH DI
    MOV DX, DI
    MOV AH, 09H
    INT 21H
    POP DI
    
    LEA DX, LBL_MARKS
    MOV AH, 09H
    INT 21H
    
    PUSH SI
    MOV AX, [SI]
    CALL PRINT_NUMBER
    POP SI
    
    LEA DX, LBL_TEACHER
    MOV AH, 09H
    INT 21H
    
    PUSH BP
    MOV DX, BP
    MOV AH, 09H
    INT 21H
    POP BP
    
    LEA DX, LBL_CLOSE
    MOV AH, 09H
    INT 21H
    
    LEA DX, NL
    MOV AH, 09H
    INT 21H
    
    ADD DI, 20
    ADD SI, 2
    ADD BP, 25
    
    POP CX
    LOOP DA_SUBJ_LOOP
    
    POP BX
    
DA_NO_SUBJ:
    LEA DX, NL
    MOV AH, 09H
    INT 21H
    
    POP BX
    INC BX
    POP CX
    LOOP DA_STUDENT_LOOP
    JMP DA_END
    
DA_NO_REC:
    LEA DX, NO_RECORDS
    MOV AH, 09H
    INT 21H
DA_END:
    CALL PAUSE
    POP DX
    POP CX
    POP BX
    POP AX
    RET
DISPLAY_ALL ENDP

SEARCH_STUDENT PROC
    PUSH AX
    PUSH BX
    PUSH SI
    PUSH DI
    
    LEA DX, SEARCH_MENU
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    
    CMP AL, '1'
    JE SS_BY_ID
    CMP AL, '2'
    JNE SS_END
    
    LEA DX, NAME_MSG
    MOV AH, 09H
    INT 21H
    LEA DI, TEMP_NAME
    CALL READ_STRING_ALPHA
    
    MOV CX, STUDENT_COUNT
    XOR BX, BX
SS_NAME_LOOP:
    PUSH CX
    PUSH BX
    MOV AX, 30
    MUL BX
    LEA SI, STUDENT_NAMES
    ADD SI, AX
    LEA DI, TEMP_NAME
SS_CMP:
    MOV AL, [SI]
    MOV DL, [DI]
    CMP AL, '$'
    JE SS_CHK
    CMP AL, DL
    JNE SS_NAME_NEXT
    INC SI
    INC DI
    JMP SS_CMP
SS_CHK:
    CMP DL, '$'
    JE SS_NAME_FOUND
SS_NAME_NEXT:
    POP BX
    INC BX
    POP CX
    LOOP SS_NAME_LOOP
    JMP SS_NOT_FND
    
SS_NAME_FOUND:
    POP BX
    POP CX
    JMP SS_DISP
    
SS_BY_ID:
    LEA DX, ID_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_NUMBER
    CALL FIND_STUDENT_BY_ID
    CMP BX, -1
    JE SS_NOT_FND
    
SS_DISP:
    MOV CURRENT_INDEX, BX
    CALL CLEAR_SCREEN
    
    LEA DX, LBL_ID
    MOV AH, 09H
    INT 21H
    SHL BX, 1
    LEA SI, STUDENT_IDS
    ADD SI, BX
    MOV AX, [SI]
    CALL PRINT_NUMBER
    SHR BX, 1
    
    LEA DX, LBL_NAME
    MOV AH, 09H
    INT 21H
    MOV AX, 30
    MUL BX
    LEA DX, STUDENT_NAMES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    MOV BX, CURRENT_INDEX
    LEA DX, LBL_FNAME
    MOV AH, 09H
    INT 21H
    MOV AX, 30
    MUL BX
    LEA DX, FATHER_NAMES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    JMP SS_END
    
SS_NOT_FND:
    LEA DX, NOT_FOUND_MSG
    MOV AH, 09H
    INT 21H
SS_END:
    CALL PAUSE
    POP DI
    POP SI
    POP BX
    POP AX
    RET
SEARCH_STUDENT ENDP

; ============================================================================
; UPDATE_STUDENT - COMPLETE VERSION WITH 7 OPTIONS
; Option 1: Update ID (with duplicate check)
; Option 2: Update Name
; Option 3: Update Father Name
; Option 4: Update DOB
; Option 5: Update Semester
; Option 6: Update Subject (Name/Marks/Teacher)
; Option 7: Update Address
; ============================================================================
UPDATE_STUDENT PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH DI
    
    ; Get Student ID
    LEA DX, ID_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_NUMBER
    
    ; Find student
    CALL FIND_STUDENT_BY_ID
    CMP BX, -1
    JE US_NOT_FND
    
    ; Save student index
    MOV CURRENT_INDEX, BX
    
    ; Show update menu
    LEA DX, UPDATE_MENU
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    
    ; Check which option
    CMP AL, '1'
    JE US_ID
    CMP AL, '2'
    JE US_NAME
    CMP AL, '3'
    JE US_FNAME
    CMP AL, '4'
    JE US_DOB
    CMP AL, '5'
    JE US_SEMESTER
    CMP AL, '6'
    JE US_SUBJECT
    CMP AL, '7'
    JE US_ADDRESS
    JMP US_INVALID

; ===== OPTION 1: UPDATE ID (WITH DUPLICATE CHECK) =====
US_ID:
    LEA DX, ID_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_NUMBER
    
    ; Save new ID temporarily
    PUSH AX
    
    ; Check for duplicate (exclude current student)
    MOV CX, STUDENT_COUNT
    CMP CX, 0
    JE US_ID_NO_DUP
    
    LEA SI, STUDENT_IDS
    XOR BX, BX
    
US_ID_CHECK_LOOP:
    ; Skip current student
    MOV DX, CURRENT_INDEX
    CMP BX, DX
    JE US_ID_SKIP
    
    ; Check if ID already exists
    CMP AX, [SI]
    JE US_ID_DUPLICATE
    
US_ID_SKIP:
    ADD SI, 2
    INC BX
    LOOP US_ID_CHECK_LOOP
    
US_ID_NO_DUP:
    ; No duplicate found, update ID
    POP AX
    MOV BX, CURRENT_INDEX
    SHL BX, 1
    LEA SI, STUDENT_IDS
    ADD SI, BX
    MOV [SI], AX
    JMP US_OK
    
US_ID_DUPLICATE:
    ; Duplicate found, show error
    POP AX
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP US_END

; ===== OPTION 2: UPDATE NAME =====
US_NAME:
    MOV BX, CURRENT_INDEX
    MOV AX, 30
    MUL BX
    LEA DI, STUDENT_NAMES
    ADD DI, AX
    
    LEA DX, NAME_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_ALPHA
    JMP US_OK

; ===== OPTION 3: UPDATE FATHER NAME =====
US_FNAME:
    MOV BX, CURRENT_INDEX
    MOV AX, 30
    MUL BX
    LEA DI, FATHER_NAMES
    ADD DI, AX
    
    LEA DX, FNAME_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_ALPHA
    JMP US_OK

; ===== OPTION 4: UPDATE DOB =====
US_DOB:
    MOV BX, CURRENT_INDEX
    MOV AX, 15
    MUL BX
    LEA DI, DOBS
    ADD DI, AX
    
    LEA DX, DOB_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_DOB
    JMP US_OK

; ===== OPTION 5: UPDATE SEMESTER =====
US_SEMESTER:
US_GET_SEM:
    LEA DX, SEM_MSG
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'
    
    CMP AL, 1
    JL US_INVALID_SEM
    CMP AL, 8
    JG US_INVALID_SEM
    
    MOV BX, CURRENT_INDEX
    LEA SI, SEMESTERS
    ADD SI, BX
    MOV [SI], AL
    JMP US_OK

US_INVALID_SEM:
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    JMP US_GET_SEM

; ===== OPTION 6: UPDATE SUBJECT =====
US_SUBJECT:
    ; Check if student has subjects
    MOV BX, CURRENT_INDEX
    LEA SI, SUBJ_COUNTS
    ADD SI, BX
    MOV CL, [SI]
    CMP CL, 0
    JE US_NO_SUBJECTS
    
    ; Get subject number (1-5)
US_GET_SUBJ_NUM:
    LEA DX, SUBJ_MENU
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'
    
    ; Validate subject number
    CMP AL, 1
    JL US_INVALID_SUBJ_NUM
    CMP AL, CL
    JG US_INVALID_SUBJ_NUM
    
    ; Convert to 0-based index and save
    SUB AL, 1
    MOV BYTE PTR [CURRENT_SUBJECT], AL
    
    ; Show field menu (Name/Marks/Teacher)
    LEA DX, FIELD_MENU
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    
    CMP AL, '1'
    JE US_SUBJ_NAME
    CMP AL, '2'
    JE US_SUBJ_MARKS
    CMP AL, '3'
    JE US_SUBJ_TEACHER
    JMP US_INVALID_FIELD

US_NO_SUBJECTS:
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP US_END

US_INVALID_SUBJ_NUM:
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    JMP US_GET_SUBJ_NUM

US_INVALID_FIELD:
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP US_END

; ----- Update Subject Name -----
US_SUBJ_NAME:
    ; Calculate address: STUDENT_INDEX * 100 + SUBJECT_INDEX * 20
    MOV BX, CURRENT_INDEX
    MOV AX, 100
    MUL BX
    MOV BX, AX
    
    MOV AL, BYTE PTR [CURRENT_SUBJECT]
    MOV AH, 0
    MOV DX, 20
    MUL DX
    ADD BX, AX
    
    LEA DI, SUBJ_NAMES
    ADD DI, BX
    
    LEA DX, SUBJ_NAME_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_ALPHA
    JMP US_OK

; ----- Update Subject Marks -----
US_SUBJ_MARKS:
    ; Calculate address: STUDENT_INDEX * 10 * 2 + SUBJECT_INDEX * 2
    MOV BX, CURRENT_INDEX
    MOV AX, 10
    MUL BX
    MOV BX, AX
    
    MOV AL, BYTE PTR [CURRENT_SUBJECT]
    MOV AH, 0
    SHL AX, 1           ; Multiply by 2 (word size)
    ADD BX, AX
    
    LEA SI, SUBJ_MARKS
    ADD SI, BX
    
    LEA DX, MARKS_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_MARKS
    MOV [SI], AX
    JMP US_OK

; ----- Update Subject Teacher -----
US_SUBJ_TEACHER:
    ; Calculate address: STUDENT_INDEX * 125 + SUBJECT_INDEX * 25
    MOV BX, CURRENT_INDEX
    MOV AX, 125
    MUL BX
    MOV BX, AX
    
    MOV AL, BYTE PTR [CURRENT_SUBJECT]
    MOV AH, 0
    MOV DX, 25
    MUL DX
    ADD BX, AX
    
    LEA DI, SUBJ_TEACHERS
    ADD DI, BX
    
    LEA DX, TEACHER_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING_ALPHA
    JMP US_OK

; ===== OPTION 7: UPDATE ADDRESS =====
US_ADDRESS:
    MOV BX, CURRENT_INDEX
    MOV AX, 50
    MUL BX
    LEA DI, ADDRESSES
    ADD DI, AX
    
    LEA DX, ADDR_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_STRING
    JMP US_OK

; ===== Error Handlers =====
US_INVALID:
    LEA DX, INVALID_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP US_END
    
US_OK:
    LEA DX, SUCCESS_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP US_END
    
US_NOT_FND:
    LEA DX, NOT_FOUND_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    
US_END:
    POP DI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
UPDATE_STUDENT ENDP

DELETE_STUDENT PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
    
    LEA DX, ID_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_NUMBER
    CALL FIND_STUDENT_BY_ID
    CMP BX, -1
    JE DS_NOT_FND
    
    MOV SI, BX
    INC SI
    MOV CX, STUDENT_COUNT
    SUB CX, BX
    DEC CX
    CMP CX, 0
    JE DS_LAST
    
DS_SHIFT_LOOP:
    PUSH CX
    
    MOV BX, SI
    SHL BX, 1
    LEA DI, STUDENT_IDS
    ADD DI, BX
    MOV AX, [DI]
    SUB DI, 2
    MOV [DI], AX
    
    INC SI
    POP CX
    LOOP DS_SHIFT_LOOP
    
DS_LAST:
    DEC STUDENT_COUNT
    LEA DX, SUCCESS_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
    JMP DS_END
    
DS_NOT_FND:
    LEA DX, NOT_FOUND_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
DS_END:
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
DELETE_STUDENT ENDP

CALCULATE_RESULT PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    LEA DX, ID_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_NUMBER
    CALL FIND_STUDENT_BY_ID
    CMP BX, -1
    JE CR_NOT_FND
    
    MOV CURRENT_INDEX, BX
    LEA SI, SUBJ_COUNTS
    ADD SI, BX
    MOV CL, [SI]
    CMP CL, 0
    JE CR_NOT_FND
    
    XOR CH, CH
    PUSH CX
    MOV TEMP_MARKS, 0
    
    MOV BX, CURRENT_INDEX
    MOV AX, 10
    MUL BX
    LEA SI, SUBJ_MARKS
    ADD SI, AX
    
    POP CX
    PUSH CX
    
CR_LOOP:
    MOV AX, [SI]
    ADD TEMP_MARKS, AX
    ADD SI, 2
    LOOP CR_LOOP
    
    CALL CLEAR_SCREEN
    LEA DX, RESULT_MSG
    MOV AH, 09H
    INT 21H
    
    LEA DX, TOTAL_MSG
    MOV AH, 09H
    INT 21H
    MOV AX, TEMP_MARKS
    CALL PRINT_NUMBER
    
    POP CX
    PUSH CX
    
    MOV AX, TEMP_MARKS
    XOR DX, DX
    DIV CX
    
    PUSH AX
    
    LEA DX, AVG_MSG
    MOV AH, 09H
    INT 21H
    
    POP AX
    PUSH AX
    CALL PRINT_NUMBER
    
    LEA DX, PERCENT_MSG
    MOV AH, 09H
    INT 21H
    
    POP AX
    MOV BX, 4
    MUL BX
    
    MOV BX, 100
    XOR DX, DX
    DIV BX
    
    PUSH DX
    PUSH AX
    
    LEA DX, GPA_MSG
    MOV AH, 09H
    INT 21H
    
    POP AX
    CALL PRINT_NUMBER
    
    LEA DX, DOT_MSG
    MOV AH, 09H
    INT 21H
    
    POP AX
    MOV BX, 10
    MUL BX
    MOV BX, 100
    XOR DX, DX
    DIV BX
    
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    MOV AX, DX
    MOV BX, 10
    MUL BX
    MOV BX, 100
    XOR DX, DX
    DIV BX
    
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    LEA DX, OUTOF_MSG
    MOV AH, 09H
    INT 21H
    
    POP CX
    
    CALL PAUSE
    JMP CR_END
    
CR_NOT_FND:
    LEA DX, NOT_FOUND_MSG
    MOV AH, 09H
    INT 21H
    CALL PAUSE
CR_END:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
CALCULATE_RESULT ENDP 
PRINT_GRADE PROC
    PUSH AX
    PUSH DX
    CMP AX, 90
    JGE PG_APLUS
    CMP AX, 80
    JGE PG_A
    CMP AX, 70
    JGE PG_B
    CMP AX, 60
    JGE PG_C
    CMP AX, 50
    JGE PG_D
    MOV DL, 'F'
    MOV AH, 02H
    INT 21H
    JMP PG_END
PG_APLUS:
    MOV DL, 'A'
    MOV AH, 02H
    INT 21H
    MOV DL, '+'
    INT 21H
    JMP PG_END
PG_A:
    MOV DL, 'A'
    MOV AH, 02H
    INT 21H
    JMP PG_END
PG_B:
    MOV DL, 'B'
    MOV AH, 02H
    INT 21H
    JMP PG_END
PG_C:
    MOV DL, 'C'
    MOV AH, 02H
    INT 21H
    JMP PG_END
PG_D:
    MOV DL, 'D'
    MOV AH, 02H
    INT 21H
PG_END:
    POP DX
    POP AX
    RET
PRINT_GRADE ENDP

; ============ TOP PERFORMERS (Top 2 Students) ============
SHOW_TOP_PERFORMERS PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    CALL CLEAR_SCREEN
    CMP STUDENT_COUNT, 0
    JE STP_NO_REC
    
    ; Calculate all averages first
    MOV CX, STUDENT_COUNT
    XOR BX, BX
    
STP_CALC_LOOP:
    PUSH CX
    PUSH BX
    
    LEA SI, SUBJ_COUNTS
    ADD SI, BX
    MOV CL, [SI]
    CMP CL, 0
    JE STP_SKIP_CALC
    
    MOV TEMP_MARKS, 0
    XOR CH, CH
    PUSH CX
    
    MOV AX, 10
    MUL BX
    LEA SI, SUBJ_MARKS
    ADD SI, AX
    
    POP CX
    PUSH CX
    
STP_SUM_LOOP:
    MOV AX, [SI]
    ADD TEMP_MARKS, AX
    ADD SI, 2
    LOOP STP_SUM_LOOP
    
    POP CX
    MOV AX, TEMP_MARKS
    XOR DX, DX
    DIV CX
    
    POP BX
    PUSH BX
    SHL BX, 1
    LEA SI, STUDENT_AVERAGES
    ADD SI, BX
    MOV [SI], AX
    SHR BX, 1
    JMP STP_NEXT_CALC
    
STP_SKIP_CALC:
    POP BX
    PUSH BX
    SHL BX, 1
    LEA SI, STUDENT_AVERAGES
    ADD SI, BX
    MOV WORD PTR [SI], 0
    SHR BX, 1
    
STP_NEXT_CALC:
    POP BX
    INC BX
    POP CX
    LOOP STP_CALC_LOOP
    
    ; Display Top 2 Performers
    LEA DX, TOP_MSG
    MOV AH, 09H
    INT 21H
    LEA DX, REPORT_LINE
    MOV AH, 09H
    INT 21H
    
    ; Show top 2 students only
    MOV CX, STUDENT_COUNT
    CMP CX, 2
    JLE STP_SHOW_ALL
    MOV CX, 2
    
STP_SHOW_ALL:
    PUSH CX
    MOV BX, 0
    
STP_RANK_LOOP:
    PUSH CX
    PUSH BX
    
    ; Find highest average
    MOV CX, STUDENT_COUNT
    XOR BX, BX
    MOV DX, 0
    LEA SI, STUDENT_AVERAGES
    
STP_FIND_MAX:
    MOV AX, [SI]
    CMP AX, DX
    JLE STP_NOT_MAX
    MOV DX, AX
    MOV DI, BX
STP_NOT_MAX:
    ADD SI, 2
    INC BX
    LOOP STP_FIND_MAX
    
    ; Display this student
    LEA DX, NL
    MOV AH, 09H
    INT 21H
    LEA DX, RANK_MSG
    MOV AH, 09H
    INT 21H
    
    POP BX
    INC BX
    MOV AX, BX
    CALL PRINT_NUMBER
    PUSH BX
    
    LEA DX, LBL_ID
    MOV AH, 09H
    INT 21H
    MOV BX, DI
    SHL BX, 1
    LEA SI, STUDENT_IDS
    ADD SI, BX
    MOV AX, [SI]
    CALL PRINT_NUMBER
    SHR BX, 1
    
    LEA DX, LBL_NAME
    MOV AH, 09H
    INT 21H
    MOV AX, 30
    MUL BX
    LEA DX, STUDENT_NAMES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_FNAME
    MOV AH, 09H
    INT 21H
    MOV AX, 30
    MUL BX
    LEA DX, FATHER_NAMES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_SEM
    MOV AH, 09H
    INT 21H
    LEA SI, SEMESTERS
    ADD SI, BX
    MOV AL, [SI]
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    LEA DX, AVG_MSG
    MOV AH, 09H
    INT 21H
    MOV BX, DI
    SHL BX, 1
    LEA SI, STUDENT_AVERAGES
    ADD SI, BX
    MOV AX, [SI]
    CALL PRINT_NUMBER
    LEA DX, PERCENT_MSG
    MOV AH, 09H
    INT 21H
    
    LEA DX, GRADE_MSG
    MOV AH, 09H
    INT 21H
    MOV AX, [SI]
    CALL PRINT_GRADE
    
    ; Mark as shown (set to 0)
    MOV WORD PTR [SI], 0
    
    POP BX
    POP CX
    LOOP STP_RANK_LOOP
    
    POP CX
    JMP STP_END
    
STP_NO_REC:
    LEA DX, NO_RECORDS
    MOV AH, 09H
    INT 21H
    
STP_END:
    CALL PAUSE
    POP DX
    POP CX
    POP BX
    POP AX
    RET
SHOW_TOP_PERFORMERS ENDP

; ============ EXPORT REPORT (All Students) ============
EXPORT_REPORT PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    CALL CLEAR_SCREEN
    CMP STUDENT_COUNT, 0
    JE ER_NO_REC
    
    LEA DX, REPORT_MSG
    MOV AH, 09H
    INT 21H
    LEA DX, REPORT_LINE
    MOV AH, 09H
    INT 21H
    
    MOV CX, STUDENT_COUNT
    XOR BX, BX
    
ER_STUDENT_LOOP:
    PUSH CX
    PUSH BX
    
    LEA DX, NL
    MOV AH, 09H
    INT 21H
    LEA DX, REPORT_LINE
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_ID
    MOV AH, 09H
    INT 21H
    SHL BX, 1
    LEA SI, STUDENT_IDS
    ADD SI, BX
    MOV AX, [SI]
    CALL PRINT_NUMBER
    SHR BX, 1
    
    LEA DX, LBL_NAME
    MOV AH, 09H
    INT 21H
    MOV AX, 30
    MUL BX
    LEA DX, STUDENT_NAMES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_FNAME
    MOV AH, 09H
    INT 21H
    MOV AX, 30
    MUL BX
    LEA DX, FATHER_NAMES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_DOB
    MOV AH, 09H
    INT 21H
    MOV AX, 15
    MUL BX
    LEA DX, DOBS
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_ADDR
    MOV AH, 09H
    INT 21H
    MOV AX, 50
    MUL BX
    LEA DX, ADDRESSES
    ADD DX, AX
    MOV AH, 09H
    INT 21H
    
    LEA DX, LBL_SEM
    MOV AH, 09H
    INT 21H
    LEA SI, SEMESTERS
    ADD SI, BX
    MOV AL, [SI]
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    ; Calculate and show average
    LEA SI, SUBJ_COUNTS
    ADD SI, BX
    MOV CL, [SI]
    CMP CL, 0
    JE ER_NO_AVG
    
    LEA DX, LBL_SUBJECTS
    MOV AH, 09H
    INT 21H
    
    MOV TEMP_MARKS, 0
    XOR CH, CH
    PUSH CX
    
    MOV AX, 100
    MUL BX
    LEA DI, SUBJ_NAMES
    ADD DI, AX
    
    MOV AX, 10
    MUL BX
    LEA SI, SUBJ_MARKS
    ADD SI, AX
    
    POP CX
    PUSH CX
    
ER_SUBJ_LOOP:
    PUSH CX
    
    LEA DX, LBL_SUBJ
    MOV AH, 09H
    INT 21H
    
    PUSH DI
    MOV DX, DI
    MOV AH, 09H
    INT 21H
    POP DI
    
    LEA DX, LBL_MARKS
    MOV AH, 09H
    INT 21H
    
    PUSH SI
    MOV AX, [SI]
    PUSH AX
    CALL PRINT_NUMBER
    POP AX
    ADD TEMP_MARKS, AX
    POP SI
    
    LEA DX, LBL_CLOSE
    MOV AH, 09H
    INT 21H
    LEA DX, NL
    MOV AH, 09H
    INT 21H
    
    ADD DI, 20
    ADD SI, 2
    
    POP CX
    LOOP ER_SUBJ_LOOP
    
    POP CX
    MOV AX, TEMP_MARKS
    XOR DX, DX
    DIV CX
    
    PUSH AX
    LEA DX, TOTAL_MSG
    MOV AH, 09H
    INT 21H
    MOV AX, TEMP_MARKS
    CALL PRINT_NUMBER
    
    LEA DX, AVG_MSG
    MOV AH, 09H
    INT 21H
    POP AX
    PUSH AX
    CALL PRINT_NUMBER
    LEA DX, PERCENT_MSG
    MOV AH, 09H
    INT 21H
    
    LEA DX, GRADE_MSG
    MOV AH, 09H
    INT 21H
    POP AX
    CALL PRINT_GRADE
    
    JMP ER_NEXT_STUDENT
    
ER_NO_AVG:
    LEA DX, NL
    MOV AH, 09H
    INT 21H
    
ER_NEXT_STUDENT:
    LEA DX, NL
    MOV AH, 09H
    INT 21H
    
    POP BX
    INC BX
    POP CX
    LOOP ER_STUDENT_LOOP
    
    LEA DX, REPORT_LINE
    MOV AH, 09H
    INT 21H
    JMP ER_END
    
ER_NO_REC:
    LEA DX, NO_RECORDS
    MOV AH, 09H
    INT 21H
    
ER_END:
    CALL PAUSE
    POP DX
    POP CX
    POP BX
    POP AX
    RET
EXPORT_REPORT ENDP

END MAIN

END MAIN
