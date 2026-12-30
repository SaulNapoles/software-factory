"""Comprueba que agentes, skills y versiones sean coherentes. Uso: python3 tests/structure.py"""
import json, pathlib, re, sys
R = pathlib.Path(__file__).resolve().parent.parent
P = R / "plugins/software-factory"
agents = {f.stem for f in (P / "agents").glob("*.md")}
skills = {d.name for d in (P / "skills").iterdir()}
err = []
for f in [*(P / "agents").glob("*.md"), *(P / "skills").glob("*/SKILL.md")]:
    t = f.read_text(); rel = f.relative_to(R)
    name = re.search(r"^name: (.+)$", t, re.M)
    want = f.stem if f.parent.name == "agents" else f.parent.name
    if not name or name[1].strip() != want: err.append(f"{rel}: name no coincide con {want}")
    for a in re.findall(r"software-factory:([a-z][a-z-]+)", t):
        if a not in agents | skills: err.append(f"{rel}: referencia rota software-factory:{a}")
    for s in re.findall(r"CLAUDE_PLUGIN_ROOT\}/([\w./-]+\.(?:md|sh))", t):
        if not (P / s).exists(): err.append(f"{rel}: no existe {s}")
    for a in re.findall(r"`([a-z]+(?:-[a-z]+)*-(?:engineer|architect|analyst|manager|writer|designer|lead|reviewer|tester))`", t):
        if a not in agents: err.append(f"{rel}: agente inexistente {a}")
# Consumo: un agente por defecto y poca carga fija por sesión.
TEAM = {"audit-project", "ship-feature", "review", "security-audit", "threat-model", "market-research", "hotfix",
        "discover", "architect", "build", "release", "estimate-proposal", "new-project"}
for s in skills:
    t = (P / f"skills/{s}/SKILL.md").read_text()
    if "disable-model-invocation: true" not in t.split("---")[1]: err.append(f"skill {s}: su descripción se carga en cada sesión")
    if s in TEAM and "One agent by default." not in t: err.append(f"skill {s}: falta la regla de un agente")
    if re.search(r"^\d+\. (In parallel|Spawn)", t, re.M): err.append(f"skill {s}: lanza agentes sin pedir permiso")
for a in agents:
    t = (P / f"agents/{a}.md").read_text(); d = re.search(r"^description: (.+)$", t, re.M)[1]
    if len(d) > 150: err.append(f"agente {a}: descripción de {len(d)} caracteres (máximo 150)")
    if re.search(r"^model: opus", t, re.M): err.append(f"agente {a}: usa Opus por defecto")
v = json.loads((P / ".claude-plugin/plugin.json").read_text())["version"]
if f"**Versión:** {v}" not in (R / "README.md").read_text(): err.append(f"README.md no menciona la versión {v}")
last = re.search(r"^## (\S+)", (R / "CHANGELOG.md").read_text(), re.M)
if not last or last[1] != v: err.append(f"CHANGELOG.md: la primera entrada no es la versión {v}")
print("\n".join(err) or f"Estructura correcta: {len(agents)} agentes, {len(skills)} skills, v{v}")
sys.exit(bool(err))
