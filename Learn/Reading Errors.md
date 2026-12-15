# Reading Errors

When something breaks, Studio usually tells you why in the **Output** window.
(Can't see it? Top menu → **View** → **Output**.)

- **Red text** = an error. Something stopped working.
- **Orange text** = a warning. Might be a problem.
- **White/blue text** = normal messages (often from `print()`).

A typical error looks like:
```
ServerScriptService.CoinSpawner:12: attempt to index nil with 'Parent'
```
- `ServerScriptService.CoinSpawner` → which script
- `12` → which line
- the rest → what went wrong ("nil" means "this thing doesn't exist")

## You don't need to understand it
Type `/fix` and describe what happened. Claude can read the Output window itself, find the problem, fix it, and log it in [[My Game/Bugs|Bugs]].

Next: [[Saving Player Data]]
