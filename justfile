set minimum-version := "1.55.0"
set default-list := true

[positional-arguments]
[arg("force", long, value="yes", help="Replace files that exist")]
[arg("agent", long, help="A folder in agents/adapters. Use it again to add another agent")]
[script("uv", "run", "--script")]
install target force="" *agent:
    import shutil
    import sys
    from pathlib import Path

    trellis = Path(r"{{ justfile_directory() }}")
    target = Path(r"{{ invocation_directory_native() }}") / sys.argv[1]
    force = sys.argv[2] == "yes"
    agents = sys.argv[3:]

    adapters = trellis / "agents" / "adapters"
    available = sorted(folder.name for folder in adapters.iterdir() if folder.is_dir())
    for agent in agents:
        if agent not in available:
            sys.exit(f"unknown agent: {agent} (available: {', '.join(available)})")

    files = [(trellis / "agents" / "AGENTS.md.template", target / "AGENTS.md")]
    for agent in agents:
        root = adapters / agent
        files += [(file, target / file.relative_to(root)) for file in root.rglob("*") if file.is_file()]

    for source, copy in files:
        if copy.exists() and not force:
            print(f"skip   {copy} (exists)")
            continue
        copy.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, copy)
        print(f"write  {copy}")

    print("done. Replace the {{{{...}} placeholders in AGENTS.md.")
