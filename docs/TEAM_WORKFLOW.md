# Team Git workflow

Each person works from the latest `main` in a branch named for the vulnerability or milestone. Examples: `reentrancy`, `access-control`, `tx-origin`, `signature-replay`, `front-running`, `dos`, and `scanner`.

```bash
git switch main
git pull --ff-only origin main
git switch -c <vulnerability-name>
```

Keep a branch focused on its assigned work. Push the branch and open a pull request targeting `main`; do not push feature work directly to `main`.

```bash
git add <assigned-files>
git commit -m "feat: describe the vulnerability work"
git push -u origin <vulnerability-name>
```

A vulnerability deliverable includes its vulnerable contract, exploit test, fixed contract, regression test, a test for legitimate behavior, and short audit documentation. Add an attacker contract under `src/attackers/` when needed. Run `forge build` and the relevant `forge test` commands before opening the pull request, and report the actual results.