  lea R14,stack[R0]           ; init stack ptr
  load R1,x[R0]               ; load x
  jal R13,fact[R0]            ; call fact
  store R1,result[R0]         ; writeback result
  trap R0,R0,R0               ; halt
fact
  store R13,0[R14]            ; save return addr
  lea R14,4[R14]              ; allocate frame (4)
  store R10,-2[R14]           ; save R10
  store R11,-3[R14]           ; save R11
  lea R2,1[R0]
  cmp R1,R2                   ; n <= 1?
  jumple L1[R0]
  lea R2,1[R0]
  sub R10,R1,R2               ; __t0 = n - 1
  store R1,-1[R14]            ; spill n
  add R1,R0,R10               ; arg 0 = __t0
  jal R13,fact[R0]            ; call fact
  load R2,-1[R14]             ; restore n
  mul R11,R2,R1               ; __t2 = n * __t1
  add R1,R0,R11               ; return __t2
  jump ret_fact[R0]
  jump L0[R0]
L1
  lea R3,1[R0]
  add R1,R0,R3                ; return 1
  jump ret_fact[R0]
L0
ret_fact
  load R11,-3[R14]            ; restore R11
  load R10,-2[R14]            ; restore R10
  lea R14,-4[R14]             ; deallocate frame
  load R13,0[R14]             ; restore return addr
  jump 0[R13]                 ; return

x        data   5
result   data   0
stack    data   0
