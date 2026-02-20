  lea R14,stack[R0]           ; init stack ptr
  load R1,age[R0]             ; load age
  lea R2,18[R0]
  cmp R1,R2                   ; age < 18?
  jumplt L0[R0]
  lea R2,1[R0]
  store R2,status[R0]         ; writeback status
L0
  trap R0,R0,R0               ; halt

age      data   18
status   data   0
stack    data   0