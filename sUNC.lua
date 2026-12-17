
local function fankshan()
	local results = {["cache.invalidate"]=false,["cache.iscached"]=false,["cache.replace"]=false,cloneref=false,compareinstances=false,clonefunction=false,["crypt.generatebytes"]=false,["crypt.generatekey"]=false,getrenv=false,["crypt.decrypt"]=false,["crypt.encrypt"]=false,["crypt.hash"]=false,base64_encode=false,base64_decode=false,["debug.getconstant"]=false,["debug.getconstants"]=false,["debug.getinfo"]=false,["debug.getproto"]=false,["debug.getprotos"]=false,["debug.getstack"]=false,["debug.getupvalue"]=false,["debug.getupvalues"]=false,["debug.setconstant"]=false,["debug.setstack"]=false,getgc=false,getgenv_access=false,filtergc=false,getloadedmodules=false,getrunningscripts=false,getscripthash=false,getscripts=false,getsenv=false,hookfunction=false,hookmetamethod=false,iscclosure=false,isexecutorclosure=false,islclosure=false,newcclosure=false,setreadonly=false,checkcaller=false,lz4compress=false,lz4decompress=false,isrbxactive=false,fireclickdetector=false,getscriptclosure=false,request=false,getcallbackvalue=false,getconnections=false,listfiles=false,writefile=false,isfolder=false,makefolder=false,appendfile=false,isfile=false,delfolder=false,delfile=false,loadfile=false,getcustomasset=false,gethui=false,gethiddenproperty=false,sethiddenproperty=false,getrawmetatable=false,isreadonly=false,getnamecallmethod=false,setscriptable=false,isscriptable=false,getinstances=false,getnilinstances=false,fireproximityprompt=false,setrawmetatable=false,getthreadidentity=false,setthreadidentity=false,getrenderproperty=false,setrenderproperty=false,["Drawing.new"]=false,["Drawing.Fonts"]=false,cleardrawcache=false,loadstring=false,["WebSocket.connect"]=false,["debug.setupvalue"]=false,readfile=false,getscriptbytecode=false,replicatesignal=false,setnamecallmethod=false,zstdcompress=false,zstddecompress=false,create_comm_channel=false,getactors=false,run_on_actor=false,getfpscap=false,setfpscap=false,decompile=false,getscriptfromthread=false,cansignalreplicate=false,getsignalwhitelist=false,getsignalarguments=false,getsignalargumentsinfo=false,get_comm_channel=false,getreg=false,firesignal=false,["oth.hook"]=false,["oth.unhook"]=false,["oth.is_hook_thread"]=false,["oth.get_root_callback"]=false,["oth.get_original_thread"]=false,gettenv=false,getcallingscript=false,worldtoscreen=false,isnetworkowner=false,isparallel=false,writecustomasset=false,getfflag=false,setfflag=false,runonthread=false,newlclosure=false,renamefile=false,writefileasync=false,readfileasync=false,loadfileasync=false,hooksignal=false,restoresignal=false,issignalhooked=false,getmenv=false,saveinstance=false,rconsolecreate=false,rconsoleprint=false,rconsoleinfo=false,rconsolewarn=false,rconsoleerr=false,rconsolesettitle=false,rconsoleclear=false,rconsoledestroy=false,trampolinecall=false,isconnectionenabled=false,setconnectionenabled=false,isluaconnection=false,iswaitingconnection=false,getconnectionfunction=false,getconnectionthread=false,isgamescriptconnection=false,["Stopwatch.new"]=false,["Timer.new"]=false,hookproto=false,isprotohooked=false,restoreproto=false,getscriptthread=false,firetouchinterest=false,require=false,setstackhidden=false,getfunctionbytecode=false};
	local asserted = {};
	local failureReasons = {};
	getgenv().cachedFuncs = {};
	pcall(function()
		if assert then
			if ((assert(4 < 3) == nil) or (asset(4 == 3) == "") or (assert(4 == 3) == nil)) then
				print("⚠️⚠️ YOUR EXECUTOR USES A FAKE ASSERT FUNCTION⚠️⚠️\n       This usually means it's used to fake the original UNC test");
				task.wait(0.9);
			end
		end
	end);
	local function checkFunctionExists(path)
		for _, base in ipairs({getgenv(), getfenv()}) do
			local current = base;
			local found = true;
			for part in string.gmatch(path, "[^.]+") do
				if (type(current) ~= "table") or (current[part] == nil) then
					found = false;
					break;
				end
				current = current[part];
			end
			if found then
				return true;
			end
		end
		return false;
	end
	for i, v in pairs(results) do
		if ((i ~= "Drawing.new") and (i ~= "WebSocket.connect") and (i ~= "getgenv_access") and (i ~= "Drawing.Fonts")) then
			if not checkFunctionExists(i) then
				asserted[i] = true;
				cachedFuncs["❌ " .. i] = "function is nil";
				failureReasons[i] = "function is nil";
			end
		end
	end
	local function AsCon(condition, testName, reason)
		if ((testName ~= "loadstring[complicated]") and (testName ~= "loadstring[basic]") and (testName ~= "loadstring[simple]")) then
			if (not condition or (condition == nil)) then
				if not asserted[testName] then
					asserted[testName] = true;
					results[testName] = false;
					failureReasons[testName] = reason;
					warn("❌ " .. testName, reason);
				end
			else
				if not asserted[testName] then
					results[testName] = true;
				end
				return true;
			end
		else
			warn("❌ " .. testName, reason);
		end
	end
	local function requiresPassed(dependency, testName)
		if (results[dependency] ~= true) then
			AsCon(4 < 3, testName, "Can't test due to '" .. dependency .. "' not working");
			return false;
		end
		return true;
	end
	local function runTest(testName, fn)
		local ok, err = pcall(fn);
		if not ok then
			AsCon(4 < 3, testName, "Errored: " .. tostring(err));
		end
	end
	local animate = game:GetService("Players").LocalPlayer.Character.Animate;
	if not animate then
		warn("⚠⚠ YOU MAY GET INNACURATE RESULTS, PLEASE JOIN A BASIC ROBLOX PLACE ⚠⚠");
	end
	local EXEname;
	print("Loading...");
	local Soap = tick();
	print("Grabbing executor name...");
	local c, d;
	local a, b = pcall(function()
		c, d = identifyexecutor();
	end);
	if c then
		EXEname = c;
	end
	print("STARTING sUNC test");
	if debug.getstack then
		local a, b = pcall(function()
			-- Fixture: a hooked target called from a scheduler thread, with the sentinel
			-- passed as an argument so it lives in the caller's stack frame.
			local sentinel = "floops the flip out on floopy doopy";
			local function fixtureTarget(_) end
			local function fixtureCaller(value)
				fixtureTarget(value);
			end
			local stackFound = false;
			local readError;
			local original;
			original = hookfunction(fixtureTarget, function(_)
				local ok, err = pcall(function()
					-- Scan a few levels so a hook trampoline frame doesn't hide the caller.
					local level = 2;
					while (not stackFound) and (level <= 4) do
						local readOk, frame = pcall(debug.getstack, level);
						if readOk and (type(frame) == "table") then
							for _, value in pairs(frame) do
								if (value == sentinel) then
									stackFound = true;
									break;
								end
							end
						end
						level += 1;
					end
					-- A level pointing at a C closure must error instead of returning values.
					for checkLevel = 1, 6 do
						local infoOk, infoSource = pcall(debug.info, checkLevel, "s");
						if infoOk and (infoSource == "[C]") then
							AsCon(not pcall(debug.getstack, checkLevel), "debug.getstack", "It must error when the level is pointing at a C closure");
						end
					end
				end);
				if not ok then
					readError = err;
				end
			end);
			task.spawn(fixtureCaller, sentinel);
			local attemptsLeft = 150;
			repeat
				task.wait();
				attemptsLeft -= 1;
			until stackFound or (attemptsLeft <= 0);
			hookfunction(fixtureTarget, original);
			if not stackFound then
				-- Fallback for executors that run hooks on a separate thread: read a paused thread.
				local paused = coroutine.create(function()
					local marker = sentinel;
					coroutine.yield();
					return marker;
				end);
				coroutine.resume(paused);
				local frameOk, frame = pcall(debug.getstack, paused, 1);
				if frameOk and (type(frame) == "table") then
					for _, value in pairs(frame) do
						if (value == sentinel) then
							stackFound = true;
						end
					end
				end
				coroutine.close(paused);
			end
			AsCon(stackFound, "debug.getstack", "Couldn't retrieve an expected stack value from a foreign thread" .. (readError and (" (" .. tostring(readError) .. ")") or ""));
		end);
		if not a then
			AsCon(4 < 3, "debug.getstack", "Returned an unexpected error (usually means the function is not implemented correctly) " .. tostring(b));
		end
	end
	pcall(function()
		if cache then
			local container = Instance.new("Folder");
			local part = Instance.new("Part", container);
			cache.invalidate(container:FindFirstChild("Part"));
			AsCon(part ~= container:FindFirstChild("Part"), "cache.invalidate", "Failed to invalidate 'Part'");
			local part = Instance.new("Part");
			AsCon(cache.iscached(part), "cache.iscached", "Part wasn't cached");
			cache.invalidate(part);
			AsCon(not cache.iscached(part), "cache.iscached", "Part was cached");
			local part = Instance.new("Part");
			local fire = Instance.new("Fire");
			cache.replace(part, fire);
			AsCon(part ~= fire, "cache.replace", "Failed to replace instances");
		else
			AsCon(4 < 3, "cache.invalidate", "function is nil");
			AsCon(4 < 3, "cache.iscached", "function is nil");
			AsCon(4 < 3, "cache.replace", "function is nil");
		end
	end);
	local lol, bob;
	if (cloneref == nil) then
		AsCon(4 < 3, "compareinstances", "Couldn't verify due to 'cloneref' not working.");
	else
		lol, bob = pcall(function()
			local a = Instance.new("Part");
			local b = cloneref(a);
			AsCon(a ~= b, "cloneref", "Clone shouldn't be the original");
			AsCon(compareinstances(a, b), "compareinstances", "Clone and original should be the same under 'compareinstances' ");
		end);
	end
	if not lol then
		AsCon(4 < 3, "compareinstances", "Returned an unexpected error (usually means the function is not implemented correctly)");
	end
	pcall(function()
		AsCon(checkcaller(), "checkcaller", "Should return true");
	end);
	pcall(function()
		local function m()
			return "capulapeste";
		end
		local copie = clonefunction(m);
		AsCon(m() == copie(), "clonefunction", "Didn't return the same value");
		AsCon(m ~= copie, "clonefunction", "Functions should not be the same");
	end);
	pcall(function()
		if crypt then
			local bs64 = crypt.base64_encode("Salut, am cioaca cat o margarina si asi dori ce pula, ce pula mea injur?");
			AsCon(bs64, "base64_encode", "Didn't return a base64");
			local dbs64 = crypt.base64_decode(bs64);
			AsCon(dbs64 == "Salut, am cioaca cat o margarina si asi dori ce pula, ce pula mea injur?", "base64_decode", "Didn't decode base64 correctly");
			local key = crypt.generatekey();
			local encrypted, iv = crypt.encrypt("test", key, nil, "CBC");
			AsCon(iv, "crypt.encrypt", "Didn't return an IV");
			local decrypted = crypt.decrypt(encrypted, key, iv, "CBC");
			AsCon(decrypted == "test", "crypt.decrypt", "Failed to decrypt");
			if results['base64_decode'] then
				local size = math.random(10, 100);
				local bytes = crypt.generatebytes(size);
				AsCon(#crypt.base64decode(bytes) == size, "crypt.generatebytes", "Didn't match sizes");
			else
				AsCon(4 < 3, "crypt.generatebytes", "Can't verify due to 'base64_decode' not working ");
			end
			if results['base64_decode'] then
				local qui = crypt.generatekey();
				AsCon(#base64_decode(qui) == 32, "crypt.generatekey", "generated key had the wrong size");
			else
				AsCon(4 < 3, "crypt.generatekey", "Can't verify due to 'base64_decode' not working ");
			end
			local algorithms = {"sha1","sha384","sha512","md5","sha256","sha3-224","sha3-256","sha3-512"};
			for _, algorithm in ipairs(algorithms) do
				local hash = crypt.hash("test", algorithm);
				AsCon(hash, "crypt.hash", algorithm .. " did not return a hash");
			end
			local row = "SuntOmulDinLiftMEREUFERICIT%252j6yt###%^#";
			local camprez = lz4compress(row);
			AsCon(type(camprez) == "string", "lz4compress", "Compression should have returned a string");
			local a, b = pcall(function()
				AsCon(lz4decompress(camprez, #row) == row, "lz4decompress", "Decompression should've returned the original");
			end);
			if not a then
				AsCon(4 < 3, "lz4decompress", "Returned an unexpected error (usually means the function is not implemented correctly) ", b);
			end
		else
			AsCon(4 < 3, "CryptLibrary", "This executor doesn't have a crypt library");
		end
	end);
	local a, b = pcall(function()
		if debug.getconstant then
			local function hi()
				print("SYK, MANTI");
			end
			local a = debug.getconstant(hi, 1);
			AsCon(a == "print", "debug.getconstant", "Didn't return the correct constant");
			local b = debug.getconstant(hi, 3);
			AsCon(b ~= "Hello, world!", "debug.getconstant", "SKID ALERT: 😏❌💔👍");
			AsCon(b == "SYK, MANTI", "debug.getconstant", "Didn't return the correct constant");
		else
		end
	end);
	if not a then
		AsCon(4 < 3, "debug.getconstant", "Returned an unexpected error (usually means the function is not implemented correctly)");
	end
	local a, b = pcall(function()
		if debug.getconstants then
			local constant = "sUNC" .. math.random(1, 1000000);
			local testFunction = loadstring('print("' .. constant .. '")');
			AsCon(type(debug.getconstants(testFunction)) == "table", "debug.getconstants", "Didn't return a table");
			AsCon(table.find(debug.getconstants(testFunction), constant) ~= nil, "debug.getconstants", "didn't find the string constant");
		end
	end);
	if not a then
		AsCon(4 < 3, "debug.getconstants", "Returned an unexpected error " .. tostring(b));
	end
	if debug.getinfo then
		local types = {source="string",short_src="string",func="function",what="string",currentline="number",name="string",nups="number",numparams="number",is_vararg="number"};
		local function b(...)
			print(...);
		end
		local info = debug.getinfo(b);
		for i, v in pairs(types) do
			AsCon(info[i] ~= nil, "debug.getinfo", "Did not return a table with a '" .. i .. "' field");
			AsCon(type(info[i]) == v, "debug.getinfo", "Did not return a table with " .. i .. " as a " .. v .. " (got " .. type(info[i]) .. ")");
		end
	else
	end
	local a, b = pcall(function()
		local function v()
			local function insider()
				return "MATAMARE";
			end
		end
		if debug.getproto then
			local lok = debug.getproto(v, 1, true);
			if lok and lok[1] then
				AsCon(pcall(debug.info, lok[1], "s"), "debug.getproto", "returned a proto debug.getinfo can't read");
			end
			if (lok[1]() ~= nil) then
				AsCon(lok[1]() ~= true, "debug.getproto", "Good job trying to fake getproto");
				AsCon(lok[1]() == "MATAMARE", "debug,getproto", "Didn't return the correct value");
			else
			end
		else
		end
	end);
	if not a then
		AsCon(4 < 3, "debug.getproto", "Returned an unexpected error (usually means the function is not implemented correctly)");
	end
	local bo = 0;
	local a, b = pcall(function()
		if debug.getprotos then
			local function loop()
				local function _1()
					return true;
				end
				local function _2()
					return true;
				end
				local function _3()
					return true;
				end
				local function _4()
					return true;
				end
				local function _5()
					return true;
				end
			end
			local function TOOSTOOT()
				for i in ipairs(debug.getprotos(loop)) do
					bo += 1
					local proto = debug.getproto(loop, i, true)[1];
					local realproto = debug.getproto(loop, i);
					AsCon(proto(), "debug.getprotos", "Failed to recognize the function");
				end
				if (bo == 3) then
					AsCon(4 < 3, "debug.getprotos", "When I'm in a faking UNC competition and my opponent is: " .. EXEname);
				end
			end
			TOOSTOOT();
		end
	end);
	if (bo ~= 3) then
		if not a then
			AsCon(4 < 3, "debug.getprotos", "Returned an unexpected error (usually means the function is not implemented correctly)");
		end
	end
	if debug.getupvalue then
		local oop = function()
		end;
		local function i()
			print(oop);
		end
		AsCon(debug.getupvalue(i, 1) == oop, "debug.getupvalue", "Didn't return the correct upvalue");
	else
	end
	if debug.getupvalues then
		local upvalue = math.random(5, 122);
		local function pool()
			return upvalue;
		end
		AsCon(debug.getupvalues(pool)[1] == upvalue, "debug.getupvalues", "Didn't return the correct upvalue");
	else
	end
	local a, b = pcall(function()
		if debug.setconstant then
			local function testfunc()
				return "No";
			end
			debug.setconstant(testfunc, 1, "Yes");
			AsCon(testfunc() == "Yes", "debug.setconstant", "Couldn't set the 1st constant");
		else
		end
	end);
	if not a then
		AsCon(4 < 3, "debug.setconstant", "Returned an unexpected error (usually means the function is not implemented correctly)");
	end
	local a, b = pcall(function()
		if debug.setstack then
			local function t()
				return "No", debug.setstack(1, 1, "Yes");
			end
			AsCon(t() == "Yes", "debug.setstack", "Couldn't set the first stack item");
		else
		end
	end);
	if not a then
		AsCon(4 < 3, "debug.setstack", "Returned an unexpected error (usually means the function is not implemented correctly)");
	end
	local a, b = pcall(function()
		if debug.setupvalue then
			local function up()
				return "No";
			end
			local function t()
				return up();
			end
			debug.setupvalue(t, 1, function()
				return "Yes";
			end);
			AsCon(t() == "Yes", "debug.setupvalue", "Couldn't set the upvalue");
		end
	end);
	if not a then
		AsCon(4 < 3, "debug.setupvalue", "Returned an unexpected error (usually means the function is not implemented correctly) ");
	end
	pcall(function()
		local gc = getgc();
		AsCon(type(gc) == "table", "getgc", "Didn't return a table");
		AsCon(#gc > 0, "getgc", "Didn't return any values");
	end);
	pcall(function()
		local env = getgenv();
		local key = "sUNC" .. math.random(1, 1000000);
		local value = math.random();
		env[key] = value;
		local seen = loadstring("return " .. key)();
		env[key] = nil;
		AsCon(seen == value, "getgenv_access", "a global set in the environment and read by another chunk (expected " .. tostring(value) .. ", got " .. tostring(seen) .. ")");
		for functionName in getfenv() do
			AsCon(env[functionName] ~= nil, "getgenv_access", "missing '" .. tostring(functionName) .. "'");
		end
		AsCon(_G.print == nil, "getgenv_access", "_G.print should be nil, _G should be its own table and not the whole environment");
		AsCon(getfenv()["print\0x"] == nil, "getgenv_access", "a global name with a null character in it got cut off, so 'print\\0x' gave print");
	end);
	pcall(function()
		local modules = getloadedmodules();
		AsCon(type(modules) == "table", "getloadedmodules", "getloadedmodules() did not return a table");
		local damn = false;
		for i, v in pairs(modules) do
			if (v.Name == "Invisicam") then
				damn = true;
			end
		end
		if (damn == false) then
			AsCon(4 < 3, "getloadedmodules", "Couldn't fetch a loaded module");
		end
		local b = 0;
		hellyea = false;
		for i, v in pairs(modules) do
			b = b + 1;
			if (b > 0) then
				hellyea = true;
				break;
			end
		end
		if (hellyea == false) then
			hellyea = nil;
			AsCon(4 < 3, "getloadedmodules", "Failed to list the modules");
		end
	end);
	pcall(function()
		local env = getrenv();
		AsCon(type(env) == "table", "getrenv", "Didn't return a table");
		local b = 0;
		hellyea = false;
		for i, v in pairs(getrenv()) do
			b = b + 1;
			if (b > 0) then
				hellyea = true;
				break;
			end
		end
		if (hellyea == false) then
			hellyea = nil;
			AsCon(4 < 3, "getrenv", "Failed to list the environment");
		end
	end);
	pcall(function()
		local scripts = getrunningscripts();
		AsCon(type(scripts) == "table", "getrunningscripts", "Didn't return a table");
		local b = 0;
		local hellyea = false;
		local boomshakalakaefierbintecavara = false;
		for _, b in scripts do
			if ((b.Name == "CameraModule") or (b.Name == "Animate")) then
				boomshakalakaefierbintecavara = true;
			end
		end
		for i, v in pairs(scripts) do
			b = b + 1;
			if (b > 0) then
				hellyea = true;
				break;
			end
		end
		if (hellyea == false) then
			hellyea = nil;
			AsCon(4 < 3, "getrunningscripts", "Failed to list the environment");
		end
		if (boomshakalakaefierbintecavara == false) then
			AsCon(4 < 3, "getrunningscripts", "Failed to fetch a running script");
		end
	end);
	pcall(function()
		if getscripthash then
			local scriptEX = game.Players.LocalPlayer.Character.Animate:Clone();
			local old = getscripthash(scriptEX);
			local src = scriptEX.Source;
			scriptEX.Source = 'print("Am auzit ca cica esti bou")';
			task.defer(function()
				scriptEX.Source = src;
			end);
			local new = getscripthash(scriptEX);
			AsCon(old ~= new, "getscripthash", "Returned the same hash");
			AsCon(new == getscripthash(scriptEX), "getscripthash", "Returned different hash for same source");
		end
	end);
	runTest("getscripts", function()
		if getscripts then
			local scripts = getscripts();
			local playerScripts = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerScripts");
			local playerModule = playerScripts and playerScripts:FindFirstChild("PlayerModule");
			if playerModule then
				AsCon(table.find(scripts, playerModule) ~= nil, "getscripts", "didn't find PlayerModule");
			end
			if playerScripts then
				for _, child in playerScripts:GetChildren() do
					if child:IsA("LocalScript") and child.Enabled then
						AsCon(table.find(scripts, child) ~= nil, "getscripts", "didn't find " .. child.Name .. ", a LocalScript that's running");
					end
				end
			end
			local seen = {};
			for _, currentScript in scripts do
				AsCon(typeof(currentScript) == "Instance", "getscripts", "expected an instance, got " .. typeof(currentScript));
				AsCon(currentScript:IsA("BaseScript") or currentScript:IsA("ModuleScript"), "getscripts", "instance isn't a script, its ClassName is " .. tostring(currentScript.ClassName));
				AsCon(not seen[currentScript], "getscripts", "is in the returned table more than once");
				seen[currentScript] = true;
			end
		end
	end);
	runTest("getsenv", function()
		if getsenv then
			local animate = game:GetService("Players").LocalPlayer.Character.Animate;
			local environments = {};
			for index = 1, 20 do
				environments[index] = getsenv(animate);
			end
			for _, scriptEnvironment in pairs(environments) do
				if scriptEnvironment ~= getsenv(animate) then
					AsCon(4 < 3, "getsenv", "Returned table should be static");
				end
			end
			local animateEnv = getsenv(animate);
			AsCon(type(animateEnv) == "table", "getsenv", "Didn't return a table value");
			AsCon(animateEnv.script == animate, "getsenv", "Script global shouldn't differ");
			AsCon(animateEnv.onRunning ~= nil, "getsenv", "Failed to fetch a value from the script's env[1]");
			local toolAnimOk, toolAnimValue = pcall(animateEnv.getToolAnim, workspace);
			AsCon((not toolAnimOk) or (toolAnimValue == nil), "getsenv", "Failed to retrieve the value from the script's function");
			local playerScripts = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerScripts");
			local gameScript;
			local gameScriptEnv;
			if playerScripts then
				for _, descendant in playerScripts:GetDescendants() do
					if descendant:IsA("LocalScript") then
						local ok, env = pcall(getsenv, descendant);
						if ok and (type(env) == "table") then
							gameScript = descendant;
							gameScriptEnv = env;
							break;
						end
					end
				end
			end
			if gameScript then
				AsCon(gameScriptEnv.script == gameScript, "getsenv", "Failed to fetch a value from the script's env[2]");
			end
		end
	end);
	local a, b = pcall(function()
		local function reportFailure(message)
			AsCon(4 < 3, "hookfunction", message);
		end
		if not hookfunction then
			reportFailure("function is nil");
			return;
		end

		-- L -> L: the hook replaces the target, existing references included.
		local function basicTarget()
			return "original";
		end
		local savedReference = basicTarget;
		local basicOriginal;
		basicOriginal = hookfunction(basicTarget, function()
			return "hooked";
		end);
		AsCon(type(basicOriginal) == "function", "hookfunction", "Didn't return the original function");
		AsCon(basicTarget() == "hooked", "hookfunction", "The hook didn't run");
		AsCon(savedReference() == "hooked", "hookfunction", "An existing reference wasn't hooked");
		AsCon(basicOriginal() == "original", "hookfunction", "The returned original didn't run the original code");

		-- Arguments, trailing nils included.
		local capturedArguments;
		local argumentTarget = function(...)
			return select("#", ...);
		end
		local argumentOriginal;
		argumentOriginal = hookfunction(argumentTarget, function(...)
			capturedArguments = table.pack(...);
			return argumentOriginal(...);
		end);
		local returnedCount = argumentTarget("a", nil, nil);
		AsCon(capturedArguments and capturedArguments.n == 3 and capturedArguments[1] == "a" and capturedArguments[2] == nil and capturedArguments[3] == nil, "hookfunction", "Didn't pass every argument, trailing nils included");
		AsCon(returnedCount == 3, "hookfunction", "The original didn't run with the arguments");
		hookfunction(argumentTarget, argumentOriginal);

		-- C -> L
		local resumeCalled = false;
		local resumeOriginal;
		resumeOriginal = hookfunction(coroutine.resume, function(...)
			resumeCalled = true;
			return resumeOriginal(...);
		end);
		pcall(coroutine.resume, coroutine.create(function() end));
		AsCon(resumeCalled, "hookfunction", "Failed to hook a C function with a Luau function");
		hookfunction(coroutine.resume, resumeOriginal);

		-- L -> C
		local yieldTarget = function()
			return "not yielded";
		end
		local yieldOriginal = hookfunction(yieldTarget, coroutine.yield);
		local wrappedYield = coroutine.wrap(function()
			return yieldTarget();
		end);
		wrappedYield();
		AsCon(yieldOriginal() == "not yielded", "hookfunction", "Failed to restore a Luau function hooked with a C function");
		hookfunction(yieldTarget, yieldOriginal);

		-- C -> C
		local absOriginal = hookfunction(math.abs, math.floor);
		AsCon(math.abs(-3.7) == -4, "hookfunction", "Failed to hook a C function with a C function");
		AsCon(absOriginal(-3.7) == 3.7, "hookfunction", "The returned original didn't run the original C function");
		hookfunction(math.abs, absOriginal);

		if newcclosure then
			-- L -> NC
			local luaTarget = function()
				return "lua";
			end
			local cClosureHook = newcclosure(function()
				return "nc";
			end);
			local luaOriginal = hookfunction(luaTarget, cClosureHook);
			AsCon(luaTarget() == "nc", "hookfunction", "Failed to hook a Luau function with a newcclosure");
			AsCon(luaOriginal() == "lua", "hookfunction", "The returned original didn't run the original Luau function");
			hookfunction(luaTarget, luaOriginal);

			-- NC -> L
			local cClosureTarget = newcclosure(function()
				return "nc";
			end);
			local luaHook = function()
				return "lua";
			end;
			local cClosureOriginal = hookfunction(cClosureTarget, luaHook);
			AsCon(cClosureTarget() == "lua", "hookfunction", "Failed to hook a newcclosure with a Luau function");
			AsCon(cClosureOriginal() == "nc", "hookfunction", "The returned original didn't run the original newcclosure");
			hookfunction(cClosureTarget, cClosureOriginal);

			-- NC -> C
			local cClosureTarget2 = newcclosure(function()
				return "nc";
			end);
			local cCClosureOriginal = hookfunction(cClosureTarget2, math.floor);
			AsCon(cClosureTarget2(3.7) == 3, "hookfunction", "Failed to hook a newcclosure with a C function");
			hookfunction(cClosureTarget2, cCClosureOriginal);

			-- C -> NC
			local cClosureHook2 = newcclosure(function()
				return "nc";
			end);
			local floorOriginal = hookfunction(math.floor, cClosureHook2);
			AsCon(math.floor(3.7) == "nc", "hookfunction", "Failed to hook a C function with a newcclosure");
			hookfunction(math.floor, floorOriginal);
		end

		-- Stacked hooks: each returned original is exactly one layer down.
		local function stackedTarget()
			return "base";
		end
		local firstOriginal, secondOriginal;
		firstOriginal = hookfunction(stackedTarget, function()
			return "first " .. firstOriginal();
		end);
		secondOriginal = hookfunction(stackedTarget, function()
			return "second " .. secondOriginal();
		end);
		AsCon(stackedTarget() == "second first base", "hookfunction", "Stacked hooks didn't call one layer down each");

		-- A hooked C function still shows as [C].
		local cTypeTarget = math.sqrt;
		local cTypeOriginal = hookfunction(cTypeTarget, function()
			return 1;
		end);
		AsCon(debug.info(cTypeTarget, "s") == "[C]", "hookfunction", "A hooked C function no longer shows as [C] in debug.info");
		hookfunction(cTypeTarget, cTypeOriginal);

		-- A hooked Luau function keeps its debug.info.
		local function namedTarget()
			return "named";
		end
		local beforeSource = debug.info(namedTarget, "s");
		local beforeLine = debug.info(namedTarget, "l");
		local beforeName = debug.info(namedTarget, "n");
		hookfunction(namedTarget, function()
			return "hooked named";
		end);
		AsCon(debug.info(namedTarget, "s") == beforeSource and debug.info(namedTarget, "l") == beforeLine and debug.info(namedTarget, "n") == beforeName, "hookfunction", "debug.info of a hooked function changed");

		-- Errors from a hook reach the caller unchanged, error objects included.
		local errorObject = {};
		local function errorTarget() end
		hookfunction(errorTarget, function()
			error(errorObject);
		end);
		local errorOk, caughtError = pcall(errorTarget);
		AsCon((not errorOk) and (caughtError == errorObject), "hookfunction", "An error object thrown in a hook didn't reach the caller unchanged");

		-- A pcall inside a hook catches errors.
		local caughtInside = false;
		local function pcallTarget() end
		hookfunction(pcallTarget, function()
			local insideOk = pcall(function()
				error("inside");
			end);
			caughtInside = not insideOk;
		end);
		pcallTarget();
		AsCon(caughtInside, "hookfunction", "A pcall inside a hook didn't catch the error");

		-- A hook can yield.
		local function yieldHookTarget() end
		hookfunction(yieldHookTarget, function()
			coroutine.yield("yielded");
		end);
		local yieldThread = coroutine.create(function()
			yieldHookTarget();
		end);
		local yieldOk, yieldedValue = coroutine.resume(yieldThread);
		AsCon(yieldOk and (yieldedValue == "yielded"), "hookfunction", "A hook couldn't yield");
		coroutine.close(yieldThread);

		-- Hook a function inside a running game script.
		local fixturePart = workspace:FindFirstChild("I AM SUNC_0");
		if not fixturePart then
			fixturePart = Instance.new("Part");
			fixturePart.Name = "I AM SUNC_0";
			fixturePart.Anchored = true;
			fixturePart.Size = Vector3.new(4, 2, 1);
			fixturePart.Parent = workspace;
		end
		local fixtureGui = fixturePart:FindFirstChild("SurfaceGui");
		if not fixtureGui then
			fixtureGui = Instance.new("SurfaceGui");
			fixtureGui.Name = "SurfaceGui";
			fixtureGui.Parent = fixturePart;
		end
		local fixtureImageLabel = fixtureGui:FindFirstChild("ImageLabel");
		if not fixtureImageLabel then
			fixtureImageLabel = Instance.new("ImageLabel");
			fixtureImageLabel.Name = "ImageLabel";
			fixtureImageLabel.Parent = fixtureGui;
		end
		if getsenv then
			local fixtureHooked = false;
			pcall(function()
				local animateEnv = getsenv(game:GetService("Players").LocalPlayer.Character.Animate);
				for _, name in {"onRunning", "onMove", "onFreeFall"} do
					local fixtureTarget = animateEnv[name];
					if ((type(fixtureTarget) == "function") and not fixtureHooked) then
						pcall(function()
							local originalFixtureTarget;
							originalFixtureTarget = hookfunction(fixtureTarget, function(...)
								fixtureImageLabel.Active = true;
								return originalFixtureTarget(...);
							end);
							pcall(fixtureTarget);
							hookfunction(fixtureTarget, originalFixtureTarget);
						end);
						fixtureHooked = (fixtureImageLabel.Active == true);
					end
				end
			end);
			AsCon(fixtureHooked, "hookfunction", "Failed to successfully hook a script's function");
			fixtureImageLabel.Active = false;
		end
	end);
	if not a then
		AsCon(4 < 3, "hookfunction", "Returned an unexpected error (usually means the function is not implemented correctly) " .. tostring(b));
	end
	pcall(function()
		local func = newcclosure(function()
		end);
		AsCon(iscclosure(func), "iscclosure", "Couldn't determine if the function is a cclosure");
	end);
	pcall(function()
		local func = function()
		end;
		local closureCheck = isexecutorclosure and isexecutorclosure(func);
		AsCon((closureCheck == false) or (closureCheck == true), "isexecutorclosure", "Couldn't determine if the function isexecutorclosure");
	end);
	pcall(function()
		AsCon(islclosure(print) == false, "islclosure", "Couldn't determine if the function is lclosure");
		AsCon(islclosure(function()
		end) == true, "islclosure", "Executor function should be lclosure");
	end);
	pcall(function()
		local func = function()
			return "wow";
		end;
		local funC = newcclosure(func);
		AsCon(func() == funC(), "newcclosure", "Closure didn't return the same value as original");
		AsCon(func ~= funC, "newcclosure", "Closure is the same as original");
		AsCon(iscclosure(funC), "newcclosure", "Couldn't recognize cclosure");
	end);
	pcall(function()
		if setreadonly then
			local object = {success=false};
			table.freeze(object);
			setreadonly(object, false);
			object.success = true;
			AsCon(object.success, "setreadonly", "Couldn't modify the table");
		end
	end);
	pcall(function()
		local response = request({Url="https://httpbin.org/user-agent",Method="GET"});
		local data = game:GetService("HttpService"):JSONDecode(response.Body);
		AsCon(type(response) == "table", "request", "Response didn't return a table");
		AsCon(response.StatusCode == 200, "request", "Response didn't return a 200 status code");
		AsCon((type(data) == "table") and (type(data["user-agent"]) == "string"), "request", "Did not return a table with the user agent key");
	end);
	local a, b = pcall(function()
		if getscriptclosure then
			local animate = game:GetService("Players").LocalPlayer.Character.Animate;
			local closure = getscriptclosure(animate);
			AsCon(type(closure) == "function", "getscriptclosure", "Didn't return a function for a LocalScript");
			AsCon(getfenv(closure).script == animate, "getscriptclosure", "Didn't set 'script' in the closure's environment to the script it came from");
			local playerScripts = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerScripts");
			local playerModule = playerScripts and playerScripts:FindFirstChild("PlayerModule");
			if playerModule then
				AsCon(type(getscriptclosure(playerModule)) == "function", "getscriptclosure", "Didn't return a function for a ModuleScript");
			end
			AsCon(getscriptclosure(animate) ~= closure, "getscriptclosure", "Should return a new closure on each call");
			local instanceOk, instanceClosure = pcall(getscriptclosure, Instance.new("Part"));
			AsCon((not instanceOk) or (instanceClosure == nil), "getscriptclosure", "Returned a value for an Instance that isn't a script");
			local emptyOk, emptyClosure = pcall(getscriptclosure, Instance.new("Script"));
			AsCon((not emptyOk) or (emptyClosure == nil), "getscriptclosure", "Returned a value for a script with no bytecode");
		end
	end);
	if not a then
		AsCon(4 < 3, "getscriptclosure", tostring(b));
	end
	local a, b = pcall(function()
		if filtergc then
			local Key = "sUNC " .. math.random();
			local Table = {[Key] = true};
			local function TestFunction()
				return Key;
			end
			local function ConstantFunction()
				return "sUNC filtergc constant";
			end
			local function ProtoFunction()
				return function()
					return Key;
				end
			end
			local function ParameterFunction(First, Second, ...)
				return First, Second, ...;
			end
			local Thread = coroutine.create(TestFunction);
			local MetatableKey = "__sUNC" .. math.random(1, 1000000);
			local Proxy = newproxy(true);
			getmetatable(Proxy)[MetatableKey] = true;
			local PairKey = "sUNC pair " .. math.random();
			local PairValue = "sUNC value " .. math.random();
			local Metatable = {};
			local Marked = setmetatable({[PairKey] = PairValue}, Metatable);
			AsCon(filtergc("table", {Keys = {Key}}, true) == Table, "filtergc", "didn't find the table by its key");
			AsCon(table.find(filtergc("table", {Values = {PairValue}}), Marked) ~= nil, "filtergc", "didn't find the table by its value");
			AsCon(table.find(filtergc("table", {KeyValuePairs = {[PairKey] = PairValue}}), Marked) ~= nil, "filtergc", "didn't find the table by its key and value pair");
			AsCon(table.find(filtergc("table", {Metatable = Metatable}), Marked) ~= nil, "filtergc", "didn't find the table by its metatable");
			AsCon(#filtergc("table", {Keys = {Key}}) == 1, "filtergc", "the number of tables with that key");
			AsCon(table.find(filtergc("function", {Name = "TestFunction", IgnoreExecutor = false}), TestFunction) ~= nil, "filtergc", "didn't find the function by its name");
			AsCon(not table.find(filtergc("function", {Name = "TestFunction"}), TestFunction) and not table.find(filtergc("function", {Name = "TestFunction", IgnoreExecutor = true}), TestFunction), "filtergc", "found a function made by the executor even though IgnoreExecutor was true");
			AsCon(table.find(filtergc("function", {Name = "TestFunction", IgnoreExecutor = false, IsCClosure = false}), TestFunction) ~= nil and not table.find(filtergc("function", {Name = "TestFunction", IgnoreExecutor = false, IsCClosure = true}), TestFunction), "filtergc", "IsCClosure didn't tell a Lua function apart from C functions");
			AsCon(table.find(filtergc("function", {Name = "ProtoFunction", IgnoreExecutor = false, ProtoCount = 1}), ProtoFunction) ~= nil, "filtergc", "didn't find a function with one inner function using ProtoCount");
			AsCon(table.find(filtergc("function", {Name = "ParameterFunction", IgnoreExecutor = false, ParameterCount = 2, IsVariadic = true}), ParameterFunction) ~= nil, "filtergc", "didn't find a function taking 2 parameters and ... using ParameterCount and IsVariadic");
			AsCon(table.find(filtergc("thread", {IgnoreExecutor = false}), Thread) ~= nil, "filtergc", "didn't find a thread made by the executor with IgnoreExecutor set to false");
			AsCon(not table.find(filtergc("thread", {}), Thread) and not table.find(filtergc("thread", {IgnoreExecutor = true}), Thread), "filtergc", "found a thread made by the executor even though IgnoreExecutor was true");
			AsCon(table.find(filtergc("userdata", {Typeof = "userdata", HasMetatable = true, MetatableKeys = {MetatableKey}}), Proxy) ~= nil, "filtergc", "didn't find a userdata using Typeof, HasMetatable and MetatableKeys");
			AsCon(not table.find(filtergc("userdata", {Typeof = "userdata", HasMetatable = false}), Proxy), "filtergc", "found a userdata with a metatable even though HasMetatable was false");
			AsCon(table.find(filtergc("function", {Name = "ConstantFunction", IgnoreExecutor = false, Constants = {"sUNC filtergc constant"}}), ConstantFunction) ~= nil, "filtergc", "didn't find a function using Constants");
			AsCon(not table.find(filtergc("function", {Name = "ConstantFunction", IgnoreExecutor = false, Constants = {"sUNC filtergc missing"}}), ConstantFunction), "filtergc", "Constants didn't filter anything out, it matched a value that doesn't fit");
			AsCon(table.find(filtergc("function", {Name = "TestFunction", IgnoreExecutor = false, Upvalues = {Key}}), TestFunction) ~= nil, "filtergc", "didn't find a function using Upvalues");
			AsCon(not table.find(filtergc("function", {Name = "TestFunction", IgnoreExecutor = false, Upvalues = {"sUNC filtergc missing"}}), TestFunction), "filtergc", "Upvalues didn't filter anything out, it matched a value that doesn't fit");
			AsCon(table.find(filtergc("function", {Name = "ConstantFunction", IgnoreExecutor = false, ConstantCount = 1}), ConstantFunction) ~= nil, "filtergc", "didn't find a function using ConstantCount");
			AsCon(not table.find(filtergc("function", {Name = "ConstantFunction", IgnoreExecutor = false, ConstantCount = 5}), ConstantFunction), "filtergc", "ConstantCount didn't filter anything out, it matched a value that doesn't fit");
			AsCon(table.find(filtergc("function", {Name = "TestFunction", IgnoreExecutor = false, UpvalueCount = 1}), TestFunction) ~= nil, "filtergc", "didn't find a function using UpvalueCount");
			AsCon(not table.find(filtergc("function", {Name = "TestFunction", IgnoreExecutor = false, UpvalueCount = 5}), TestFunction), "filtergc", "UpvalueCount didn't filter anything out, it matched a value that doesn't fit");
			local GetFunctionHash = getfenv().getfunctionhash or getgenv().getfunctionhash;
			if GetFunctionHash then
				AsCon(table.find(filtergc("function", {Name = "ConstantFunction", IgnoreExecutor = false, Hash = GetFunctionHash(ConstantFunction)}), ConstantFunction) ~= nil, "filtergc", "didn't find a function using Hash with its getfunctionhash");
				AsCon(not table.find(filtergc("function", {Name = "ConstantFunction", IgnoreExecutor = false, Hash = string.rep("0", 96)}), ConstantFunction), "filtergc", "Hash didn't filter anything out, it matched a value that doesn't fit");
			end
			AsCon(table.find(filtergc("table", {KeyTypes = {[Key] = "boolean"}}), Table) ~= nil, "filtergc", "didn't find a table using KeyTypes");
			AsCon(not table.find(filtergc("table", {KeyTypes = {[Key] = "function"}}), Table), "filtergc", "KeyTypes didn't filter anything out, it matched a value that doesn't fit");
			local PlayerScripts = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerScripts") or game:GetService("StarterPlayer").StarterPlayerScripts;
			local PlayerModule = PlayerScripts:FindFirstChild("PlayerModule") or game:GetService("StarterPlayer"):FindFirstChild("PlayerModule", true);
			if PlayerModule then
				local ControllerModule = PlayerModule:FindFirstChild("BaseCharacterController", true);
				if ControllerModule then
					local GetMoveVector = require(ControllerModule).GetMoveVector;
					AsCon(table.find(filtergc("function", {Name = "GetMoveVector", Script = ControllerModule}), GetMoveVector) ~= nil, "filtergc", "didn't find a function using Script");
					AsCon(not table.find(filtergc("function", {Name = "GetMoveVector", Script = PlayerModule}), GetMoveVector), "filtergc", "Script didn't filter anything out, it matched a value that doesn't fit");
				end
			end
		end
	end);
	if not a then
		AsCon(4 < 3, "filtergc", "Returned an unexpected error (usually means the function is not implemented correctly) " .. tostring(b));
	end
	pcall(function()
		AsCon(type(isrbxactive()) == "boolean", "isrbxactive", "Did not return a bool value");
	end);
	pcall(function()
		local cdect = Instance.new("ClickDetector");
		cdect.MouseClick:Once(function(plr)
			AsCon(plr == game.Players.LocalPlayer, "fireclickdetector", "Couldn't return the correct value.");
		end);
		fireclickdetector(cdect);
	end);
	pcall(function()
		local proxprompt = Instance.new("ProximityPrompt", Instance.new("Part", workspace));
		local var = false;
		proxprompt.Triggered:Once(function()
			var = true;
		end);
		fireproximityprompt(proxprompt);
		task.wait(0.1);
		proxprompt.Parent:Destroy();
		AsCon(var, "fireproximityprompt", "Couldn't trigger the ProximityPrompt");
	end);
	local a, b = pcall(function()
		if getcallbackvalue then
			local working = {};
			local failures = {};
			local function test(name, func, counted)
				if counted == nil then
					counted = true;
				end
				local ok, result = pcall(func);
				if ok then
					working[name] = true;
				elseif counted then
					table.insert(failures, name .. " • " .. tostring(result));
				end
			end
			local function check(value, expectedType)
				return typeof(value) == expectedType and value or "nil";
			end

			test("getcallbackvalue exists", function()
				assert(typeof(getcallbackvalue) == "function", "getcallbackvalue is not a function")
			end)

			test("getcallbackvalue works with game.OnClose", function()
				local func = function(tbl)
					tbl.idk = true
				end

				game.OnClose = nil

				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

				local success, um = pcall(function()
					game.OnClose = func
				end)

				assert(success, "Could not set the value of game.OnClose: " .. check(um, "string"))

				local success2, result = pcall(function()
					return getcallbackvalue(game, "OnClose")
				end)

				assert(success2, "Error while calling getcallbackvalue: " .. check(result, "string"))
				assert(result == func, "getcallbackvalue didn't return the correct function")
				local test_tbl = {}
				local success3, result2 = pcall(function()
					result(test_tbl)
				end)

				assert(success3, "Error while trying to call getcallbackvalue result: " .. check(result2, "string"))
				assert(test_tbl.idk == true, "Returned function did not set tbl.idk to true as expected")
			end)

			test("getcallbackvalue works with BindableFunction.OnInvoke", function()
				local func = function(tbl)
					tbl.idk = true
				end

				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				local yippe = Instance.new("BindableFunction")

				local success, um = pcall(function()
					yippe.OnInvoke = func
				end)

				assert(success, "Could not set the value of OnInvoke: " .. check(um, "string"))

				local success2, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)

				yippe:Destroy()

				assert(success2, "Error while calling getcallbackvalue: " .. check(result, "string"))
				assert(result == func, "getcallbackvalue didn't return the correct function")
				local test_tbl = {}
				local success3, result2 = pcall(function()
					result(test_tbl)
				end)

				assert(success3, "Error while trying to call getcallbackvalue result: " .. check(result2, "string"))
				assert(test_tbl.idk == true, "Returned function did not set tbl.idk to true as expected")
			end)

			test("getcallbackvalue returns the latest callback", function()
				local func1 = function(tbl)
					tbl.idk = "first"
				end

				local func2 = function(tbl)
					tbl.idk = "second"
				end

				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe = Instance.new("BindableFunction")

				local success, um = pcall(function()
					yippe.OnInvoke = func1
				end)

				assert(success, "Could not set the first OnInvoke callback: " .. check(um, "string"))

				local success2, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)

				assert(success2, "Error while calling getcallbackvalue: " .. check(result, "string"))
				assert(result == func1, "getcallbackvalue did not return the first callback")

				local success3, um2 = pcall(function()
					yippe.OnInvoke = func2
				end)

				assert(success3, "Could not set the second OnInvoke callback: " .. check(um2, "string"))

				local success4, result2 = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)

				yippe:Destroy()

				assert(success4, "Error while calling getcallbackvalue after reassignment: " .. check(result2, "string"))
				assert(result2 == func2, "getcallbackvalue did not return the latest callback")

				local test_tbl = {}

				local success5, result3 = pcall(function()
					result2(test_tbl)
				end)

				assert(success5, "Error while trying to call latest callback: " .. check(result3, "string"))
				assert(test_tbl.idk == "second", "Latest callback did not set tbl.idk to 'second' as expected")
			end)

			test("newcclosure", function()
				assert(newcclosure, "newcclosure doesn't exist")
				assert(iscclosure, "iscclosure doesn't exist")
				local func = function() return 1 end
				local c = newcclosure(func)

				assert(func() == c(), "tf")
				assert(iscclosure(c), "why")
				assert(not iscclosure(func), "liar")
			end, false)

			test("hookfunction", function()
				local original = function()
					return "original"
				end

				local new = function()
					return "hooked"
				end

				assert(hookfunction, "hookfunction doesn't exist")

				local old = hookfunction(original, new)

				assert(original() == "hooked", "why you dont give me hooked boi")
				assert(old() == "original", "boi why you dont give correct value")
			end, false)

			test("cloneref", function()
				assert(cloneref, "cloneref dont existing")
				assert(compareinstances, "compareinstances doesn't exist")

				local thing = Instance.new("BindableFunction", nil)
				thing.Name = "test"

				local cloned = cloneref(thing)

				assert(cloned ~= thing, "erm what the sigma")
				assert(compareinstances(cloned, thing), "u lying")

				assert(cloned.Name == "test", "trashsploit v1.3.2")
			end, false)

			test("restorefunction", function()
				assert(restorefunction, "restorefunction does not exist")
				assert(hookfunction, "hookfunction does not exist")

				local original = function()
					return "original"
				end

				local hooked = function()
					return "hooked"
				end

				local success, err = pcall(function()
					hookfunction(original, hooked)
				end)
				assert(success, "Could not hook function: " .. check(err, "string"))
				assert(original() == "hooked", "Function was not hooked")

				local success2, err2 = pcall(function()
					restorefunction(original)
				end)
				assert(success2, "Could not restore function: " .. check(err2, "string"))

				local success3, result = pcall(function()
					return original()
				end)
				assert(success3, "Error while calling restored function: " .. check(result, "string"))
				assert(result == "original", "restorefunction did not restore the original function")
			end, false)

			test("getcallbackvalue handles newcclosures", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["newcclosure"], "Cannot test due to newcclosure not working")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe = Instance.new("BindableFunction")

				local funct = function()
					return true
				end

				local success, cclosure = pcall(function()
					return newcclosure(funct)
				end)

				assert(success, "Error while creating newcclosure: " .. check(cclosure, "string"))
				assert(typeof(cclosure) == "function", "newcclosure did not return a function")

				local success2, is_c = pcall(function()
					return iscclosure(cclosure)
				end)

				assert(success2, "Error while calling iscclosure: " .. check(is_c, "string"))
				assert(is_c == true, "newcclosure did not create a C closure")

				local success3, err = pcall(function()
					yippe.OnInvoke = cclosure
				end)

				assert(success3, "Could not set OnInvoke to newcclosure: " .. check(err, "string"))

				local success4, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)

				yippe:Destroy()

				assert(success4, "Error while calling getcallbackvalue: " .. check(result, "string"))
				assert(result == cclosure, "getcallbackvalue did not return the correct newcclosure")

				local success5, result2 = pcall(function()
					return result()
				end)

				assert(success5, "Error while calling returned newcclosure: " .. check(result2, "string"))
				assert(result2 == true, "Returned newcclosure did not return true")
			end)

			test("getcallbackvalue handles hooked functions", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["hookfunction"], "Cannot test due to hookfunction not working")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe = Instance.new("BindableFunction")

				local og = function()
					return 1
				end

				local new = function()
					return 2
				end

				local success, err = pcall(function()
					hookfunction(og, new)
				end)

				assert(success, "Error while hooking function: " .. check(err, "string"))

				local success2, err2 = pcall(function()
					yippe.OnInvoke = og
				end)

				assert(success2, "Could not set OnInvoke callback: " .. check(err2, "string"))

				local success3, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)

				assert(success3, "Error while calling getcallbackvalue: " .. check(result, "string"))

				local success4, returned = pcall(function()
					return result()
				end)

				yippe:Destroy()

				assert(success4, "Error while calling returned callback: " .. check(returned, "string"))
				assert(returned == 2, "getcallbackvalue returned the original function instead of the hooked function")
			end)

			test("getcallbackvalue handles unassigned callbacks", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe = Instance.new("BindableFunction")

				local success, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)

				yippe:Destroy()

				assert(success, "Error while calling getcallbackvalue: " .. check(result, "string"))
				assert(result == nil, "getcallbackvalue did not return nil for an unassigned callback")
			end)

			test("getcallbackvalue keeps callbacks separate between Instances", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe1 = Instance.new("BindableFunction")
				local yippe2 = Instance.new("BindableFunction")

				local func = function()
					return "tung sahur"
				end

				local success, err = pcall(function()
					yippe1.OnInvoke = func
				end)

				assert(success, "Could not set yippe1 OnInvoke: " .. check(err, "string"))

				local success2, a = pcall(function()
					return getcallbackvalue(yippe1, "OnInvoke")
				end)

				assert(success2, "Error while getting yippe1 callback: " .. check(a, "string"))

				local success3, b = pcall(function()
					return getcallbackvalue(yippe2, "OnInvoke")
				end)

				yippe1:Destroy()
				yippe2:Destroy()

				assert(success3, "Error while getting yippe2 callback: " .. check(b, "string"))
				assert(a ~= b, "getcallbackvalue returned the same callback for separate instances")
				assert(a == func, "getcallbackvalue did not return yippe1's assigned callback")
				assert(b == nil, "getcallbackvalue returned a callback for an instance with no callback assigned")
			end)

			test("getcallbackvalue handles the same callback on multiple Instances", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

				local yippe1 = Instance.new("BindableFunction")
				local yippe2 = Instance.new("BindableFunction")

				local func = function()
					return "tung sahur"
				end

				local success, err = pcall(function()
					yippe1.OnInvoke = func
					yippe2.OnInvoke = func
				end)

				assert(success, "Could not set callbacks: " .. check(err, "string"))

				local success2, result1 = pcall(function()
					return getcallbackvalue(yippe1, "OnInvoke")
				end)

				assert(success2, "Error getting first callback: " .. check(result1, "string"))

				local success3, result2 = pcall(function()
					return getcallbackvalue(yippe2, "OnInvoke")
				end)

				yippe1:Destroy()
				yippe2:Destroy()

				assert(success3, "Error getting second callback: " .. check(result2, "string"))
				assert(result1 == func, "First instance returned the wrong callback")
				assert(result2 == func, "Second instance returned the wrong callback")
			end)

			test("getcallbackvalue rejects non-callback properties", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

				local part = Instance.new("Part")

				local success, result = pcall(function()
					return getcallbackvalue(part, "Name")
				end)

				part:Destroy()

				if not result then
					return "returns nil instead of erroring"
				else
					assert(not success, "getcallbackvalue did not error for a non-callback property")
				end
			end)

			test("getcallbackvalue handles callbacks hooked after assignment", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["hookfunction"], "Cannot test due to hookfunction not working")

				local yippe = Instance.new("BindableFunction")

				local original = function()
					return "original"
				end

				local hooked = function()
					return "hooked"
				end

				local success, err = pcall(function()
					yippe.OnInvoke = original
				end)
				assert(success, "Could not set OnInvoke callback: " .. check(err, "string"))

				local success2, err2 = pcall(function()
					hookfunction(original, hooked)
				end)
				assert(success2, "Could not hook callback: " .. check(err2, "string"))

				local success3, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)
				assert(success3, "Error while getting callback: " .. check(result, "string"))

				local success4, returned = pcall(function()
					return result()
				end)

				yippe:Destroy()

				assert(success4, "Error while calling returned callback: " .. check(returned, "string"))
				assert(returned == "hooked", "getcallbackvalue did not reflect the hook")
			end)

			test("getcallbackvalue does not read callbacks from tables", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

				local func = function()
					return true
				end

				local tbl = {
					OnInvoke = func
				}

				local success, result = pcall(function()
					return getcallbackvalue(tbl, "OnInvoke")
				end)

				if success then
					assert(result ~= func, "getcallbackvalue incorrectly returned a table callback")
				end
			end)

			test("getcallbackvalue works with cloneref", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["cloneref"], "Cannot test due to cloneref not working")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe = Instance.new("BindableFunction")

				local func = function()
					return "cloneref"
				end

				local success, err = pcall(function()
					yippe.OnInvoke = func
				end)
				assert(success, "Could not set OnInvoke callback: " .. check(err, "string"))

				local success2, clone = pcall(function()
					return cloneref(yippe)
				end)
				assert(success2, "Error while creating cloneref: " .. check(clone, "string"))
				assert(typeof(clone) == "Instance", "cloneref did not return an Instance")

				local success3, result = pcall(function()
					return getcallbackvalue(clone, "OnInvoke")
				end)

				yippe:Destroy()

				assert(success3, "Error while calling getcallbackvalue with cloneref: " .. check(result, "string"))
				assert(result == func, "getcallbackvalue did not return the correct callback through cloneref")

				local success4, returned = pcall(function()
					return result()
				end)

				assert(success4, "Error while calling returned callback: " .. check(returned, "string"))
				assert(returned == "cloneref", "Returned callback produced the wrong result")
			end)

			test("getcallbackvalue preserves callback upvalues", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe = Instance.new("BindableFunction")

				local value = "tung sahur"

				local func = function()
					return value
				end

				local success, err = pcall(function()
					yippe.OnInvoke = func
				end)
				assert(success, "Could not set OnInvoke callback: " .. check(err, "string"))

				local success2, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)

				yippe:Destroy()

				assert(success2, "Error while calling getcallbackvalue: " .. check(result, "string"))
				assert(result == func, "getcallbackvalue did not return the original closure")

				local success3, returned = pcall(function()
					return result()
				end)

				assert(success3, "Error while calling returned callback: " .. check(returned, "string"))
				assert(returned == "tung sahur", "Returned callback did not preserve its upvalue")
			end)

			test("getcallbackvalue preserves live callback upvalues", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe = Instance.new("BindableFunction")

				local value = 1

				local func = function()
					return value
				end

				yippe.OnInvoke = func

				local success, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)
				assert(success, "Error while calling getcallbackvalue: " .. check(result, "string"))

				assert(result == func, "getcallbackvalue did not return the original closure")

				value = 2

				local success2, returned = pcall(function()
					return result()
				end)

				yippe:Destroy()

				assert(success2, "Error while calling returned callback: " .. check(returned, "string"))
				assert(returned == 2, "Returned callback did not preserve its live upvalue")
			end)

			test("getcallbackvalue handles callbacks erroring", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe = Instance.new("BindableFunction")

				local func = function()
					error("callback error")
				end

				yippe.OnInvoke = func

				local success, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)
				assert(success, "Error while getting callback: " .. check(result, "string"))
				assert(result == func, "Wrong callback returned")

				local success2, err = pcall(function()
					result()
				end)

				yippe:Destroy()

				assert(not success2, "Returned callback did not produce an error")
				assert(typeof(err) == "string", "Callback error was not a string")
				assert(string.find(err, "callback error", 1, true), "Wrong callback error was produced")
			end)

			test("getcallbackvalue property name is case sensitive", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

				local yippe = Instance.new("BindableFunction")
				yippe.OnInvoke = function()
					return true
				end

				local success = pcall(function()
					getcallbackvalue(yippe, "oninvoke")
				end)

				yippe:Destroy()

				assert(not success, "getcallbackvalue accepted an incorrectly cased property name")
			end)

			test("getcallbackvalue handles a function hooked twice", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["hookfunction"], "Cannot test due to hookfunction not working")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

				local yippe = Instance.new("BindableFunction")

				local original = function()
					return "original"
				end

				local first = function()
					return "first"
				end

				local second = function()
					return "second"
				end

				local success, err = pcall(function()
					yippe.OnInvoke = original
				end)
				assert(success, "Could not set OnInvoke callback: " .. check(err, "string"))

				local success2, err2 = pcall(function()
					hookfunction(original, first)
				end)
				assert(success2, "Could not apply first hook: " .. check(err2, "string"))

				local success3, err3 = pcall(function()
					hookfunction(original, second)
				end)
				assert(success3, "Could not apply second hook: " .. check(err3, "string"))

				local success4, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)
				assert(success4, "Error while getting callback: " .. check(result, "string"))

				local success5, returned = pcall(function()
					return result()
				end)

				yippe:Destroy()

				assert(success5, "Error while calling returned callback: " .. check(returned, "string"))
				assert(returned == "second", "Second hook was not applied")
			end)

			test("getcallbackvalue works with restorefunction", function()
				assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
				assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")
				assert(working["restorefunction"], "Cannot test due to restorefunction not working")
				assert(working["hookfunction"], "Cannot test due to hookfunction not working")

				local yippe = Instance.new("BindableFunction")

				local original = function()
					return "original"
				end

				local first = function()
					return "first"
				end

				local second = function()
					return "second"
				end

				local success, err = pcall(function()
					hookfunction(original, first)
				end)
				assert(success, "Could not apply first hook: " .. check(err, "string"))

				local success2, err2 = pcall(function()
					hookfunction(original, second)
				end)
				assert(success2, "Could not apply second hook: " .. check(err2, "string"))

				local success3, err3 = pcall(function()
					yippe.OnInvoke = original
				end)
				assert(success3, "Could not set OnInvoke callback: " .. check(err3, "string"))

				local success4, result = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)
				assert(success4, "Error while getting hooked callback: " .. check(result, "string"))

				local success5, returned = pcall(function()
					return result()
				end)
				assert(success5, "Error while calling hooked callback: " .. check(returned, "string"))
				assert(returned == "second", "Second hook was not active")

				local success6, err4 = pcall(function()
					restorefunction(original)
				end)
				assert(success6, "Could not restore function: " .. check(err4, "string"))

				local success7, restored = pcall(function()
					return getcallbackvalue(yippe, "OnInvoke")
				end)
				assert(success7, "Error while getting restored callback: " .. check(restored, "string"))

				local success8, returned2 = pcall(function()
					return restored()
				end)

				yippe:Destroy()

				assert(success8, "Error while calling restored callback: " .. check(returned2, "string"))
				assert(returned2 == "original", "restorefunction did not restore the original callback")
			end)

			AsCon(#failures == 0, "getcallbackvalue", failures[1]);
		end
	end);
	if not a then
		AsCon(4 < 3, "getcallbackvalue", "Returned an unexpected error " .. tostring(b));
	end
	local a, b = pcall(function()
		if getconnections then
			local function cleanup(self)
				if self._conn then
					self._conn:Disconnect()
				end
				self._conn = nil
				self._connObj = nil
			end

			local function checkProperty(self, prop)
				if not self._conn or not self._connObj then
					return {
						status = 200,
						message = "Passed",
					}
				end

				local connObj = self._connObj
				local ps, val = pcall(function()
					return connObj[prop]
				end)
				if not ps or val == nil then
					cleanup(self)
					return {
						status = 500,
						message = `ConnectionProxy missing property: {prop}`,
					}
				end

				return {
					status = 200,
					message = "Passed",
				}
			end

			local function report(status, message)
				return {
					status = status,
					message = message,
				}
			end

			local function capture(...)
				return { n = select("#", ...), ... }
			end

			local function drop(event)
				event:Destroy()
			end

			local function unblock(event)
				pcall(function()
					event:Fire()
				end)
				event:Destroy()
			end

			local function park(event)
				local waiter
				local got
				task.spawn(function()
					waiter = coroutine.running()
					got = capture(event.Event:Wait())
				end)
				task.wait()
				return waiter, function()
					return got
				end
			end

			local spec = {
				global = "getconnections",
				type = "function",
				cases = {
					{
						id = "fetch",
						run = function(self)
							local Event = Instance.new("BindableEvent")

							self._called = false
							local function handler()
								self._called = true
							end

							self._handler = handler
							local conn = Event.Event:Connect(handler)

							self._event = Event
							self._conn = conn

							local s, connections = pcall(function()
								return getconnections(Event.Event)
							end)

							if not s then
								cleanup(self)
								return {
									status = 0,
									message = `Ambiguous error: {connections}`,
								}
							end

							self._connections = connections

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "type",
						run = function(self)
							if not self._conn then
								return {
									status = 200,
									message = "Passed",
								}
							end

							if type(self._connections) ~= "table" then
								cleanup(self)
								return {
									status = 500,
									message = "Return type is not a table",
								}
							end

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "count",
						run = function(self)
							if not self._conn or type(self._connections) ~= "table" then
								return {
									status = 200,
									message = "Passed",
								}
							end

							local connections = self._connections
							if #connections ~= 1 then
								cleanup(self)
								return {
									status = 500,
									message = `Expected 1 connection but found {#connections}`,
								}
							end

							self._connObj = connections[1]

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					-- Properties
					{
						id = "prop-enabled",
						run = function(self)
							return checkProperty(self, "Enabled")
						end,
					},
					{
						id = "prop-foreign-state",
						run = function(self)
							return checkProperty(self, "ForeignState")
						end,
					},
					{
						id = "prop-lua-connection",
						run = function(self)
							return checkProperty(self, "LuaConnection")
						end,
					},
					{
						id = "prop-function",
						run = function(self)
							return checkProperty(self, "Function")
						end,
					},
					{
						id = "prop-thread",
						run = function(self)
							return checkProperty(self, "Thread")
						end,
					},
					{
						id = "prop-fire",
						run = function(self)
							return checkProperty(self, "Fire")
						end,
					},
					{
						id = "prop-defer",
						run = function(self)
							return checkProperty(self, "Defer")
						end,
					},
					{
						id = "prop-disconnect",
						run = function(self)
							return checkProperty(self, "Disconnect")
						end,
					},
					{
						id = "prop-disable",
						run = function(self)
							return checkProperty(self, "Disable")
						end,
					},
					{
						id = "prop-enable",
						run = function(self)
							return checkProperty(self, "Enable")
						end,
					},
					{
						id = "starts-enabled",
						run = function(self)
							if not self._conn or not self._connObj then
								return {
									status = 200,
									message = "Passed",
								}
							end

							if self._connObj.Enabled ~= true then
								cleanup(self)
								return {
									status = 500,
									message = "Enabled was not true for a new connection",
								}
							end

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "lua",
						run = function(self)
							if not self._conn or not self._connObj then
								return {
									status = 200,
									message = "Passed",
								}
							end

							if self._connObj.LuaConnection ~= true then
								cleanup(self)
								return {
									status = 500,
									message = "LuaConnection was not true for a Luau connection",
								}
							end

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "foreign",
						run = function(self)
							if not self._conn or not self._connObj then
								return {
									status = 200,
									message = "Passed",
								}
							end

							if self._connObj.ForeignState ~= false then
								cleanup(self)
								return {
									status = 500,
									message = "ForeignState was true for a connection created here",
								}
							end

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "function",
						run = function(self)
							if not self._conn or not self._connObj or not self._handler then
								return {
									status = 200,
									message = "Passed",
								}
							end

							if self._connObj.Function ~= self._handler then
								cleanup(self)
								return {
									status = 500,
									message = "Function was not the connected callback",
								}
							end

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "thread",
						run = function(self)
							if not self._conn or not self._connObj then
								return {
									status = 200,
									message = "Passed",
								}
							end

							if type(self._connObj.Thread) ~= "thread" then
								cleanup(self)
								return {
									status = 500,
									message = "Thread was not a thread",
								}
							end

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					-- ConnectionProxy
					{
						id = "fire",
						run = function(self)
							if not self._conn or not self._connObj then
								return {
									status = 200,
									message = "Passed",
								}
							end

							local connObj = self._connObj
							local fs, fe = pcall(function()
								connObj:Fire()
							end)

							task.wait()

							if not fs then
								cleanup(self)
								return {
									status = 500,
									message = `Errored calling ConnectionProxy:Fire() - {fe}`,
								}
							end

							self._fireRan = true

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "fired",
						run = function(self)
							if not self._fireRan or not self._conn then
								return {
									status = 200,
									message = "Passed",
								}
							end

							if not self._called then
								cleanup(self)
								return {
									status = 500,
									message = "Handler was not called when invoking ConnectionProxy:Fire()",
								}
							end

							self._called = false
							self._handlerSeen = true

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					-- Disable
					{
						id = "disable",
						run = function(self)
							if not self._handlerSeen or not self._conn then
								return {
									status = 200,
									message = "Passed",
								}
							end

							local connObj = self._connObj
							local ds, de = pcall(function()
								connObj:Disable()
							end)

							if not ds then
								cleanup(self)
								return {
									status = 500,
									message = `Errored calling ConnectionProxy:Disable() - {de}`,
								}
							end

							self._disableRan = true

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "disabled",
						run = function(self)
							if not self._disableRan or not self._conn then
								return {
									status = 200,
									message = "Passed",
								}
							end

							if self._connObj.Enabled ~= false then
								cleanup(self)
								return {
									status = 500,
									message = "Enabled property not set to false after calling Disable()",
								}
							end

							self._disabled = true

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "disabled-signal",
						run = function(self)
							if not self._disabled or not self._conn then
								return {
									status = 200,
									message = "Passed",
								}
							end

							self._event:Fire()
							task.wait()
							if self._called then
								cleanup(self)
								return {
									status = 500,
									message = "Handler was called after being disabled",
								}
							end

							self._silenceChecked = true

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					-- Enable
					{
						id = "enable",
						run = function(self)
							if not self._silenceChecked or not self._conn then
								return {
									status = 200,
									message = "Passed",
								}
							end

							local connObj = self._connObj
							local es, ee = pcall(function()
								connObj:Enable()
							end)

							if not es then
								cleanup(self)
								return {
									status = 500,
									message = `Errored calling ConnectionProxy:Enable() - {ee}`,
								}
							end

							self._enableRan = true

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "enabled",
						run = function(self)
							if not self._enableRan or not self._conn then
								return {
									status = 200,
									message = "Passed",
								}
							end

							if self._connObj.Enabled ~= true then
								cleanup(self)
								return {
									status = 500,
									message = "Enabled property not set to true after calling Enable()",
								}
							end

							self._enabled = true

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "reenabled",
						run = function(self)
							if not self._enabled or not self._conn then
								return {
									status = 200,
									message = "Passed",
								}
							end

							self._event:Fire()
							task.wait()
							if not self._called then
								cleanup(self)
								return {
									status = 500,
									message = "Handler was not called after being re-enabled",
								}
							end

							self._reenabled = true

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					-- Disconnect
					{
						id = "disconnect",
						run = function(self)
							if not self._reenabled or not self._conn or not self._connObj then
								return {
									status = 200,
									message = "Passed",
								}
							end

							local connObj = self._connObj
							local discs, disce = pcall(function()
								connObj:Disconnect()
							end)

							if not discs then
								return {
									status = 500,
									message = `Errored calling ConnectionProxy:Disconnect() - {disce}`,
								}
							end

							self._disconnected = true

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "disconnected",
						run = function(self)
							if not self._disconnected or not self._conn or not self._connObj then
								return {
									status = 200,
									message = "Passed",
								}
							end

							local connObj = self._connObj
							local conn = self._conn
							if connObj.Enabled ~= false and conn.Connected ~= false then
								return {
									status = 500,
									message = "Connection did not successfully disconnect when invoking ConnectionProxy:Disconnect()",
								}
							end

							return {
								status = 200,
								message = "Passed",
							}
						end,
					},
					{
						id = "defer",
						run = function()
							local event = Instance.new("BindableEvent")
							local got
							local function handler(...)
								got = capture(...)
							end

							event.Event:Connect(handler)
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								drop(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local proxy = type(list) == "table" and list[1] or nil
							if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
								drop(event)
								return report(500, "Defer had no connection to call")
							end

							local called, err = pcall(function()
								proxy:Defer("brine", 9)
							end)
							if not called then
								drop(event)
								return report(500, `Errored calling ConnectionProxy:Defer() - {err}`)
							end
							if got ~= nil then
								drop(event)
								return report(500, "Defer ran the callback before the caller yielded")
							end

							task.wait()
							drop(event)
							if got == nil or got.n ~= 2 or got[1] ~= "brine" or got[2] ~= 9 then
								return report(500, "Defer did not deliver the arguments")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "defer-arity",
						run = function()
							local event = Instance.new("BindableEvent")
							local logs = {}
							local function handler(...)
								table.insert(logs, capture(...))
							end

							event.Event:Connect(handler)
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								drop(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local proxy = type(list) == "table" and list[1] or nil
							if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
								drop(event)
								return report(500, "Defer had no connection to call")
							end

							local called, err = pcall(function()
								proxy:Defer()
								proxy:Defer(nil)
							end)
							if not called then
								drop(event)
								return report(500, `Errored calling ConnectionProxy:Defer() - {err}`)
							end
							if #logs ~= 0 then
								drop(event)
								return report(500, "Defer ran the callback before the caller yielded")
							end

							task.wait()
							drop(event)
							if #logs ~= 2 or logs[1].n ~= 0 or logs[2].n ~= 1 or logs[2][1] ~= nil then
								return report(500, "Defer did not preserve the argument count")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "defer-queue",
						run = function()
							local event = Instance.new("BindableEvent")
							local logs = {}
							local words = { "slate", "amber", "pebble", "mica", "brine" }
							local function handler(word)
								table.insert(logs, word)
							end

							event.Event:Connect(handler)
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								drop(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local proxy = type(list) == "table" and list[1] or nil
							if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
								drop(event)
								return report(500, "Defer had no connection to call")
							end

							for _, word in words do
								local called, err = pcall(function()
									proxy:Defer(word)
								end)
								if not called then
									drop(event)
									return report(500, `Errored calling ConnectionProxy:Defer() - {err}`)
								end
							end
							if #logs ~= 0 then
								drop(event)
								return report(500, "Defer ran the callback before the caller yielded")
							end

							task.wait()
							drop(event)
							if #logs ~= #words then
								return report(500, "Defer did not deliver the queued arguments")
							end
							for index, word in words do
								if logs[index] ~= word then
									return report(500, "Defer did not keep the queued order")
								end
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "fire-args",
						run = function()
							local event = Instance.new("BindableEvent")
							local got
							local function handler(...)
								got = capture(...)
							end

							event.Event:Connect(handler)
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								drop(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local proxy = type(list) == "table" and list[1] or nil
							if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
								drop(event)
								return report(500, "Fire had no connection to call")
							end

							local called, err = pcall(function()
								proxy:Fire("mica", nil, 4)
							end)
							drop(event)
							if not called then
								return report(500, `Errored calling ConnectionProxy:Fire() - {err}`)
							end
							if got == nil then
								return report(500, "Fire did not run the callback before it returned")
							end
							if got.n ~= 3 or got[1] ~= "mica" or got[2] ~= nil or got[3] ~= 4 then
								return report(500, "Fire did not deliver the arguments")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "wait-listed",
						run = function()
							local event = Instance.new("BindableEvent")
							local waiter = park(event)
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								unblock(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local proxy
							if type(list) == "table" then
								for _, item in list do
									if item.Thread == waiter then
										proxy = item
									end
								end
							end
							if not proxy then
								unblock(event)
								return report(500, "The waiting connection was not listed")
							end
							if proxy.Function ~= nil then
								unblock(event)
								return report(500, "The waiting connection had a callback")
							end
							if proxy.Thread ~= waiter then
								unblock(event)
								return report(500, "The waiting connection thread was not the parked thread")
							end
							if proxy.ForeignState ~= false then
								unblock(event)
								return report(500, "The waiting connection was marked foreign")
							end
							if proxy.Enabled ~= true then
								unblock(event)
								return report(500, "The waiting connection was not enabled")
							end

							unblock(event)
							return report(200, "Passed")
						end,
					},
					{
						id = "wait-fire",
						run = function()
							local event = Instance.new("BindableEvent")
							local waiter, read = park(event)
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								unblock(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local proxy
							if type(list) == "table" then
								for _, item in list do
									if item.Thread == waiter then
										proxy = item
									end
								end
							end
							if not proxy then
								unblock(event)
								return report(500, "The waiting connection was not listed")
							end

							local called, err = pcall(function()
								proxy:Fire("quartz", 3)
							end)
							local got = read()
							if got == nil then
								unblock(event)
							else
								drop(event)
							end
							if not called then
								return report(500, `Errored calling ConnectionProxy:Fire() - {err}`)
							end
							if got == nil or got.n ~= 2 or got[1] ~= "quartz" or got[2] ~= 3 then
								return report(500, "Fire did not resume the waiting thread")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "wait-defer",
						run = function()
							local event = Instance.new("BindableEvent")
							local waiter, read = park(event)
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								unblock(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local proxy
							if type(list) == "table" then
								for _, item in list do
									if item.Thread == waiter then
										proxy = item
									end
								end
							end
							if not proxy then
								unblock(event)
								return report(500, "The waiting connection was not listed")
							end

							local called, err = pcall(function()
								proxy:Defer("kelp", 5)
							end)
							if not called then
								unblock(event)
								return report(500, `Errored calling ConnectionProxy:Defer() - {err}`)
							end
							if read() ~= nil then
								drop(event)
								return report(500, "Defer resumed the waiting thread before yielding")
							end

							task.wait()
							local got = read()
							if got == nil then
								unblock(event)
							else
								drop(event)
							end
							if got == nil or got.n ~= 2 or got[1] ~= "kelp" or got[2] ~= 5 then
								return report(500, "Defer did not resume the waiting thread")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "wait-one",
						run = function()
							local event = Instance.new("BindableEvent")
							local firstWaiter
							local firstGot
							local secondWaiter
							local secondGot
							task.spawn(function()
								firstWaiter = coroutine.running()
								firstGot = capture(event.Event:Wait())
							end)
							task.spawn(function()
								secondWaiter = coroutine.running()
								secondGot = capture(event.Event:Wait())
							end)
							task.wait()

							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								unblock(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local firstProxy
							local secondProxy
							if type(list) == "table" then
								for _, item in list do
									if item.Thread == firstWaiter then
										firstProxy = item
									elseif item.Thread == secondWaiter then
										secondProxy = item
									end
								end
							end
							if not firstProxy or not secondProxy then
								unblock(event)
								return report(500, "The waiting connection was not listed")
							end

							local called, err = pcall(function()
								firstProxy:Fire("pebble")
							end)
							if not called then
								unblock(event)
								return report(500, `Errored calling ConnectionProxy:Fire() - {err}`)
							end
							if secondGot ~= nil then
								pcall(function()
									secondProxy:Fire()
								end)
								drop(event)
								return report(500, "Fire resumed a different waiting thread")
							end
							if firstGot == nil or firstGot.n ~= 1 or firstGot[1] ~= "pebble" then
								unblock(event)
								return report(500, "Fire did not resume the waiting thread")
							end

							pcall(function()
								secondProxy:Fire()
							end)
							drop(event)
							return report(200, "Passed")
						end,
					},
					{
						id = "many",
						run = function()
							local event = Instance.new("BindableEvent")
							local handlers = {}
							for _ = 1, 16 do
								local function handler() end
								table.insert(handlers, handler)
								event.Event:Connect(handler)
							end

							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								drop(event)
								return report(0, `Ambiguous error: {list}`)
							end
							if type(list) ~= "table" or #list ~= 16 then
								local found = type(list) == "table" and #list or 0
								drop(event)
								return report(500, `Expected 16 connections but found {found}`)
							end

							local present = {}
							for _, item in list do
								present[item.Function] = true
							end
							for _, handler in handlers do
								if not present[handler] then
									drop(event)
									return report(500, "getconnections did not return every connection")
								end
							end

							drop(event)
							return report(200, "Passed")
						end,
					},
					{
						id = "empty",
						run = function()
							local event = Instance.new("BindableEvent")
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								drop(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local count = 0
							if type(list) == "table" then
								for _ in list do
									count += 1
								end
							end
							drop(event)
							if type(list) ~= "table" or count ~= 0 then
								return report(500, "getconnections did not return an empty list")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "disconnect-gone",
						run = function()
							local event = Instance.new("BindableEvent")
							local called = false
							local function handler()
								called = true
							end

							event.Event:Connect(handler)
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								drop(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local proxy = type(list) == "table" and list[1] or nil
							if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
								drop(event)
								return report(500, "Disconnect had no connection to call")
							end

							local discs, disce = pcall(function()
								proxy:Disconnect()
							end)
							if not discs then
								drop(event)
								return report(500, `Errored calling ConnectionProxy:Disconnect() - {disce}`)
							end

							local againOk, again = pcall(getconnections, event.Event)
							local count = 0
							if againOk and type(again) == "table" then
								for _ in again do
									count += 1
								end
							end
							if not againOk or count ~= 0 then
								drop(event)
								return report(500, "Disconnect left the connection on the signal")
							end

							event:Fire()
							task.wait()
							drop(event)
							if called then
								return report(500, "Handler was called after being disconnected")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "refetch",
						run = function()
							local event = Instance.new("BindableEvent")
							local function handler() end
							event.Event:Connect(handler)

							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								drop(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local againOk, again = pcall(getconnections, event.Event)
							drop(event)
							if not againOk then
								return report(0, `Ambiguous error: {again}`)
							end

							local first = type(list) == "table" and list[1] or nil
							local second = type(again) == "table" and again[1] or nil
							local firstOk = type(first) == "table" or type(first) == "userdata"
							local secondOk = type(second) == "table" or type(second) == "userdata"
							if not firstOk or not secondOk or first.Function ~= handler or second.Function ~= handler then
								return report(500, "A later getconnections did not return the same callback")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "disabled-listed",
						run = function()
							local event = Instance.new("BindableEvent")
							local called = false
							local function handler()
								called = true
							end

							event.Event:Connect(handler)
							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								drop(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local proxy = type(list) == "table" and list[1] or nil
							if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
								drop(event)
								return report(500, "Disable had no connection to call")
							end

							local disabled, err = pcall(function()
								proxy:Disable()
							end)
							if not disabled then
								drop(event)
								return report(500, `Errored calling ConnectionProxy:Disable() - {err}`)
							end

							local againOk, again = pcall(getconnections, event.Event)
							if not againOk then
								drop(event)
								return report(0, `Ambiguous error: {again}`)
							end

							local found
							if type(again) == "table" then
								for _, item in again do
									if item.Function == handler then
										found = item
									end
								end
							end
							if not found then
								drop(event)
								return report(500, "Disable dropped the connection")
							end
							if found.Enabled ~= false then
								drop(event)
								return report(500, "Enabled property not set to false after calling Disable()")
							end

							event:Fire()
							task.wait()
							drop(event)
							if called then
								return report(500, "A disabled connection still received the signal")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "both",
						run = function()
							local event = Instance.new("BindableEvent")
							local function handler() end
							event.Event:Connect(handler)
							local waiter = park(event)

							local ok, list = pcall(getconnections, event.Event)
							if not ok then
								unblock(event)
								return report(0, `Ambiguous error: {list}`)
							end

							local sawCallback = false
							local sawWaiter = false
							if type(list) == "table" then
								for _, item in list do
									if item.Function == handler then
										sawCallback = true
									end
									if item.Thread == waiter then
										sawWaiter = true
									end
								end
							end
							unblock(event)
							if not sawCallback or not sawWaiter then
								return report(500, "getconnections did not list both the callback and the waiting thread")
							end

							return report(200, "Passed")
						end,
					},
					{
						id = "non-signal",
						run = function()
							local event = Instance.new("BindableEvent")
							local acceptedInstance = pcall(getconnections, event)
							local acceptedMissing = pcall(getconnections)
							drop(event)
							if acceptedInstance or acceptedMissing then
								return report(500, "getconnections accepted a value that is not a signal")
							end

							return report(200, "Passed")
						end,
					},
				},
			};
			local state = {};
			local failures = {};
			for _, case in ipairs(spec.cases) do
				local ok, result = pcall(case.run, state);
				if not ok then
					table.insert(failures, tostring(case.id) .. ": errored: " .. tostring(result));
				elseif type(result) == "table" and (result.status ~= 200) then
					table.insert(failures, tostring(case.id) .. ": " .. tostring(result.message));
				end
			end
			AsCon(#failures == 0, "getconnections", failures[1]);
		end
	end);
	if not a then
		AsCon(4 < 3, "getconnections", "Returned an unexpected error " .. tostring(b));
	end
	pcall(function()
		if (isfolder and makefolder and delfolder and listfiles and writefile and readfile) then
			if isfolder(".tests") then
				delfolder(".tests");
			end
			makefolder(".tests");
			if isfolder(".tests") then
				AsCon(3 < 4, "makefolder", "An issue happened while making a folder");
			end
			AsCon(isfolder(".tests"), "isfolder", "Couldn't read the folder");
			writefile(".tests/readfile.txt", "yay");
			writefile(".tests/loadfile.txt", "return ... + 3");
			AsCon(readfile(".tests/readfile.txt") == "yay", "writefile", "Didn't return the correct content");
			AsCon(readfile(".tests/readfile.txt") == "yay", "readfile", "Couldn't read the file");
			appendfile(".tests/readfile.txt", "Hello");
			AsCon(readfile(".tests/readfile.txt") == "yayHello", "appendfile", "Couldn't append the file");
			makefolder(".tests/listfiles");
			writefile(".tests/listfiles/test_2.txt", "");
			local f = listfiles(".tests/listfiles");
			AsCon(isfile(f[1]), "isfile", "Couldn't check for file");
			makefolder(".tests/listfiles_2");
			makefolder(".tests/listfiles_2/test_1");
			makefolder(".tests/listfiles_2/test_2");
			local a, b = pcall(function()
				return loadfile(".tests/loadfile.txt")(2);
			end);
			if not a then
				AsCon(4 < 3, "loadfile", b);
			elseif (b == 5) then
				AsCon(3 < 4, "loadfile", "wowowow");
			end
			local f = listfiles(".tests/listfiles_2");
			AsCon(#f == 2, "listfiles", "Couldn't list the files");
			delfolder(".tests/listfiles");
			AsCon(not isfolder(".tests/listfiles"), "delfolder", "Failed to delete file");
			delfile(".tests/loadfile.txt");
			AsCon(not isfile(".tests/loadfile.txt"), "delfile", "Failed to delete file");
		else
			AsCon(4 < 3, "loadfile", "function is nil");
			AsCon(4 < 3, "makefolder", "function is nil");
			AsCon(4 < 3, "isfile", "function is nil");
			AsCon(4 < 3, "isfolder", "function is nil");
			AsCon(4 < 3, "delfolder", "function is nil");
			AsCon(4 < 3, "listfiles", "function is nil");
			AsCon(4 < 3, "delfolder", "function is nil");
			AsCon(4 < 3, "writefile", "function is nil");
			AsCon(4 < 3, "readfile", "function is nil");
		end
	end);
	pcall(function()
		writefile(".tests/getcustomasset.txt", "tigari_la_bucata");
		local CID = getcustomasset(".tests/getcustomasset.txt");
		AsCon(type(CID) == "string", "getcustomasset", "Didn't return a string");
		AsCon(#CID > 0, "getcustomasset", "Returns an empty string");
		AsCon(string.match(CID, "rbxasset://") == "rbxasset://", "getcustomasset", "Doesn't return a 'rbxasset://' ");
	end);
	local function createEditableImage()
		local image;
		local ok = pcall(function()
			image = game:GetService("AssetService"):CreateEditableImage();
		end);
		if (not ok) or (image == nil) then
			ok, image = pcall(Instance.new, "EditableImage");
		end
		if ok then
			return image;
		end
		return nil;
	end
	local a, b = pcall(function()
		local fire = Instance.new("Fire");
		local sizeValue, sizeHidden = gethiddenproperty(fire, "size_xml");
		AsCon(sizeValue ~= nil, "gethiddenproperty", "Returns nil for size_xml");
		AsCon(sizeHidden == true, "gethiddenproperty", "Failed to determine if size_xml is hidden");
		local nameValue, nameHidden = gethiddenproperty(fire, "Name");
		AsCon(type(nameValue) == "string", "gethiddenproperty", "Didn't return a normal property's value");
		AsCon(nameHidden == false, "gethiddenproperty", "Returned true for a normal property");
		AsCon(not isscriptable or (isscriptable(fire, "size_xml") == false), "gethiddenproperty", "Reading it made the property scriptable");
		local part = Instance.new("Part");
		local networkOwner, networkHidden = gethiddenproperty(part, "NetworkOwnerV3");
		AsCon(networkOwner ~= nil, "gethiddenproperty", "Couldn't read NetworkOwnerV3");
		AsCon((typeof(networkOwner) == "SystemAddress") or (type(networkOwner) == "number"), "gethiddenproperty", "NetworkOwnerV3 wasn't a SystemAddress or number (got " .. typeof(networkOwner) .. ")");
		AsCon(networkHidden == true, "gethiddenproperty", "NetworkOwnerV3 should be hidden");
		part:SetAttribute("sUNC_test", "yes");
		local attributes = gethiddenproperty(part, "AttributesSerialize");
		AsCon(type(attributes) == "string", "gethiddenproperty", "AttributesSerialize wasn't a BinaryString (got " .. typeof(attributes) .. ")");
		AsCon(#attributes > 0, "gethiddenproperty", "AttributesSerialize was empty");
		pcall(function()
			part:AddTag("sUNC_tag");
		end);
		local tags = gethiddenproperty(part, "Tags");
		AsCon(type(tags) == "string", "gethiddenproperty", "Tags wasn't a BinaryString (got " .. typeof(tags) .. ")");
		local directMaterialColorsOk = pcall(function()
			return part.MaterialColors;
		end);
		if directMaterialColorsOk then
			local materialColors = gethiddenproperty(part, "MaterialColors");
			AsCon(type(materialColors) == "string", "gethiddenproperty", "MaterialColors wasn't a BinaryString (got " .. typeof(materialColors) .. ")");
		end
		local aeroMeshDataOk = pcall(function()
			return part.AeroMeshData;
		end);
		if aeroMeshDataOk then
			local aeroMeshData = gethiddenproperty(part, "AeroMeshData");
			AsCon(type(aeroMeshData) == "string", "gethiddenproperty", "AeroMeshData wasn't a BinaryString (got " .. typeof(aeroMeshData) .. ")");
		end
		local editableImage = createEditableImage();
		if editableImage then
			local imageOk, imageData = pcall(gethiddenproperty, editableImage, "ImageData");
			AsCon(imageOk and (imageData ~= nil), "gethiddenproperty", "Couldn't read ImageData on an EditableImage");
		end
		local missingOk, missingValue = pcall(gethiddenproperty, fire, "ThisPropertyDoesNotExist");
		AsCon((not missingOk) or (missingValue == nil), "gethiddenproperty", "Returned a value for a property that doesn't exist");
		local otherClassOk, otherClassValue = pcall(gethiddenproperty, fire, "Shape");
		AsCon((not otherClassOk) or (otherClassValue == nil), "gethiddenproperty", "Returned a value for a property from another class");
	end);
	if not a then
		AsCon(4 < 3, "gethiddenproperty", "Returned an unexpected error (usually means the function is not implemented correctly) " .. tostring(b));
	end
	pcall(function()
		if gethiddenproperty then
			-- Ported from the UNC types test. Currently doesn't account for types being faked.
			local failures = {};
			local function test(inst, prop, label)
				if not inst then
					return;
				end
				local ok, result = pcall(gethiddenproperty, inst, prop);
				if (not ok) or ((type(result) == "string") and string.find(result, "Unable to get property ", 1, true)) then
					table.insert(failures, "failed on " .. label .. " (" .. tostring(result) .. ")");
				elseif (result == nil) then
					table.insert(failures, "returned nil for " .. label);
				end
			end
			local function find(class)
				return game:FindFirstChildWhichIsA(class, true);
			end
			local function make(className)
				local ok, instance = pcall(Instance.new, className);
				if ok then
					return instance;
				end
				return nil;
			end
			local wrapLayer = make("WrapLayer");
			local part = Instance.new("Part");
			local weld = make("WeldConstraint");
			if weld then
				weld.Part0 = part;
			end
			local union = make("UnionOperation");
			local partOp;
			pcall(function()
				for _, v in game:GetDescendants() do
					if v:IsA("PartOperation") and gethiddenproperty(v, "AssetId") then
						partOp = v;
						break;
					end
				end
			end);
			local userSettings;
			pcall(function()
				userSettings = UserSettings().GameSettings;
			end);
			test(workspace, "StreamOutBehavior", "Category:Enum");
			test(workspace, "ExplicitAutoJoints", "bool");
			test(userSettings, "gaID", "string");
			test(make("Script"), "CachedRemoteSource", "ProtectedString");
			test(workspace, "StreamingTargetRadius", "int");
			test(find("TextSource"), "UserIdReplicated", "int64");
			test(make("Sound"), "TimePositionReplicator", "double");
			test(workspace.Terrain, "GrassLength", "float");
			test(make("InputAction"), "Direction2DState", "Vector2");
			test(part, "size", "Vector3");
			test(part, "Origin", "CFrame");
			test(wrapLayer, "Color", "Color3");
			test(make("UIListLayout"), "HorizontalPadding", "UDim");
			test(wrapLayer, "HSRAssetId", "ContentId");
			test(workspace, "UniqueId", "UniqueId");
			test(weld, "Part0Internal", "Category:Class");
			test(make("AnimationRigData"), "parent", "BinaryString");
			test(part, "NetworkOwnerV3", "SystemAddress");
			test(wrapLayer, "HSRData", "SharedString");
			test(part, "Color3uint8", "Color3uint8");
			test(make("TerrainRegion"), "ExtentsMax", "Vector3int16");
			test(workspace, "WorldPivotData", "OptionalCoordinateFrame");
			test(union, "DCDPropertyData", "CSGPropertyData");
			test(union, "SolidMeshHolder", "NetAssetRef");
			test(part, "ReplicationPV", "ReplicationPV");
			test(make("Animator"), "FacsReplicationData", "FacsReplicationData");
			test(workspace.Terrain, "VoxelGridAssetContentMap", "AssetContentMap");
			test(partOp, "Content", "Content");
			test(find("Animator"), "AnimTrackMetadata0", "AnimTrackMetadata");
			test(find("Animator"), "AnimTrackPlayState0", "AnimTrackPlayState");
			test(find("Animator"), "AnimTrackWeight0", "AnimTrackWeight");
			local editableImage;
			pcall(function()
				editableImage = game:GetService("AssetService"):CreateEditableImage({Size = Vector2.new(256, 256)});
			end);
			test(editableImage, "ImageData", "Property of Object, not Instance");
			if wrapLayer then
				wrapLayer:Destroy();
			end
			part:Destroy();
			if weld then
				weld:Destroy();
			end
			if union then
				union:Destroy();
			end
			AsCon(#failures == 0, "gethiddenproperty", table.concat(failures, " | "));
		end
	end);
	local a, b = pcall(function()
		if sethiddenproperty then
			requiresPassed("gethiddenproperty", "sethiddenproperty");
			local fire = Instance.new("Fire");
			local hidden = sethiddenproperty(fire, "size_xml", 6);
			AsCon(hidden == true, "sethiddenproperty", "Did not return true for the hidden property");
			AsCon(gethiddenproperty(fire, "size_xml") == 6, "sethiddenproperty", "Did not set the hidden property");
			local part = Instance.new("Part");
			local oldCapabilities = gethiddenproperty(part, "DefinesCapabilities");
			local setHidden = sethiddenproperty(part, "DefinesCapabilities", true);
			AsCon(setHidden == true, "sethiddenproperty", "DefinesCapabilities wasn't treated as hidden");
			AsCon(gethiddenproperty(part, "DefinesCapabilities") == true, "sethiddenproperty", "Didn't set DefinesCapabilities");
			if oldCapabilities ~= nil then
				sethiddenproperty(part, "DefinesCapabilities", oldCapabilities);
			end
			local normal = sethiddenproperty(part, "Name", "RenamedByTest");
			AsCon(normal == false, "sethiddenproperty", "Didn't return false for a normal property");
			AsCon(part.Name == "RenamedByTest", "sethiddenproperty", "Didn't change a normal property");
		end
	end);
	if not a then
		AsCon(4 < 3, "sethiddenproperty", "Returned an unexpected error (usually means the function is not implemented correctly) " .. tostring(b));
	end
	local a, b = pcall(function()
		AsCon(typeof(gethui()) == "Instance", "gethui", "Didn't return the correct value");
		local sgui = Instance.new("ScreenGui");
		sgui.Parent = gethui();
		AsCon(gethui():FindFirstChild("ScreenGui"), "gethui", "Couldn't find the hidden ui");
		AsCon(gethui() == gethui(), "gethui", "Shouldn't create different references each time it's called");
		AsCon(gethui() ~= game:GetService("Players").LocalPlayer.PlayerGui, "gethui", "Shouldn't be PlayerGui");
		-- A game script's ContentProvider:PreloadAsync must not find UI parented to gethui().
		local probe = Instance.new("ImageLabel");
		probe.Name = "gethui_probe";
		probe.Image = "rbxassetid://8126452931";
		probe.Parent = sgui;
		local found = false;
		local identity = getthreadidentity and getthreadidentity();
		if setthreadidentity then
			pcall(setthreadidentity, 2);
		end
		pcall(function()
			game:GetService("ContentProvider"):PreloadAsync({game}, function(content)
				if (tostring(content) == "rbxassetid://8126452931") then
					found = true;
				end
			end);
		end);
		if (setthreadidentity and identity) then
			pcall(setthreadidentity, identity);
		end
		AsCon(not found, "gethui", "a game script's ContentProvider:PreloadAsync found UI parented to it");
	end);
	if not a then
		AsCon(4 < 3, "gethui", "Returned an unexpected error (usually means the function is not implemented correctly) ");
	end
	local a, b = pcall(function()
		local part = Instance.new("Part");
		local instances = getinstances();
		part.Name = ".";
		task.wait(0.08);
		local foundPart = false;
		for _, instance in pairs(instances) do
			if (instance == part) then
				foundPart = true;
			end
		end
		part:Destroy();
		AsCon(foundPart, "getinstances", "Failed to fetch an instance outside of 'game' ");
		local foundPlayer = false;
		for _, instance in pairs(instances) do
			if (instance.Name == game.Players.LocalPlayer.Name) then
				foundPlayer = true;
			end
		end
		AsCon(foundPlayer, "getinstances", "Couldn't fetch the needed value");
		local originalPart = Instance.new("Part");
		local clonedPart = originalPart:Clone();
		local clonedChild = Instance.new("Fire");
		clonedChild.Parent = clonedPart;
		local foundClonedChild = false;
		for _, instance in pairs(getinstances()) do
			if (instance == clonedChild) then
				foundClonedChild = true;
			end
		end
		clonedChild:Destroy();
		clonedPart:Destroy();
		originalPart:Destroy();
		AsCon(foundClonedChild, "getinstances", "missed an instance no script has used yet, like the child of a clone");
		AsCon(#getinstances() ~= #game:GetDescendants(), "getinstances", "Invalid count. `getinstances` should not be `game:GetDescendants()`");
	end);
	if not a then
		AsCon(4 < 3, "getinstances", "Returned an unexpected error (usually means the function is not implemented correctly) " .. tostring(b));
	end
	local a, b = pcall(function()
		getnilinstances();
		local foundParented = false;
		for _, instance in pairs(getnilinstances()) do
			if (instance.Parent ~= nil) then
				foundParented = true;
			end
		end
		AsCon(not foundParented, "getnilinstances", "Fetched a non-nil instance");
		Instance.new("Part").Name = ",";
		local foundNew = false;
		for _, instance in pairs(getnilinstances()) do
			if (instance.Name == ",") then
				foundNew = true;
			end
		end
		AsCon(foundNew, "getnilinstances", "Couldn't fetch a nil instance");
	end);
	if not a then
		AsCon(4 < 3, "getnilinstances", "Returned an unexpected error (usually means the function is not implemented correctly) " .. tostring(b));
	end
	local a, b = pcall(function()
		local part = Instance.new("Part");
		AsCon(isscriptable(part, "Name") == true, "isscriptable", "Did not return true for a normal property (Name)");
		local fire = Instance.new("Fire");
		AsCon(isscriptable(fire, "size_xml") == false, "isscriptable", "Did not return false for a non-scriptable property (size_xml)");
		AsCon(isscriptable(fire, "Size") == true, "isscriptable", "Did not return true for a scriptable property (Size)");
		local editableImage = createEditableImage();
		if editableImage then
			AsCon(isscriptable(editableImage, "Size") == true, "isscriptable", "returned false for Size on an EditableImage");
		end
		if (isscriptable(part, "ThisPropertyDoesNotExist") == false) then
			warn("isscriptable returned false for a property that doesn't exist, this may be unfavorable behavior");
		end
		if (isscriptable(fire, "Shape") == false) then
			warn("isscriptable returned false for a property from another class, this may be unfavorable behavior");
		end
		AsCon(isscriptable(part, "ThisPropertyDoesNotExist") ~= true, "isscriptable", "Returned true for a property that doesn't exist");
		AsCon(isscriptable(fire, "Shape") ~= true, "isscriptable", "Returned true for a property from another class");
	end);
	if not a then
		AsCon(4 < 3, "isscriptable", "Returned an unexpected error (usually means the function is not implemented correctly) " .. tostring(b));
	end
	local a, b = pcall(function()
		requiresPassed("isscriptable", "setscriptable");
		local part = Instance.new("Part");
		local wasScriptable = setscriptable(part, "formFactorRaw", true);
		AsCon(wasScriptable == false, "setscriptable", "Didn't return the old state (expected false)");
		AsCon(isscriptable(part, "formFactorRaw") == true, "setscriptable", "Didn't make the property scriptable");
		local readOk = pcall(function()
			return part.formFactorRaw;
		end);
		AsCon(readOk, "setscriptable", "reading the property errored after enabling it");
		local disableState = setscriptable(part, "formFactorRaw", false);
		AsCon(disableState == true, "setscriptable", "didn't return the old state when disabling it");
		local readHiddenOk = pcall(function()
			return part.formFactorRaw;
		end);
		AsCon(not readHiddenOk, "setscriptable", "The property was still readable after disabling it");
		local otherPart = Instance.new("Part");
		AsCon(isscriptable(otherPart, "formFactorRaw") == false, "setscriptable", "Changed another instance too");
		local editableImage = createEditableImage();
		if editableImage then
			pcall(setscriptable, editableImage, "IsReplicatedCopy", true);
			local imageReadOk = pcall(function()
				return editableImage.IsReplicatedCopy;
			end);
			AsCon(imageReadOk, "setscriptable", "reading IsReplicatedCopy on an EditableImage errored after enabling it");
			pcall(setscriptable, editableImage, "IsReplicatedCopy", false);
		end
	end);
	if not a then
		AsCon(4 < 3, "setscriptable", "Returned an unexpected error (usually means the function is not implemented correctly) " .. tostring(b));
	end
	pcall(function()
		local metatable = {__metatable="Locked!"};
		local object = setmetatable({}, metatable);
		AsCon(getrawmetatable(object) == metatable, "getrawmetatable", "Couldn't get the metatable");
		local obj = setmetatable({}, {__index=newcclosure(function()
			return false;
		end),__metatable="Locked!"});
		local hook = hookmetamethod(obj, "__index", function()
			return "MAFUTINCUR";
		end);
		AsCon(obj.EuSuntProstCaTineTuNu_TiDaiSeama == "MAFUTINCUR", "hookmetamethod", "Couldn't hook the metamethod");
		AsCon(hook() == false, "hookmetamethod", "Couldn't return the original function value");
		if (results['hookmetamethod'] == false) then
			AsCon(4 < 3, "getnamecallmethod", "Can't verify due to 'hookmetamethod' not working");
		end
		local a;
		local b;
		b = hookmetamethod(game, "__namecall", function(...)
			if not a then
				a = getnamecallmethod();
			end
			return b(...);
		end);
		game:GetService("Lighting");
		AsCon(a == "GetService", "getnamecallmethod", "Couldn't get the namecallmethod");
	end);
	pcall(function()
		local hi = {a=2};
		table.freeze(hi);
		AsCon(isreadonly(hi), "isreadonly", "Couldn't determine if the table is read-only");
	end);
	pcall(function()
		local a = setmetatable({}, {__index=function()
			return false;
		end,__metatable="Locked!"});
		local b = setrawmetatable(a, {__index=function()
			return "drffgd";
		end});
		if not b then
			AsCon(4 < 3, "setrawmetatable", "Executor doesn't support setrawmetatable");
		end
		AsCon(a, "setrawmetatable", "Couldn't return the original object");
		AsCon(a.VINDINPARTEARADIOACTIVAARAIULUI == "drffgd", "setrawmetatable", "Failed to change the metatable return value");
	end);
	pcall(function()
		if (setreadonly == nil) then
		else
			local a = {mata="tactu"};
			table.freeze(a);
			setreadonly(a, false);
			local c, d = pcall(function()
				a.mata = "INCEST";
			end);
			if not c then
				AsCon(4 < 3, "setreadonly", "Couldn't modify the read-only table and modify the value");
			else
				AsCon(a.mata == "INCEST", "setreadonly", "Did not allow the table to be modified");
			end
		end
	end);
	pcall(function()
		if getthreadidentity then
			AsCon(type(getthreadidentity()) == "number", "getthreadidentity", "Did not return a number");
		end
	end);
	pcall(function()
		if setthreadidentity then
			local originalIdentity = getthreadidentity and getthreadidentity() or 8;
			local identityOk, identityError = pcall(function()
				-- Round trip first.
				setthreadidentity(8);
				AsCon(getthreadidentity and (getthreadidentity() == 8), "setthreadidentity", "identity did not round trip to 8 (got " .. tostring(getthreadidentity and getthreadidentity()) .. ")");
				setthreadidentity(2);
				AsCon(getthreadidentity and (getthreadidentity() == 2), "setthreadidentity", "identity did not round trip to 2 (got " .. tostring(getthreadidentity and getthreadidentity()) .. ")");
				-- Identity 0.
				local lowSuccess, lowResult = pcall(function()
					setthreadidentity(0);
					return game.DataCost;
				end);
				AsCon(typeof(lowResult) ~= "Instance", "setthreadidentity", "Should also set capabilities according to the identity[1] (game.DataCost returned an Instance at identity 0)");
				AsCon(not (lowSuccess and string.find(tostring(lowResult), "lacking capability")), "setthreadidentity", "Couldn't set the identity to verify capability[1] (still 'lacking capability' at identity 0)");
				-- Identity 6.
				local midSuccess, midResult = pcall(function()
					setthreadidentity(6);
					return Instance.new("Player");
				end);
				AsCon(typeof(midResult) ~= "Instance", "setthreadidentity", "Should also set capabilities according to the identity[2] (made a Player at identity 6)");
				AsCon(not (midSuccess and string.find(tostring(midResult), "lacking capability")), "setthreadidentity", "Couldn't set the identity to verify capability[2] (still 'lacking capability' at identity 6)");
				-- Identity 8.
				local highSuccess, highResult = pcall(function()
					setthreadidentity(8);
					return Instance.new("Player");
				end);
				AsCon(highSuccess, "setthreadidentity", "Couldn't set the identity to verify capability[3] (making a Player at identity 8 errored: " .. tostring(highResult) .. ")");
				AsCon((not highSuccess) or (typeof(highResult) ~= "Instance") or (highResult.ClassName == "Player"), "setthreadidentity", "Couldn't set the identity to verify capability[4]");
				-- Identity 2 can't write a protected property.
				setthreadidentity(2);
				task.wait();
				AsCon(not pcall(function()
					game:GetService("Players").LocalPlayer.GameplayPaused = false;
				end), "setthreadidentity", "Couldn't set the identity to verify capability[5] (could write GameplayPaused at identity 2)");
			end);
			pcall(setthreadidentity, originalIdentity);
			if not identityOk then
				AsCon(4 < 3, "setthreadidentity", "Errored: " .. tostring(identityError));
			end
		end
	end);
	pcall(function()
		local drawing = Drawing.new("Square");
		drawing.Visible = true;
		local canDestroy = pcall(function()
			drawing:Destroy();
		end);
		AsCon(canDestroy, "Drawing.new", "destroy threw an error");
		AsCon(Drawing.Fonts.UI == 0, "Drawing.Fonts", "Did not return the correct id for UI");
		AsCon(Drawing.Fonts.System == 1, "Drawing.Fonts", "Did not return the correct id for System");
		AsCon(Drawing.Fonts.Plex == 2, "Drawing.Fonts", "Did not return the correct id for Plex");
		AsCon(Drawing.Fonts.Monospace == 3, "Drawing.Fonts", "Did not return the correct id for Monospace");
		local drawing = Drawing.new("Image");
		drawing.Visible = true;
		AsCon(isrenderobj(drawing) == true, "isrenderobj", "Did not return true for an Image");
		AsCon(isrenderobj(newproxy()) == false, "isrenderobj", "Did not return false for a blank table");
		local drawing = Drawing.new("Image");
		drawing.Visible = true;
		AsCon(type(getrenderproperty(drawing, "Visible")) == "boolean", "getrenderproperty", "Did not return a boolean value for Image.Visible");
		local success, result = pcall(function()
			return getrenderproperty(drawing, "Color");
		end);
		if (not success or not result) then
			AsCon(4 < 3, "getrenderproperty", "Color is not supported");
		end
		local drawing = Drawing.new("Square");
		drawing.Visible = true;
		setrenderproperty(drawing, "Visible", false);
		AsCon(drawing.Visible == false, "setrenderproperty", "Couldn't set property's value to false");
	end);
	local actual;
	local a, b = pcall(function()
		cleardrawcache();
	end);
	AsCon(a == true, "cleardrawcache", "Function returned nil");
	pcall(function()
		local anm = game:GetService("Players").LocalPlayer.Character.Animate;
		local bytecode = getscriptbytecode(anm);
		AsCon(type(bytecode) == "string", "getscriptbytecode", "Couldn't fetch the script's bytecode");
	end);
	print("❗ Starting basic loadstring testing...");
	local animate = game:GetService("Players").LocalPlayer.Character.Animate;
	local a, b = pcall(function()
		if results['getscriptbytecode'] then
			local bytecode = getscriptbytecode(animate);
			local func = loadstring(bytecode);
			AsCon(type(func) ~= "function", "loadstring", "Luau bytecode should not be loadable!");
		else
			print("getscriptbytecode is nil, so this function may not be stable");
		end
	end);
	if not a then
		print(b);
		AsCon(4 < 3, "loadstring", "Failed to test basic loadstring");
	end
	local success, err = pcall(function()
		AsCon(loadstring("return ... + 1")(1) == 2, "loadstring", "Failed to do simple math");
		AsCon(type(select(2, loadstring("f"))) == "string", "loadstring", "Loadstring did not return anything for a compiler error");
	end);
	if not success then
		AsCon(4 < 3, "loadstring", "loadstring support is broken (💀💀😭)");
	end
	if (results['loadstring'] == false) then
		AsCon(4 < 3, "loadstring[basic]", "Basic loadstring test failed");
	end
	getgenv().lol = false;
	print("❗ Finished basic loadstring testing");
	print("❗ Starting simple loadstring URL testing...");
	local url = "https://raw.githubusercontent.com/HummingBird8/HummingRn/main/testloadstring";
	local url2 = "http://setup.roblox.com/version-d0e8cfcd943d4ae2-API-Dump.json";
	local function checkSimpleUrl()
		local startTime = tick();
		local response, results;
		task.spawn(function()
			response, results = pcall(function()
				return loadstring(game:HttpGet(url))();
			end);
		end);
		repeat
			task.wait();
		until (response ~= nil) or ((tick() - startTime) > 6) 
		if (response and (results == "CAND_MA_IA_FLAMA")) then
			print("✅ Passed the simple loadstring test. Short obfuscated scripts can be executed.");
			getgenv().lol = true;
		else
			AsCon(4 < 3, "loadstring", "Unexpected error: " .. tostring(result));
		end
	end
	checkSimpleUrl();
	if not getgenv().lol then
		AsCon(4 < 3, "loadstring", "Request timed out (6 seconds). loadstring may not work on large data.");
	end
	if (results['loadstring'] == false) then
		AsCon(4 < 3, "loadstring[simple]", "Failed the simple loadstring test");
	end
	print("❗ Finished simple loadstring URL testing");
	print("❗ Starting complicated loadstring URL testing...");
	local function checkComplicatedUrl()
		local startTime = tick();
		local response, result;
		task.spawn(function()
			response, result = pcall(function()
				return game:HttpGet(url2);
			end);
		end);
		local startTime = tick();
		repeat
			task.wait();
		until (response ~= nil) or ((tick() - startTime) > 11) 
		if (response == nil) then
			AsCon(4 < 3, "loadstring", "Request timed out (8 seconds). loadstring may not work on very large data.");
		end
		local decoded;
		local success, err = pcall(function()
			decoded = game:GetService("HttpService"):JSONDecode(result);
		end);
		if (type(decoded) == "table") then
			getgenv().lol = true;
		else
			AsCon(4 < 3, "loadstring", "Failed to decode JSON from the complicated URL");
		end
	end
	startTime = tick();
	checkComplicatedUrl();
	if (results['loadstring'] == false) then
		AsCon(4 < 3, "loadstring[complicated]", "Failed the complicated loadstring test");
	end
	print("❗ Finished complicated loadstring URL testing");
	local sookches, rolol = pcall(function()
		local types = {Send="function",Close="function",OnMessage={"table","userdata"},OnClose={"table","userdata"}};
		getgenv().ws = "";
		local a, b = pcall(function()
			ws = WebSocket.connect("ws://echo.websocket.events");
		end);
		if (not a and (b ~= true)) then
			AsCon(4 < 3, "WebSocket.connect", b);
		elseif (getgenv().ws ~= "") then
			ws = WebSocket.connect("ws://echo.websocket.events");
		end
		AsCon((type(ws) == "table") or (type(ws) == "userdata"), "WebSocket.connect", "Didn't detect a table or userdata");
		for k, v in pairs(types) do
			if (type(v) == "table") then
				AsCon(table.find(v, type(ws[k])), "WebSocket.connect", "Did not return a " .. table.concat(v, ", ") .. " for " .. k .. " (a " .. type(ws[k]) .. ")");
			else
				AsCon(type(ws[k]) == v, "WebSocket.connect", "Did not return a " .. v .. " for " .. k .. " (a " .. type(ws[k]) .. ")");
			end
		end
		ws:Close();
		getgenv().ws = "";
	end);
	if not sookches then
		AsCon(4 < 3, "WebSocket.connect", rolol);
	end
	pcall(function()
		local n, v = identifyexecutor();
		AsCon(type(n) == "string", "identifyexecutor", "Didn't return the name as a string");
	end);
	-- Shared fixture for the Actor tests: an Actor with a running Script.
	local function getActorFixture()
		if not getactors then
			return nil;
		end
		local actors = getactors();
		for _, actor in pairs(actors) do
			return actor;
		end
		local actor = Instance.new("Actor");
		local actorScript = Instance.new("Script");
		actorScript.Name = "actor_fixture";
		pcall(function()
			actorScript.Source = "task.wait(999999)";
		end);
		actorScript.Parent = actor;
		actor.Parent = workspace;
		for _ = 1, 50 do
			task.wait(0.1);
			for _, runningActor in pairs(getactors()) do
				return runningActor;
			end
		end
		return nil;
	end
	pcall(function()
		if zstdcompress then
			local data = "Hello, zstd! \0\1\2" .. string.rep("abc", 200);
			local compressed = zstdcompress(data);
			AsCon(type(compressed) == "string", "zstdcompress", "Didn't return a string");
			AsCon(#compressed > 0, "zstdcompress", "Returned an empty string");
			if zstddecompress then
				AsCon(zstddecompress(compressed) == data, "zstdcompress", "Roundtrip returned different data");
				local large = string.rep("The quick brown fox jumps over the lazy dog. ", 2048);
				local level1 = zstdcompress(large, 1);
				local level22 = zstdcompress(large, 22);
				AsCon(zstddecompress(level1) == large, "zstdcompress", "Failed to roundtrip level 1");
				AsCon(zstddecompress(level22) == large, "zstdcompress", "Failed to roundtrip level 22");
				AsCon(#level22 <= #level1, "zstdcompress", "Level 22 output should not be larger than level 1");
			end
		end
	end);
	pcall(function()
		if zstddecompress then
			AsCon(zstddecompress(zstdcompress("")) == "", "zstddecompress", "Failed to roundtrip an empty string");
			local binary = "";
			for byte = 0, 255 do
				binary ..= string.char(byte);
			end
			binary = string.rep(binary, 10);
			AsCon(zstddecompress(zstdcompress(binary)) == binary, "zstddecompress", "Failed to roundtrip binary data with null bytes");
			local invalidOk, invalidResult = pcall(zstddecompress, "this is not a zstd frame");
			AsCon((not invalidOk) or (invalidResult == nil), "zstddecompress", "Returned data for something that isn't zstd");
			local frame = zstdcompress(string.rep("x", 5000));
			local cutOk, cutResult = pcall(zstddecompress, frame:sub(1, #frame - 8));
			AsCon((not cutOk) or (cutResult == nil), "zstddecompress", "Returned data for a cut-off frame");
		end
	end);
	pcall(function()
		if setnamecallmethod then
			if (hookmetamethod and getnamecallmethod) then
				local original;
				local observed = {};
				original = hookmetamethod(game, "__namecall", function(self, ...)
					local method = getnamecallmethod();
					observed.before = method;
					setnamecallmethod("CustomMethodName");
					observed.changed = getnamecallmethod();
					setnamecallmethod(method);
					observed.restored = getnamecallmethod();
					return original(self, ...);
				end);
				game:GetService("Players");
				hookmetamethod(game, "__namecall", original);
				AsCon(observed.changed == "CustomMethodName", "setnamecallmethod", "Didn't change what getnamecallmethod returns");
				AsCon(observed.restored == observed.before, "setnamecallmethod", "Didn't restore the method name");
			end
		end
	end);
	pcall(function()
		if create_comm_channel then
			local id, channel = create_comm_channel();
			AsCon(id ~= nil, "create_comm_channel", "Didn't return an id");
			AsCon((type(channel) == "table") or (type(channel) == "userdata") or (typeof(channel) == "Instance"), "create_comm_channel", "Didn't return a channel");
			AsCon(channel.Event ~= nil, "create_comm_channel", "The channel has no Event");
			AsCon(channel.Fire ~= nil, "create_comm_channel", "The channel has no Fire method");
			if get_comm_channel then
				AsCon(get_comm_channel(id) == channel, "create_comm_channel", "get_comm_channel didn't return the same channel");
			end
			local received = {};
			channel.Event:Connect(function(...)
				table.insert(received, table.pack(...));
			end);
			channel:Fire("hello", nil, 42);
			local attempts = 0;
			repeat
				task.wait();
				attempts += 1;
			until (received[1] ~= nil) or (attempts >= 50);
			AsCon(received[1] and received[1][1] == "hello", "create_comm_channel", "Failed to send a value through the channel");
			AsCon(received[1] and received[1].n == 3 and received[1][2] == nil and received[1][3] == 42, "create_comm_channel", "Didn't send every value, nils included");
		end
	end);
	pcall(function()
		if getactors then
			local actors = getactors();
			AsCon(type(actors) == "table", "getactors", "Didn't return a table");
			for _, actor in pairs(actors) do
				AsCon(typeof(actor) == "Instance" and actor:IsA("Actor"), "getactors", "Returned something that isn't an Actor");
			end
		end
	end);
	pcall(function()
		if (run_on_actor and getactors and create_comm_channel and get_comm_channel) then
			local actor = getActorFixture();
			AsCon(actor ~= nil, "run_on_actor", "No Actor is running in this game");
			if actor then
				local id, channel = create_comm_channel();
				local received = {};
				channel.Event:Connect(function(...)
					table.insert(received, table.pack(...));
				end);
				local ok, err = pcall(run_on_actor, actor, [[
					local id, sent = ...;
					local channel = get_comm_channel(id);
					channel:Fire("checkcaller", checkcaller());
					channel:Fire("value", sent);
					local function target()
						return "original";
					end
					local original = hookfunction(target, function()
						return "hooked";
					end);
					local hookedResult = target();
					hookfunction(target, original);
					channel:Fire("hook", hookedResult);
				]], id, Vector3.new(1, 2, 3));
				AsCon(ok, "run_on_actor", "Failed to run code on the actor (" .. tostring(err) .. ")");
				local function findReceived(tag)
					for _, packed in received do
						if (packed[1] == tag) then
							return packed;
						end
					end
					return nil;
				end
				local attempts = 0;
				repeat
					task.wait();
					attempts += 1;
				until (findReceived("hook") ~= nil) or (attempts >= 50);
				local callerMessage = findReceived("checkcaller");
				AsCon(callerMessage and (callerMessage[2] == true), "run_on_actor", "checkcaller didn't return true inside the actor");
				local valueMessage = findReceived("value");
				AsCon(valueMessage and (valueMessage[2] == Vector3.new(1, 2, 3)), "run_on_actor", "Didn't pass the extra arguments through");
				local hookMessage = findReceived("hook");
				AsCon(hookMessage and (hookMessage[2] == "hooked"), "run_on_actor", "Hooking and restoring inside the actor didn't work");
			end
		end
	end);
	pcall(function()
		if (get_comm_channel and create_comm_channel and getactors and run_on_actor) then
			requiresPassed("create_comm_channel", "get_comm_channel");
			requiresPassed("run_on_actor", "get_comm_channel");
			local Id, Channel = create_comm_channel();
			AsCon(get_comm_channel(Id) == Channel, "get_comm_channel", "Didn't return the channel made by create_comm_channel");
			local delivered = false;
			Channel.Event:Connect(function(Message)
				delivered = (Message == "loaded");
				error("sUNC");
			end);
			local actor = getActorFixture();
			if actor then
				pcall(run_on_actor, actor, [[
					local Id = ...
					get_comm_channel(Id):Fire("loaded")
				]], Id);
				local attempts = 0;
				repeat
					task.wait();
					attempts += 1;
				until delivered or (attempts >= 50);
				AsCon(delivered, "get_comm_channel", "The actor couldn't reach the channel made outside of it");
			else
				AsCon(4 < 3, "get_comm_channel", "No Actor is running in this game");
			end
		end
	end);
	pcall(function()
		if setfpscap then
			local originalCap = getfpscap and getfpscap();
			setfpscap(120);
			if getfpscap then
				AsCon(getfpscap() == 120, "getfpscap", "Didn't return the cap that was set");
			end
			local negativeOk = pcall(setfpscap, -1);
			if getfpscap then
				AsCon((not negativeOk) or (getfpscap() >= 0), "setfpscap", "Accepted a negative cap");
			else
				AsCon(not negativeOk, "setfpscap", "Accepted a negative cap");
			end
			setfpscap(0);
			if getfpscap then
				local uncapped = getfpscap();
				AsCon((uncapped == 0) or (uncapped >= 240), "getfpscap", "After removing the cap it returned " .. tostring(uncapped));
			end
			if originalCap then
				setfpscap(originalCap);
			end
		end
	end);
	pcall(function()
		if decompile then
			local animate = game:GetService("Players").LocalPlayer.Character.Animate;
			local source = decompile(animate);
			AsCon(type(source) == "string", "decompile", "Didn't return a string");
			AsCon(#source > 0, "decompile", "Returned an empty string");
			AsCon(loadstring(source) ~= nil, "decompile", "Decompiled source failed to compile");
			AsCon(string.find(source, "playAnimation", 1, true) ~= nil, "decompile", "Lost a method name from the script");
			local playerScripts = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerScripts");
			local playerModule = playerScripts and playerScripts:FindFirstChild("PlayerModule");
			if playerModule then
				local moduleSource = decompile(playerModule);
				AsCon(moduleSource ~= source, "decompile", "Returned the same output for different scripts");
				AsCon(loadstring(moduleSource) ~= nil, "decompile", "Decompiled module source failed to compile");
			end
		end
	end);
	pcall(function()
		if getscriptfromthread then
			AsCon(getscriptfromthread(coroutine.running()) == nil, "getscriptfromthread", "Should return nil for an executor thread");
			local newThread = coroutine.create(function() end);
			AsCon(getscriptfromthread(newThread) == nil, "getscriptfromthread", "Should return nil for a new coroutine");
			if getreg then
				local foundScriptThread = false;
				for _, value in pairs(getreg()) do
					if (type(value) == "thread") then
						local script = getscriptfromthread(value);
						if (typeof(script) == "Instance") and script:IsA("LuaSourceContainer") then
							foundScriptThread = true;
							break;
						end
					end
				end
				AsCon(foundScriptThread, "getscriptfromthread", "Couldn't find a game script thread in the registry");
			end
		end
	end);
	pcall(function()
		if cansignalreplicate then
			AsCon(cansignalreplicate(Instance.new("ClickDetector").MouseActionReplicated) == true, "cansignalreplicate", "Should return true for ClickDetector.MouseActionReplicated");
			AsCon(cansignalreplicate(Instance.new("Part").Touched) == false, "cansignalreplicate", "Should return false for Part.Touched");
			AsCon(cansignalreplicate(Instance.new("BindableEvent").Event) == false, "cansignalreplicate", "Should return false for a BindableEvent");
		end
	end);
	pcall(function()
		if getsignalwhitelist then
			local whitelist = getsignalwhitelist();
			AsCon(type(whitelist) == "table", "getsignalwhitelist", "Didn't return a table");
			local whitelistCount = 0;
			local hasClickDetector = false;
			local entriesValid = true;
			for _, entry in pairs(whitelist) do
				whitelistCount += 1;
				if (type(entry) ~= "table") or (type(entry.Event) ~= "string") or (type(entry.Parent) ~= "string") then
					entriesValid = false;
				end
				if (entry.Parent == "ClickDetector") and (entry.Event == "MouseActionReplicated") then
					hasClickDetector = true;
				end
			end
			AsCon(whitelistCount > 0, "getsignalwhitelist", "Returned an empty list");
			AsCon(entriesValid, "getsignalwhitelist", "Every entry should have a string Event and Parent");
			AsCon(hasClickDetector, "getsignalwhitelist", "Didn't include ClickDetector.MouseActionReplicated");
		end
	end);
	pcall(function()
		if getsignalarguments then
			local arguments = getsignalarguments(game.Players.PlayerAdded);
			AsCon(type(arguments) == "table", "getsignalarguments", "Didn't return a table");
			AsCon(arguments[1] == "Instance", "getsignalarguments", "Expected 'Instance' for PlayerAdded's first argument, got " .. tostring(arguments[1]));
			AsCon(type(getsignalarguments(game:GetService("RunService").Heartbeat)) == "table", "getsignalarguments", "Didn't return a table for Heartbeat");
		end
	end);
	pcall(function()
		if getsignalargumentsinfo then
			local info = getsignalargumentsinfo(game.Players.PlayerAdded);
			AsCon(type(info) == "table", "getsignalargumentsinfo", "Didn't return a table");
			AsCon(type(info[1]) == "table", "getsignalargumentsinfo", "Didn't return a table for the first argument");
			AsCon(type(info[1].Name) == "string", "getsignalargumentsinfo", "Didn't return a Name for the first argument");
			AsCon(info[1].Type == "Instance", "getsignalargumentsinfo", "Expected 'Instance' for PlayerAdded's first argument, got " .. tostring(info[1].Type));
			if getsignalarguments then
				local arguments = getsignalarguments(game.Players.PlayerAdded);
				local matches = true;
				for index, entry in pairs(info) do
					if (entry.Type ~= arguments[index]) then
						matches = false;
					end
				end
				AsCon(matches, "getsignalargumentsinfo", "Didn't match getsignalarguments");
			end
		end
	end);
	pcall(function()
		if replicatesignal then
			local part = Instance.new("Part");
			part.Name = "replicatesignal_fixture";
			part.Anchored = true;
			part.Parent = workspace;
			local detector = Instance.new("ClickDetector");
			detector.Parent = part;
			local ok, err = pcall(replicatesignal, detector.MouseActionReplicated, game.Players.LocalPlayer, 0);
			AsCon(ok, "replicatesignal", "Failed to replicate ClickDetector.MouseActionReplicated (" .. tostring(err) .. ")");
			part:Destroy();
		end
	end);
	pcall(function()
		if getreg then
			local registry = getreg();
			AsCon(type(registry) == "table", "getreg", "Didn't return a table");
			local count = 0;
			local hasThread = false;
			for _, value in pairs(registry) do
				count += 1;
				if (type(value) == "thread") then
					hasThread = true;
				end
			end
			AsCon(count > 0, "getreg", "Returned an empty table");
			AsCon(hasThread, "getreg", "Didn't include any running threads");
		end
	end);
	pcall(function()
		if firesignal then
			local button = Instance.new("TextButton");
			local receivedFirst, receivedSecond;
			button.MouseButton1Click:Connect(function(first, second)
				receivedFirst = first;
				receivedSecond = second;
			end);
			firesignal(button.MouseButton1Click, "one", 2);
			task.wait(0.075);
			AsCon((receivedFirst == "one") and (receivedSecond == 2), "firesignal", "Couldn't fire the signal with the arguments");
			-- The connection must not run at the executor's identity.
			local executorIdentity = getthreadidentity and getthreadidentity();
			local ranIdentity;
			local part = Instance.new("Part");
			part.Parent = workspace;
			local connection = part:GetPropertyChangedSignal("Name"):Connect(function()
				if getthreadidentity then
					ranIdentity = getthreadidentity();
				end
			end);
			firesignal(part:GetPropertyChangedSignal("Name"));
			task.wait(0.075);
			connection:Disconnect();
			part:Destroy();
			if (ranIdentity ~= nil) and (executorIdentity ~= nil) then
				AsCon(ranIdentity ~= executorIdentity, "firesignal", "a game script's connection ran at the executor's identity");
			end
		end
	end);
	local function checkOffThreadHook(testName)
		local Target = math.ldexp;
		local InHookThread;
		local RootCallback;
		local OriginalThread;
		local HookThread;
		local Original;
		local OriginalResult;
		Original = oth.hook(Target, function(...)
			OriginalResult = Original(...);
			HookThread = coroutine.running();
			InHookThread = oth.is_hook_thread();
			RootCallback = oth.get_root_callback();
			OriginalThread = oth.get_original_thread();
			return "Hooked";
		end);
		local HookedResult = Target(1, 2);
		oth.unhook(Target);
		AsCon(type(Original) == "function", testName, "hook didn't return a function");
		AsCon(HookedResult == "Hooked", testName, "the hook didn't replace the function's result");
		AsCon(OriginalResult == 4, testName, "the returned original didn't run the original code");
		AsCon(Target(1, 2) == 4, testName, "the function wasn't restored after unhook");
		AsCon(InHookThread == true, testName, "is_hook_thread returned false inside the hook");
		AsCon(oth.is_hook_thread() == false, testName, "is_hook_thread returned true outside of a hook");
		AsCon(typeof(RootCallback) == "function", testName, "get_root_callback didn't return a function inside the hook");
		AsCon(OriginalThread == coroutine.running(), testName, "get_original_thread didn't return the thread that called the function");
		AsCon(HookThread ~= coroutine.running(), testName, "the hook ran on the same thread as the caller");
		AsCon(typeof(OriginalThread) == "thread", testName, "get_original_thread didn't return a thread inside the hook");
		if newcclosure then
			local WrappedTarget = newcclosure(function()
				return "Original";
			end);
			oth.hook(WrappedTarget, function()
				return "Hooked";
			end);
			local WrappedResult = WrappedTarget();
			oth.unhook(WrappedTarget);
			AsCon(WrappedResult == "Hooked", testName, "the hooked newcclosure didn't return the hook's result");
			AsCon(WrappedTarget() == "Original", testName, "the newcclosure wasn't restored after unhook");
		end
	end
	for _, testName in {"oth.hook", "oth.unhook", "oth.is_hook_thread", "oth.get_root_callback", "oth.get_original_thread"} do
		pcall(function()
			if (oth and oth.hook and oth.unhook) then
				checkOffThreadHook(testName);
			end
		end);
	end
	pcall(function()
		if gettenv then
			local CurrentEnvironment = getfenv(0);
			AsCon(gettenv() == CurrentEnvironment and gettenv(coroutine.running()) == CurrentEnvironment, "gettenv", "with no thread given, it should return the current thread's environment");
			local Thread = task.spawn(function()
				task.wait(1);
			end);
			local ThreadEnvironment = gettenv(Thread);
			task.cancel(Thread);
			AsCon(type(ThreadEnvironment) == "table", "gettenv", "didn't return a table for a thread");
			AsCon(ThreadEnvironment == CurrentEnvironment, "gettenv", "a thread started by this thread should have the same environment as it");
			local Finished = task.spawn(function() end);
			local Success, FinishedEnvironment = pcall(gettenv, Finished);
			AsCon(Success and FinishedEnvironment == CurrentEnvironment, "gettenv", "didn't keep the environment of a thread that already finished");
			if getscriptthread then
				local PlayerScripts = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerScripts");
				local GameScript;
				local GameThread;
				if PlayerScripts then
					for _, Descendant in PlayerScripts:GetDescendants() do
						if Descendant:IsA("LocalScript") then
							GameScript = Descendant;
							GameThread = getscriptthread(Descendant);
							if GameThread then
								break;
							end
						end
					end
				end
				if typeof(GameThread) == "thread" then
					local GameEnvironment = gettenv(GameThread);
					AsCon(type(GameEnvironment) == "table", "gettenv", "didn't return a table for a game script thread");
					AsCon(GameEnvironment ~= CurrentEnvironment, "gettenv", "a game script's thread gave the executor's environment instead of its own");
					AsCon(GameEnvironment.script == GameScript, "gettenv", "the environment of the game script's thread doesn't have the script as its script");
					AsCon(GameEnvironment.getgenv == nil, "gettenv", "a game script's thread environment has executor functions in it");
				end
			end
		end
	end);
	pcall(function()
		if getcallingscript then
			AsCon(getcallingscript() == nil, "getcallingscript", "Should return nil on an executor thread");
			local capturedScript;
			if (hookfunction and getconnections) then
				local connections = getconnections(game:GetService("RunService").PreRender);
				local target;
				for _, connection in pairs(connections or {}) do
					if (connection.Function ~= nil) and (connection.ForeignState == true) then
						target = connection.Function;
						break;
					end
				end
				if target then
					local original;
					original = hookfunction(target, function(...)
						if (capturedScript == nil) then
							capturedScript = getcallingscript();
						end
						return original(...);
					end);
					task.wait(0.2);
					hookfunction(target, original);
					if capturedScript ~= nil then
						AsCon(typeof(capturedScript) == "Instance" and capturedScript:IsA("LuaSourceContainer"), "getcallingscript", "Didn't return the game script inside a hook");
					end
				end
			end
		end
	end);
	pcall(function()
		if worldtoscreen then
			local camera = workspace.CurrentCamera;
			local point = camera.CFrame.Position + camera.CFrame.LookVector * 10;
			local ok, first, second, third = pcall(worldtoscreen, point);
			if not ok then
				ok, first, second, third = pcall(worldtoscreen, {point});
			end
			AsCon(ok, "worldtoscreen", "Errored: " .. tostring(first));
			if ok then
				if (type(first) == "table") then
					AsCon(first[1] ~= nil, "worldtoscreen", "No result for the probe point");
				else
					AsCon(type(first) == "number", "worldtoscreen", "Expected a number x (got " .. typeof(first) .. ")");
					AsCon((second == nil) or (type(second) == "number"), "worldtoscreen", "Expected a number y or nil (got " .. typeof(second) .. ")");
					AsCon(type(third) == "boolean", "worldtoscreen", "Expected a boolean onScreen (got " .. typeof(third) .. ")");
				end
			end
		end
	end);
	pcall(function()
		if isnetworkowner then
			local part = workspace:FindFirstChild("Baseplate");
			if not (part and part:IsA("BasePart")) then
				part = Instance.new("Part");
			end
			AsCon(type(isnetworkowner(part)) == "boolean", "isnetworkowner", "expected boolean");
		end
	end);
	pcall(function()
		if isparallel then
			AsCon(type(isparallel()) == "boolean", "isparallel", "expected boolean");
			AsCon(isparallel() == false, "isparallel", "the main thread reported parallel");
		end
	end);
	runTest("writecustomasset", function()
		if writecustomasset then
			local testImage;
			pcall(function()
				local encodingService = game:GetService("EncodingService");
				testImage = buffer.tostring(encodingService:Base64Decode(buffer.fromstring("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==")));
			end);
			local fileName = "File_" .. math.random() .. ".png";
			local assetId = writecustomasset(fileName, testImage or "sUNC");
			local exists = isfile and isfile(fileName);
			local fetchStatus;
			if testImage and assetId then
				local imageLabel = Instance.new("ImageLabel");
				imageLabel.Image = tostring(assetId);
				pcall(function()
					game:GetService("ContentProvider"):PreloadAsync({imageLabel}, function(_, status)
						fetchStatus = status;
					end);
				end);
				imageLabel:Destroy();
			end
			if delfile then
				delfile(fileName);
			end
			AsCon((not isfile) or exists, "writecustomasset", "the file wasn't written");
			AsCon(type(assetId) == "string", "writecustomasset", "Didn't return a string");
			AsCon((testImage == nil) or (fetchStatus == Enum.AssetFetchStatus.Success), "writecustomasset", "the status of loading the asset");
		end
	end);
	pcall(function()
		if getfflag then
			local ok, value = pcall(getfflag, "UNC_NonexistentFlag_Probe");
			AsCon((not ok) or (value == nil) or (value == false), "getfflag", "unknown flag returned a value (got " .. tostring(value) .. ")");
		end
	end);
	pcall(function()
		if setfflag then
			AsCon(setfflag("UNC_NonexistentFlag_Probe", "1") == false, "setfflag", "unknown flag reported as set");
		end
	end);
	runTest("runonthread", function()
		if runonthread then
			local function getRanThread(thread)
				shared.sUNCThread = nil;
				runonthread(thread, "shared.sUNCThread = coroutine.running()");
				local attempts = 0;
				repeat
					task.wait();
					attempts += 1;
				until (shared.sUNCThread ~= nil) or (attempts >= 100);
				local ranThread = shared.sUNCThread;
				shared.sUNCThread = nil;
				return ranThread;
			end
			local thread = task.spawn(function()
				task.wait(2);
			end);
			local spawnedRanThread = getRanThread(thread);
			task.cancel(thread);
			AsCon(spawnedRanThread ~= nil, "runonthread", "the code didn't run on the thread");
			AsCon(spawnedRanThread ~= coroutine.running(), "runonthread", "the code ran on the thread that called runonthread instead of the one it was given");
			local co = coroutine.create(function()
				coroutine.yield();
			end);
			coroutine.resume(co);
			local coroutineRanThread = getRanThread(co);
			coroutine.close(co);
			AsCon(coroutineRanThread ~= nil, "runonthread", "the code didn't run on a thread made with coroutine.create");
			AsCon(coroutineRanThread ~= coroutine.running(), "runonthread", "the code ran on the thread that called runonthread instead of the coroutine.create thread it was given");
			shared.sUNCThread = nil;
		end
	end);
	pcall(function()
		if newlclosure then
			local closure = newlclosure(print);
			AsCon(type(closure) == "function", "newlclosure", "Didn't return a function");
			AsCon(islclosure(closure), "newlclosure", "Didn't return a Lua closure");
		end
	end);
	pcall(function()
		if (renamefile and writefile and isfile and readfile and delfile) then
			local oldName = "unc_rename_probe.txt";
			local newName = "unc_rename_probe_moved.txt";
			writefile(oldName, "rename probe");
			if isfile(newName) then
				delfile(newName);
			end
			renamefile(oldName, newName);
			AsCon(not isfile(oldName), "renamefile", "The old file still exists");
			AsCon(isfile(newName), "renamefile", "The renamed file doesn't exist");
			AsCon(readfile(newName) == "rename probe", "renamefile", "The contents changed");
			delfile(newName);
		end
	end);
	runTest("writefileasync", function()
		if (writefileasync and readfile) then
			local function callAsync(fn, ...)
				local packed;
				local thread = task.spawn(function(...)
					packed = table.pack(pcall(fn, ...));
				end, ...);
				local attempts = 0;
				repeat
					task.wait();
					attempts += 1;
				until (packed ~= nil) or (attempts >= 500);
				if not packed then
					error("it never finished");
				end
				if not packed[1] then
					error(packed[2], 0);
				end
				return table.unpack(packed, 2, packed.n);
			end
			local fileName = "File_" .. math.random() .. ".txt";
			local text = tostring(math.random());
			callAsync(writefileasync, fileName, text);
			local attempts = 0;
			repeat
				task.wait();
				attempts += 1;
			until (pcall(readfile, fileName) and (readfile(fileName) == text)) or (attempts >= 100);
			AsCon(readfile(fileName) == text, "writefileasync", "the text wasn't written to the file within 2 seconds");
			if delfile then
				delfile(fileName);
			end
		end
	end);
	runTest("readfileasync", function()
		if (readfileasync and writefile and delfile) then
			local fileName = "unc_async_probe.txt";
			writefile(fileName, "async");
			AsCon(readfileasync(fileName) == "async", "readfileasync", "Async read mismatch");
			delfile(fileName);
		end
	end);
	pcall(function()
		if (loadfileasync and writefile and delfile) then
			local fileName = "unc_loadfileasync_probe.lua";
			writefile(fileName, "return 7");
			local fn = loadfileasync(fileName);
			delfile(fileName);
			AsCon(type(fn) == "function", "loadfileasync", "Didn't return a function");
			if fn then
				AsCon(fn() == 7, "loadfileasync", "Returned the wrong value");
			end
		end
	end);
	runTest("hooksignal", function()
		if hooksignal then
			local numberValue = Instance.new("NumberValue");
			local siblingValue = Instance.new("NumberValue");
			local allowedValue = Instance.new("NumberValue");
			local firedCount = 0;
			local siblingCount = 0;
			local allowedCount = 0;
			local hookArgument;
			local hookValue;
			local function onChanged()
				firedCount += 1;
			end
			numberValue.Changed:Connect(onChanged);
			siblingValue.Changed:Connect(function()
				siblingCount += 1;
			end);
			hooksignal(numberValue.Changed, function(info, value)
				hookArgument = info;
				hookValue = value;
				return false;
			end);
			numberValue.Value = 1;
			siblingValue.Value = 1;
			task.wait();
			task.wait();
			AsCon(hookArgument ~= nil, "hooksignal", "the hook wasn't called when the signal fired");
			AsCon(firedCount == 0, "hooksignal", "returning false from the hook didn't stop the connection from firing");
			AsCon(typeof(hookArgument) == "table" and hookArgument.Function == onChanged, "hooksignal", "the Info given to the hook doesn't have the connected function");
			AsCon(hookValue == 1, "hooksignal", "the value the hook was given with the signal");
			AsCon(siblingCount == 1, "hooksignal", "the number of times a different NumberValue's Changed fired while another one was hooked");
			allowedValue.Changed:Connect(function()
				allowedCount += 1;
			end);
			hooksignal(allowedValue.Changed, function()
				return true;
			end);
			allowedValue.Value = 1;
			task.wait();
			task.wait();
			AsCon(allowedCount == 1, "hooksignal", "returning true from the hook stopped the connection from firing");
			pcall(restoresignal, numberValue.Changed);
			pcall(restoresignal, allowedValue.Changed);
			numberValue:Destroy();
			siblingValue:Destroy();
			allowedValue:Destroy();
		end
	end);
	runTest("issignalhooked", function()
		if (issignalhooked and hooksignal and restoresignal) then
			local numberValue = Instance.new("NumberValue");
			numberValue.Changed:Connect(function() end);
			AsCon(issignalhooked(numberValue.Changed) == false, "issignalhooked", "should return false before the signal is hooked");
			hooksignal(numberValue.Changed, function() end);
			AsCon(issignalhooked(numberValue.Changed) == true, "issignalhooked", "should return true after the signal is hooked");
			restoresignal(numberValue.Changed);
			AsCon(issignalhooked(numberValue.Changed) == false, "issignalhooked", "should return false after the signal is restored");
			numberValue:Destroy();
		end
	end);
	runTest("restoresignal", function()
		if (restoresignal and hooksignal) then
			local numberValue = Instance.new("NumberValue");
			local firedCount = 0;
			local hookCount = 0;
			numberValue.Changed:Connect(function()
				firedCount += 1;
			end);
			hooksignal(numberValue.Changed, function()
				hookCount += 1;
			end);
			numberValue.Value = 1;
			task.wait();
			task.wait();
			AsCon(hookCount == 1, "restoresignal", "hooksignal didn't hook the signal, can't continue the test");
			restoresignal(numberValue.Changed);
			local firedBefore = firedCount;
			numberValue.Value = 2;
			task.wait();
			task.wait();
			AsCon(hookCount == 1, "restoresignal", "the hook was still called after restoresignal");
			AsCon(firedCount == (firedBefore + 1), "restoresignal", "the connection didn't fire after restoresignal");
			if issignalhooked then
				AsCon(issignalhooked(numberValue.Changed) == false, "restoresignal", "issignalhooked still returned true after restoresignal");
			end
			numberValue:Destroy();
		end
	end);
	pcall(function()
		if getmenv then
			local playerScripts = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerScripts");
			local playerModule = playerScripts and playerScripts:FindFirstChild("PlayerModule");
			local cameraWrapper = playerModule and playerModule:FindFirstChild("CommonUtils") and playerModule.CommonUtils:FindFirstChild("CameraWrapper");
			if cameraWrapper then
				local getCamera = require(cameraWrapper).getCamera;
				local env = getmenv(cameraWrapper);
				AsCon(type(env) == "table", "getmenv", "Didn't return a table");
				AsCon(env.script == cameraWrapper, "getmenv", ".script doesn't point to the module");
				AsCon(env == getfenv(getCamera), "getmenv", "Didn't return the environment that the module's functions use");
			end
		end
	end);
	pcall(function()
		if saveinstance then
			local predictedMegabytes = #game:GetDescendants() * 10 / 1e6;
			if (predictedMegabytes > 10) then
				warn("saveinstance: the saved place would be about " .. math.floor(predictedMegabytes) .. " MB, which is too large to test quickly");
			else
				local folder = Instance.new("Folder");
				local folderName = "sUNCSaved" .. math.random(1, 1e9);
				local part = Instance.new("Part");
				local position = Vector3.new(math.random(1000, 9999), math.random(1000, 9999), math.random(1000, 9999));
				part.Anchored = true;
				part.Position = position;
				part.Parent = folder;
				folder.Name = folderName;
				folder.Parent = workspace;
				local fileName = saveinstance({noscripts = true});
				folder:Destroy();
				AsCon(type(fileName) == "string", "saveinstance", "Didn't return a file name");
				if (isfile and readfile and delfile and type(fileName) == "string") then
					local exists = isfile(fileName);
					local contents = exists and readfile(fileName) or "";
					AsCon(exists, "saveinstance", "The saved file '" .. fileName .. "' doesn't exist");
					AsCon(#contents > 1000, "saveinstance", "The saved file is only " .. #contents .. " bytes, so it can't have the place in it");
					AsCon(contents:sub(1, 7) == "<roblox", "saveinstance", "The saved file doesn't start with <roblox, so it isn't a place file");
					local isBinary = contents:sub(1, 8) == "<roblox!";
					AsCon(isBinary or (contents:find('<Item class="', 1, true) ~= nil), "saveinstance", "The saved file isn't a real place file");
					AsCon(isBinary or (contents:find(folderName, 1, true) ~= nil), "saveinstance", "The folder added to workspace isn't in the saved file");
					delfile(fileName);
				end
			end
		end
	end);
	local function openConsole(testName)
		if rconsolecreate and rconsoleshow then
			rconsolecreate();
			rconsoleshow();
			AsCon((not rconsolehidden) or (rconsolehidden() == false), testName, "rconsolehidden returned true after rconsoleshow, so the console didn't open");
		end
	end
	runTest("rconsolecreate", function()
		if rconsolecreate then
			openConsole("rconsolecreate");
		end
	end);
	runTest("rconsoleprint", function()
		if rconsoleprint then
			openConsole("rconsoleprint");
			rconsoleprint("sUNC console test\n");
		end
	end);
	runTest("rconsoleinfo", function()
		if rconsoleinfo then
			openConsole("rconsoleinfo");
			rconsoleinfo("sUNC info test\n");
		end
	end);
	runTest("rconsolewarn", function()
		if rconsolewarn then
			openConsole("rconsolewarn");
			rconsolewarn("sUNC warning test\n");
		end
	end);
	runTest("rconsoleerr", function()
		if rconsoleerr then
			openConsole("rconsoleerr");
			rconsoleerr("sUNC error test\n");
		end
	end);
	runTest("rconsolesettitle", function()
		if rconsolesettitle then
			openConsole("rconsolesettitle");
			rconsolesettitle("sUNC Standard V1");
		end
	end);
	runTest("rconsoleclear", function()
		if rconsoleclear then
			openConsole("rconsoleclear");
			rconsoleclear();
		end
	end);
	runTest("rconsoledestroy", function()
		if rconsoledestroy then
			openConsole("rconsoledestroy");
			rconsoledestroy();
			AsCon((not rconsolehidden) or (rconsolehidden() == true), "rconsoledestroy", "rconsolehidden returned false after destroying the console");
			openConsole("rconsoledestroy");
		end
	end);
	pcall(function()
		local trampoline = trampoline_call or (syn and syn.trampoline_call);
		if trampoline then
			local function fromGameCode() end
			local function checkCaller()
				return debug.info(2, "n"), debug.info(2, "l");
			end
			local ok, name, line = pcall(trampoline, checkCaller, {{func = fromGameCode, currentline = 118}}, {});
			AsCon(ok, "trampolinecall", "Errored: " .. tostring(name));
			if ok then
				AsCon(name == "fromGameCode", "trampolinecall", "The fake frame's function wasn't shown (got " .. tostring(name) .. ")");
				AsCon(line == 118, "trampolinecall", "The fake frame's line wasn't shown (got " .. tostring(line) .. ")");
			end
			local multiOk, r1, r2, r3 = trampoline(function()
				return 1, nil, 3;
			end, {}, {});
			AsCon(multiOk and (r1 == 1) and (r2 == nil) and (r3 == 3), "trampolinecall", "Didn't return every result, nils included");
		end
	end);
	pcall(function()
		if getconnections then
			local event = Instance.new("BindableEvent");
			local fn = function() end;
			local conn = event.Event:Connect(fn);
			local list = getconnections(event.Event);
			local c = list[1];
			AsCon(c ~= nil, "getconnections", "No connection object");
			if c then
				if isluaconnection then
					AsCon(isluaconnection(c) == true, "isluaconnection", "Lua connection not detected");
				end
				if isconnectionenabled then
					AsCon(isconnectionenabled(c) == true, "isconnectionenabled", "Connection not enabled");
				end
				if iswaitingconnection then
					AsCon(iswaitingconnection(c) == false, "iswaitingconnection", "Connection reported waiting");
				end
				if isgamescriptconnection then
					AsCon(type(isgamescriptconnection(c)) == "boolean", "isgamescriptconnection", "expected boolean");
				end
				if getconnectionfunction then
					AsCon(getconnectionfunction(c) == fn, "getconnectionfunction", "Connection function mismatch");
				end
				if getconnectionthread then
					AsCon(typeof(getconnectionthread(c)) == "thread", "getconnectionthread", "No thread");
				end
				if setconnectionenabled then
					setconnectionenabled(c, false);
					AsCon((not isconnectionenabled) or (isconnectionenabled(c) == false), "setconnectionenabled", "Connection was not disabled");
					setconnectionenabled(c, true);
				end
			end
			conn:Disconnect();
			event:Destroy();
		end
	end);
	pcall(function()
		if (Stopwatch and Stopwatch.new) then
			local sw = Stopwatch.new();
			sw:Start();
			task.wait(0.05);
			sw:Stop();
			local elapsed = sw.ElapsedTime;
			sw:Reset();
			AsCon((elapsed.Milliseconds > 0) or (elapsed.Microseconds > 0), "Stopwatch.new", "Elapsed time is zero");
		end
	end);
	pcall(function()
		if (Timer and Timer.new) then
			local timer = Timer.new();
			AsCon(timer ~= nil, "Timer.new", "Constructor returned nil");
			timer.Interval = Duration.FromSeconds(0.05);
			timer.RepetitionCount = 1;
			local fired = 0;
			local conn = timer.OnElapsed:Connect(function()
				fired += 1;
			end);
			timer.Enabled = true;
			local deadline = os.clock() + 1;
			while (fired == 0) and (os.clock() < deadline) do
				task.wait();
			end
			timer.Enabled = false;
			conn:Disconnect();
			AsCon(fired > 0, "Timer.new", "OnElapsed never fired");
			AsCon(timer.TimeLeft ~= nil, "Timer.new", "No TimeLeft");
		end
	end);
	local function checkProtoHook(testName)
		local function outer()
			local function inner()
				return "sUNC Original";
			end
			return inner;
		end
		local ok, proto = pcall(debug.getproto, outer, 1);
		if (not ok) or (not proto) then
			return;
		end
		AsCon(isprotohooked(proto) == false, testName, "isprotohooked returned true before the proto was hooked");
		hookproto(proto, function()
			return "sUNC Hooked";
		end);
		local hookedBefore = isprotohooked(proto);
		local hookedResult = outer()();
		restoreproto(proto);
		AsCon(hookedBefore == true, testName, "isprotohooked returned false after the proto was hooked");
		AsCon(hookedResult == "sUNC Hooked", testName, "a new closure's result after hooking its proto");
		AsCon(isprotohooked(proto) == false, testName, "isprotohooked still returned true after restoreproto");
		AsCon(outer()() == "sUNC Original", testName, "a new closure's result after restoreproto");
	end
	for _, testName in {"hookproto", "isprotohooked", "restoreproto"} do
		runTest(testName, function()
			if (hookproto and isprotohooked and restoreproto and debug.getproto) then
				checkProtoHook(testName);
			end
		end);
	end
	runTest("getscriptthread", function()
		if getscriptthread then
			local starterPlayer = game:GetService("StarterPlayer");
			local animate = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Animate");
			if animate and not starterPlayer:FindFirstChild("StarterCharacter") and not starterPlayer.StarterCharacterScripts:FindFirstChild("Animate") then
				local thread = getscriptthread(animate);
				AsCon((typeof(thread) ~= "thread") or (coroutine.status(thread) ~= "dead"), "getscriptthread", "should return Animate's main thread, but it returned one that already finished");
			end
			local playerScripts = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerScripts");
			local foundThread;
			if playerScripts then
				for _, descendant in playerScripts:GetDescendants() do
					if descendant:IsA("LocalScript") then
						local ok, thread = pcall(getscriptthread, descendant);
						if ok and (typeof(thread) == "thread") then
							foundThread = thread;
							break;
						end
					end
				end
			end
			AsCon((foundThread == nil) or (typeof(foundThread) == "thread"), "getscriptthread", "getscriptthread should return a thread");
		end
	end);
	runTest("firetouchinterest", function()
		if firetouchinterest then
			local rootPart;
			local attempts = 0;
			repeat
				rootPart = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
				task.wait();
				attempts += 1;
			until rootPart or (attempts >= 200);
			if not rootPart then
				warn("firetouchinterest: your character or its HumanoidRootPart didn't load within 10 seconds");
			else
				local pad = Instance.new("Part");
				pad.Anchored = true;
				pad.CanCollide = false;
				pad.Position = rootPart.Position + Vector3.new(0, 100, 0);
				pad.Parent = workspace;
				local complete = false;
				pad.Touched:Connect(function(part)
					if rootPart == part then
						complete = true;
					end
				end);
				local ended = false;
				pad.TouchEnded:Connect(function(part)
					if rootPart == part then
						ended = true;
					end
				end);
				firetouchinterest(pad, rootPart, 0);
				local deadline = os.clock() + 5;
				while not complete and os.clock() < deadline do
					task.wait();
				end
				local touched = complete;
				local endedEarly = ended;
				firetouchinterest(pad, rootPart, 1);
				deadline = os.clock() + 5;
				while not ended and os.clock() < deadline do
					task.wait();
				end
				pad:Destroy();
				AsCon(touched, "firetouchinterest", "failed to fire the touched event within 5 seconds");
				AsCon(not endedEarly, "firetouchinterest", "firing with 0 also fired TouchEnded, it should only fire Touched");
				AsCon(ended, "firetouchinterest", "failed to fire the touch ended event within 5 seconds");
			end
		end
	end);
	runTest("require", function()
		if require then
			local playerScripts = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerScripts");
			local playerModule = playerScripts and playerScripts:FindFirstChild("PlayerModule");
			if not playerModule then
				return;
			end
			local success, result = pcall(require, playerModule);
			AsCon(success, "require", "expected success when requiring '" .. playerModule.Name .. "', got the error " .. tostring(result));
			if not success then
				return;
			end
			AsCon(type(result) == "table", "require", "Didn't return a table");
			AsCon(require(playerModule) == result, "require", "requiring the same module twice gave different results");
			local controlModule = playerModule:FindFirstChild("ControlModule");
			local original = playerModule:FindFirstChild("CommonUtils") and playerModule.CommonUtils:FindFirstChild("CameraWrapper");
			if not controlModule or not original then
				return;
			end
			AsCon(typeof(result.GetControls) == "function", "require", "the required PlayerModule doesn't have GetControls, so it isn't the real module");
			AsCon(result:GetControls() == require(controlModule), "require", "PlayerModule's GetControls didn't return the same ControlModule as requiring it");
			local clone = original:Clone();
			clone.Parent = original.Parent;
			local cloneSuccess, cloneResult = pcall(require, clone);
			local requiredAgain = cloneSuccess and require(clone);
			clone:Destroy();
			AsCon(cloneSuccess, "require", "requiring a copy of " .. original.Name .. " errored with " .. tostring(cloneResult));
			AsCon(typeof(cloneResult) == typeof(require(original)), "require", "the type of what a copy of " .. original.Name .. " returned");
			AsCon((typeof(cloneResult) ~= "table") or (cloneResult ~= require(original)), "require", "requiring a copy of a module returned the original's result instead of running the copy");
			AsCon(requiredAgain == cloneResult, "require", "requiring the same copied module twice gave different results");
			for _, className in {"Folder", "LocalScript"} do
				AsCon(not pcall(require, Instance.new(className)), "require", "should error when passing a " .. className .. " as the arg value");
			end
		end
	end);
	runTest("setstackhidden", function()
		if (setstackhidden and debug.info) then
			local function inner(mode)
				if (mode == "frames") then
					local functions = {};
					for level = 1, 6 do
						local fn = debug.info(level, "f");
						if not fn then
							break;
						end
						table.insert(functions, fn);
					end
					return functions;
				end
				if (mode == "traceback") then
					return debug.traceback();
				end
				error("sUNC", 2);
			end
			local function hiddenCaller(mode)
				return inner(mode);
			end
			AsCon(table.find(hiddenCaller("frames"), hiddenCaller) ~= nil, "setstackhidden", "the function wasn't on the stack before it was hidden");
			local tracebackHasCaller = string.find(hiddenCaller("traceback"), "hiddenCaller", 1, true) ~= nil;
			local errorHasCaller = select(2, pcall(hiddenCaller, "error")) == "sUNC";
			if tracebackHasCaller and not errorHasCaller then
				setstackhidden(hiddenCaller, true);
				AsCon(table.find(hiddenCaller("frames"), hiddenCaller) == nil, "setstackhidden", "debug.info still found the function on the stack after it was hidden");
				AsCon(string.find(hiddenCaller("traceback"), "hiddenCaller", 1, true) == nil, "setstackhidden", "debug.traceback still shows the function after it was hidden");
				AsCon(select(2, pcall(hiddenCaller, "error")) == "sUNC", "setstackhidden", "the error from a hidden function shouldn't have its location");
				setstackhidden(hiddenCaller, false);
				AsCon(table.find(hiddenCaller("frames"), hiddenCaller) ~= nil, "setstackhidden", "the function stayed hidden after setting it back to false");
			end
		end
	end);
	runTest("getfunctionbytecode", function()
		if getfunctionbytecode then
			local function first()
				return 1;
			end
			local function second()
				return "sUNCSecondFunctionConstant";
			end
			local bytecode = getfunctionbytecode(first);
			AsCon(type(bytecode) == "string", "getfunctionbytecode", "Didn't return a string");
			local secondBytecode = getfunctionbytecode(second);
			AsCon(#bytecode > 0, "getfunctionbytecode", "the bytecode is empty");
			AsCon(getfunctionbytecode(first) == bytecode, "getfunctionbytecode", "getting the same function's bytecode twice gave different results");
			AsCon(secondBytecode ~= bytecode, "getfunctionbytecode", "two different functions gave the same bytecode");
			AsCon(string.find(secondBytecode, "sUNCSecondFunctionConstant", 1, true) ~= nil, "getfunctionbytecode", "the bytecode doesn't have the function's string constant, so it isn't the function's real bytecode");
			AsCon(string.find(bytecode, "sUNCSecondFunctionConstant", 1, true) == nil, "getfunctionbytecode", "the bytecode has a string constant from a different function in it");
		end
	end);
	local sortedResults = {};
	for test, passed in pairs(results) do
		table.insert(sortedResults, {test=test,passed=passed});
	end
	table.sort(sortedResults, function(a, b)
		return a.test < b.test;
	end);
	table.foreach(cachedFuncs, warn);
	print("\n\n\n");
	for _, result in ipairs(sortedResults) do
		if result.passed then
			print("✅ " .. result.test);
		else
			local reason = failureReasons[result.test];
			if reason ~= nil then
				reason = tostring(reason):gsub("%s+", " ");
				if (#reason > 300) then
					reason = reason:sub(1, 300) .. "...";
				end
			end
			print("❌ " .. result.test .. (reason and (" - " .. reason) or ""));
		end
	end
	local totalTests = #sortedResults;
	local passedTests = 0;
	for _, result in ipairs(sortedResults) do
		if result.passed then
			passedTests = passedTests + 1;
		end
	end
	local SRATE = math.floor(((passedTests / totalTests) * 100) + 0.5);
	print("\n");
	if (game.PlaceId ~= 4483381587) then
		print("⚠ Your results may not be as accurate, I recommend joining 'a literal baseplate' ⚠");
	end
	print("\240\159\152\142 Passed the test with " .. SRATE .. "% success rate (" .. passedTests .. " out of " .. totalTests .. ")");
	print("❌ Total tests failed: " .. (totalTests - passedTests));
	print("\240\159\152\143 This test was made by senS (fuck all the inco pastes/unc fakers)");
	local a = Soap - tick();
	local next = tostring(a);
	if (next:sub(1, 1) == "-") then
		next = next:sub(2);
	end
	local next = tonumber(next);
	function truncateToOneDecimal(num)
		return math.floor(num * 10) / 10;
	end
	print("Finished the test in " .. truncateToOneDecimal(next) .. " seconds");
	print("\n");
	local function heki(next)
		if (next < 2.3) then
			return "Your executor finished the test in the best amount of time. You will probably have an amazing experience using it.";
		elseif (next < 2.9) then
			return "Your executor finished the test in a very good amount of time. You will probably have a very good experience using it.";
		elseif (next <= 6) then
			return "Your executor finished the test in a decent amount of time. You will probably have a pretty good experience using it.";
		elseif (next <= 7) then
			return "Your executor finished the test in a decent amount of time, meaning you will probably have a mediocre experience using it.";
		elseif (next <= 8) then
			return "Your executor finished the test in a less than decent amount of time, meaning you will probably have an almost okay experience using it.";
		elseif (next <= 8.5) then
			return "Your executor finished the test in a pretty high amount of time, meaning you will probably have a not so good experience using it.";
		elseif (next <= 11.5) then
			return "Your executor finished the test in a high amount of time, meaning you will probably have a bad experience using it.";
		elseif (next <= 17) then
			return "Your executor finished the test in a very long time, meaning you will probably have a very bad experience using it.";
		else
			return "Your executor is probably horrible. I recommend not using it.";
		end
	end
	print(heki(next));
end
fankshan();
