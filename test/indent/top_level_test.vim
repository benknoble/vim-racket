set nocompatible
let &rtp = '../..,' . &rtp
syntax on
filetype indent on
new test.rkt
call setline(1, ['(define hello', '  (lambda ()', '    (display "Hello World")', '    (newline)))'])
call feedkeys("GoX\<Esc>", 'xt')
call assert_equal('X', getline(5), 'opening a line after a closed top-level form')
call setline(5, '    (display "next")')
5
normal! ==
call assert_equal(0, indent(5), 'closed top-level form')
%delete _
call setline(1, ['(module+ test'] + repeat(['    (check-true #t)'], 100) + ['    (check-true #t)'])
102
normal! ==
call assert_equal(4, indent(102), 'opener outside bounded lookback')
%delete _
call setline(1, ['(module+ test'] + repeat(['    (check-true #t)'], 99) + ['    (check-true #t)'])
101
normal! ==
call assert_equal(4, indent(101), 'opener at lookback boundary')
%delete _
call setline(1, repeat(['; comment'], 100) + ['    (display "next")'])
101
normal! ==
call assert_equal(0, indent(101), 'lookback reaches first line')
if !empty(v:errors)
  call writefile(v:errors, '/dev/stderr')
  cquit
endif
qa!
