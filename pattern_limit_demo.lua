#!./lua

--string.pattern_limit(0)		-- demo no limit
--string.pattern_limit(8000000000)	-- demo limit large enough to run gsub
--string.pattern_limit(10000)		-- demo limit too small for gsub
--print("SPL=",string.pattern_limit())	-- demo fetch of limit
start = os.time()
print('running...')

ok, s = pcall(string.gsub,'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', 'a*a*a*a*a*a*a*b', 'X')
if ok then
	print('ran in ', os.difftime(os.time(), start), ' second(s)')
else
	print('FAILED: ',s)
end
