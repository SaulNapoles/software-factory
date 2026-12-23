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
v = json.loads((P / ".claude-plugin/plugin.json").read_text())["version"]
if f"**Versión:** {v}" not in (R / "README.md").read_text(): err.append(f"README.md no menciona la versión {v}")
print("\n".join(err) or f"Estructura correcta: {len(agents)} agentes, {len(skills)} skills, v{v}")
sys.exit(bool(err))
