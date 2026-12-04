// x0=array, x1=length, x2=48-byte results; calls both helpers for each element.
.text
.global analyze_array
.type analyze_array, %function
analyze_array:
        stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]

    mov x19, x0
    mov x20, x1
    mov x21, x2

    // Initialize all results to zero
    stur xzr, [x21, #0]
    stur xzr, [x21, #8]
    stur xzr, [x21, #16]
    stur xzr, [x21, #24]
    stur xzr, [x21, #32]
    stur xzr, [x21, #40]

    cmp x20, #0
    b.eq finish_array

    // Initialize minimum and maximum
    ldur x22, [x19, #0]
    stur x22, [x21, #0]
    stur x22, [x21, #8]

array_loop:
    ldur x22, [x19, #0]

    // Update sum
    ldur x3, [x21, #16]
    add x3, x3, x22
    stur x3, [x21, #16]

    // Update minimum and maximum
    mov x0, x22
    mov x1, x21
    bl update_min_max

    // Classify current value
    mov x0, x22
    bl classify_value

    cmp x0, #0
    b.lt count_negative
    b.gt count_positive

    ldur x3, [x21, #40]
    add x3, x3, #1
    stur x3, [x21, #40]
    b next_element

count_negative:
    ldur x3, [x21, #32]
    add x3, x3, #1
    stur x3, [x21, #32]
    b next_element

count_positive:
    ldur x3, [x21, #24]
    add x3, x3, #1
    stur x3, [x21, #24]

next_element:
    add x19, x19, #8
    sub x20, x20, #1
    cmp x20, #0
    b.ne array_loop

finish_array:
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
.size analyze_array, .-analyze_array
.section .note.GNU-stack,"",@progbits
