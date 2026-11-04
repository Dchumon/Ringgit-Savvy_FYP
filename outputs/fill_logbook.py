from docx import Document
from docx.shared import Pt
from copy import deepcopy
from pathlib import Path
src=Path(r'C:\Users\user\Downloads\Logbook_Capstone2.docx')
d=Document(src)
entries=[
[
'Establish the Flutter project structure and the core Malaysian household budgeting simulation.',
'I organised the app into models, game logic, screens, shared widgets and persistence services. I implemented random household income for B40, M40 and T20 using DOSM 2022 thresholds, added under-18 allowance mode, and provided monthly budget fields initialised to zero.',
'The simulation needed different income and expense rules for adult households and younger players.',
'I used separate allowance, expense and quest rules for under-18 players while retaining the household income classes for adults.',
'The documented foundation supports both household budgeting and an age-appropriate allowance experience.',
'Extend the monthly simulation with expense variation, life events and progression rules.'
],
[
'Develop monthly financial outcomes and the game progression system.',
'I added random monthly expense variation and life events. I implemented the Household Health Score, XP and levels, class promotion and demotion, and the game-over condition when the bank balance falls below RM 0. The score considers budget coverage, adherence, savings and completed quests.',
'The progression rules needed to connect financial decisions with consistent player outcomes.',
'I applied a level increase every 500 XP and class changes after three consecutive qualifying scores: at least 80 for promotion and below 35 for demotion.',
'The simulation now links monthly budgeting outcomes with clear progression and failure conditions.',
'Expand the purchasing catalogue, financed assets and automatic quest tracking.'
],
[
'Add purchasing choices, asset management and quests to deepen the simulation.',
'I implemented catalogue categories for homes, cars, groceries, transit, healthcare and services. I added home and car actions for settling financing, selling assets and ending tenancy. I connected quest tracking to budgets, catalogue views, purchases, asset actions and month-end results, and added a dynamic home icon.',
'Purchases and asset actions needed to contribute to the same quest and progression system as budgeting.',
'I connected the documented player actions to automatic quest tracking and included asset payments in the monthly financial flow.',
'The game now represents ongoing asset commitments alongside everyday household spending.',
'Integrate cloud saving and improve the presentation of monthly outcomes.'
],
[
'Add Supabase persistence and improve the game interface and feedback.',
'I implemented Supabase JSON save state and normalised monthly history, with database constraints and row-level security. I added dark mode, positive and negative month-result sounds, and game-over guidance. I documented database setup and supplying the public Supabase configuration at build time.',
'The app needed to remain playable when Supabase configuration was unavailable.',
'I retained an in-memory guest mode and used public project configuration for the client, with row-level security for stored data.',
'The documented design supports cloud-backed progress while preserving access to guest play.',
'Complete account entry options and a detailed monthly spending history screen.'
],
[
'Complete the account options and spending history updates documented on 31 October 2026.',
'I added Play as guest, Register, Log in and Continue with Google, plus account-menu exit and logout actions. I added monthly history access from the home screen and top bar, with expandable category spending, life event costs, asset payments, total spending, income, balance change and health score.',
'Guest progress is session-only; older history rows contain category spending without the newly recorded event and asset costs. Email confirmation and Google callbacks depend on provider configuration.',
'I documented these limits and authentication setup. Signed-in players use separate account saves and load history from month_history; guest history remains in memory for the session.',
'Players can now choose an account option and review a clearer breakdown of monthly financial outcomes.',
'Validate account access, save restoration and spending breakdowns across guest and signed-in sessions; review native callback requirements before adding mobile targets.'
]
]
starts=[8,31,58,85,112]
dates=['27/09/2026 - 03/10/2026','04/10/2026 - 10/10/2026','11/10/2026 - 17/10/2026','18/10/2026 - 24/10/2026','25/10/2026 - 31/10/2026']
for n,(s,values) in enumerate(zip(starts,entries)):
 d.tables[n+1].cell(0,1).paragraphs[0].runs[0].text=str(n+1)
 cell=d.tables[n+1].cell(1,1)
 cell.text=dates[n]
 for offset,text in zip([3,5,7,9,11,13],values):
  p=d.paragraphs[s+offset]
  p.text=text
  p.paragraph_format.space_after=Pt(5)
  p.paragraph_format.space_before=Pt(0)
  p.paragraph_format.line_spacing=1.0
  for r in p.runs: r.font.size=Pt(11)
# Preserve template sections, with each weekly entry beginning on a fresh page.
paras=list(d.paragraphs)
allstarts=[8,31,58,85,112,139,166]
for s in allstarts[1:]: paras[s].paragraph_format.page_break_before=True
# Remove surplus blank lines after signatures to prevent spacing from creating empty pages.
for s,end in zip(allstarts,[31,58,85,112,139,166,len(paras)]):
 for p in paras[s+19:end]:
  if not p.text and not p._p.xpath('.//w:br'):
   p._element.getparent().remove(p._element)
out=Path('outputs/Logbook_Capstone2_completed.docx')
d.save(out)
print(out.resolve())
