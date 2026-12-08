# ============================================================
# Project 5: Greatest Common Divisor (GCD) Calculator
# Course  : Computer Architecture - MIPS Assembly (QtSpim)
# Method  : Euclidean algorithm (repeated division, remainder via mfhi)
# Behavior: GCD(A,0) = A ; GCD(0,0) is defined as 0 (message shown)
#           Negative inputs are rejected and re-requested.
# ============================================================

        .data
prompt_a:   .asciiz "Enter integer A (non-negative): "
prompt_b:   .asciiz "Enter integer B (non-negative): "
err_neg:    .asciiz "Error: negative number. Please enter a value >= 0.\n"
msg_zero:   .asciiz "GCD(0,0) is undefined; defined as 0 in this program.\n"
msg_trace:  .asciiz "Trace (A, B, R):\n"
msg_res:    .asciiz "GCD = "

        .text
        .globl main

main:
# ---------- read A (validate >= 0) ----------
read_a:
        li   $v0, 4
        la   $a0, prompt_a
        syscall
        li   $v0, 5                 # read integer
        syscall
        bgez $v0, store_a           # non-negative -> accept
        li   $v0, 4
        la   $a0, err_neg
        syscall
        j    read_a
store_a:
        move $s0, $v0               # $s0 = A

# ---------- read B (validate >= 0) ----------
read_b:
        li   $v0, 4
        la   $a0, prompt_b
        syscall
        li   $v0, 5
        syscall
        bgez $v0, store_b
        li   $v0, 4
        la   $a0, err_neg
        syscall
        j    read_b
store_b:
        move $s1, $v0               # $s1 = B

# ---------- special case GCD(0,0) ----------
        or   $t0, $s0, $s1
        bnez $t0, do_gcd            # at least one non-zero
        li   $v0, 4
        la   $a0, msg_zero
        syscall
        j    show_result            # A is already 0

# ---------- Euclidean algorithm ----------
do_gcd:
        li   $v0, 4
        la   $a0, msg_trace
        syscall
loop:
        beqz $s1, show_result       # if B == 0, GCD = A
        div  $s0, $s1               # A / B
        mfhi $t1                    # R = A mod B

        # print trace line: A  B  R
        li   $v0, 1
        move $a0, $s0
        syscall
        li   $v0, 11
        li   $a0, ' '
        syscall
        li   $v0, 1
        move $a0, $s1
        syscall
        li   $v0, 11
        li   $a0, ' '
        syscall
        li   $v0, 1
        move $a0, $t1
        syscall
        li   $v0, 11
        li   $a0, 10                # newline (portable: QtSpim & spim)
        syscall

        move $s0, $s1               # A = B
        move $s1, $t1               # B = R
        j    loop

# ---------- print result ----------
show_result:
        li   $v0, 4
        la   $a0, msg_res
        syscall
        li   $v0, 1
        move $a0, $s0
        syscall

        li   $v0, 10                # exit
        syscall
