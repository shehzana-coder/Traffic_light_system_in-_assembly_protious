.include "m328pdef.inc"

; Define pin positions for each traffic light on PORTD and PORTB
.equ RED1_LED = 2
.equ ORANGE1_LED = 3
.equ GREEN1_LED = 4

.equ RED2_LED = 5
.equ ORANGE2_LED = 6
.equ GREEN2_LED = 7

.equ RED3_LED = 8
.equ ORANGE3_LED = 9
.equ GREEN3_LED = 10

.equ RED4_LED = 11
.equ ORANGE4_LED = 12
.equ GREEN4_LED = 13

; Define delay values (for 4 second delay, adjust based on your clock speed)
.equ SEC_DELAY_HIGH = 0xFC
.equ SEC_DELAY_LOW = 0x00

; Define registers
.def temp = r16
.def delay_count_high = r17
.def delay_count_low = r18
.def sec_counter = r19

; Start of the program
.org 0x0000
rjmp RESET

RESET:
    ; Set pins 2 to 7 of PORTD as outputs
    ldi temp, (1 << RED1_LED) | (1 << ORANGE1_LED) | (1 << GREEN1_LED) | (1 << RED2_LED) | (1 << ORANGE2_LED) | (1 << GREEN2_LED)
    out DDRD, temp

    ; Set pins 8 to 13 as outputs (PORTB)
    ldi temp, (1 << (RED3_LED - 8)) | (1 << (ORANGE3_LED - 8)) | (1 << (GREEN3_LED - 8)) | (1 << (RED4_LED - 8)) | (1 << (ORANGE4_LED - 8)) | (1 << (GREEN4_LED - 8))
    out DDRB, temp

MAIN_LOOP:
    ; Light 1 Green, Light 2 Green, Light 3 Red, Light 4 Red
    ldi temp, (1 << GREEN1_LED) | (1 << GREEN2_LED)
    out PORTD, temp
    ldi temp, (1 << RED3_LED - 8) | (1 << RED4_LED - 8)
    out PORTB, temp
    ldi sec_counter, 100 ; Set the delay to 200 seconds
    rcall SEC_DELAY

    ; Light 1 Red, Light 2 Red, Light 3 Orange, Light 4 Orange
    ldi temp, (1 << RED1_LED) | (1 << RED2_LED)
    out PORTD, temp
    ldi temp, (1 << ORANGE3_LED - 8) | (1 << ORANGE4_LED - 8)
    out PORTB, temp
    ldi sec_counter, 50 ; Set the delay to 100 seconds
    rcall SEC_DELAY

    ; Light 1 Orange, Light 2 Orange, Light 3 Green, Light 4 Green
    ldi temp, (1 << ORANGE1_LED) | (1 << ORANGE2_LED)
    out PORTD, temp
    ldi temp, (1 << GREEN3_LED - 8) | (1 << GREEN4_LED - 8)
    out PORTB, temp
    ldi sec_counter, 100 ; Set the delay to 200 seconds
    rcall SEC_DELAY

    rjmp MAIN_LOOP

SEC_DELAY:
    ; Delay for the number of seconds in sec_counter
    SEC_DELAY_LOOP:
        ldi delay_count_high, SEC_DELAY_HIGH
        ldi delay_count_low, SEC_DELAY_LOW
    DELAY_LOOP:
        dec delay_count_low
        brne DELAY_LOOP
        dec delay_count_high
        brne DELAY_LOOP
        dec sec_counter
        brne SEC_DELAY_LOOP
    ret