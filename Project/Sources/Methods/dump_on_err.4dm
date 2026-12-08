//%attributes = {"invisible":true}
// Error dump: logs the first error of the error chain to stderr and continues.
var $first : Object
ON ERR CALL(""; ek local)   // a failure in here must not re-enter
$first:=Last errors[0]
LOG EVENT(Into system standard outputs; "failed in "+Error method+":"+String(Error line)+" ("+String($first.errCode)+"): "+$first.message)
