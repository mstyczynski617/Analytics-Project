# What to do before submitting

The R analysis, nine figures, two models, live explorer and rehearsal slides are ready. The compiled review copy has 12 pages before the references and appendices. The course asks for your interpretation, a PDF compiled in Overleaf, a personal postmortem and an on-camera presentation. [Live report](https://mstyczynski617.github.io/Analytics-Project/) · [PDF draft](../report/college_earnings_draft.pdf)

## 1. Fill in the exploration record

- Open the worksheet on GitHub. Choose the pencil to edit, fill in the two blank columns on all 12 rows, then choose **Commit changes**. Use any expectations you recorded earlier. Label an expectation written after seeing the results as retrospective.
- For each finding, use the indicated CSV, give a number and its denominator where applicable, and explain what it means. Do two independent checks in a spreadsheet. In the processed data, filter to birth cohort 1980 and take the median of the visible earnings values ($36,400, 1,604 rows). Clear the filter, select all Public rows across years and repeat ($24,800, 14,006 rows). A plain MEDIAN over a filtered full column may include hidden rows. Copy the visible earnings cells to a new sheet or use a FILTER formula first.

[Exploration worksheet](eda_plan.md) · [Processed CSV](../data/processed/college_cohorts.csv) · [Output tables](../output/tables)

## 2. Finish the reports in your own words

- Read the static draft and the live page side by side. Confirm the title-page name and the wording of all three problem statements. Explain what each figure and model shows, give your recommendation for the board, and identify the limits. Write an executive summary of at most 250 words. Keep the three questions consistent in the README and both reports.
- For the central comparison, check what was matched and who is represented. The two-year public gap uses 2,422 matched college-cohorts out of 8,225. The model error and classification accuracy were measured on the fitting rows. The access-grant plan is a future proposal. It needs evidence of what receiving a grant changes for an individual student.
- Add an accurate account of your AI use and your own checks. Update the editable web text in `report/web_template.html`, then run `source("scripts/00_run_all.R")` in R from the project root and publish the rebuilt `docs/index.html` with the template. Check the final numbers against the output tables.

[Static draft](../report/college_earnings_draft.pdf) · [Web text](../report/web_template.html) · [Matched results](../output/tables/tier_comparisons.csv) · [Model results](../output/tables/model_performance.csv)

## 3. Compile the written report in Overleaf

1. Open the project using the link below. Alternatively, download the ZIP and choose **New project → Upload project** (sometimes labeled **Existing project (.zip)**) in Overleaf.
2. Open `main.tex`, enter your changes and click **Recompile**. Check the title, charts, tables, captions and references in the preview. Aim for 10–14 pages before references and appendices.
3. Download the PDF. In the repository's `report` folder, choose **Add file → Upload files** and save it as `college_earnings_report.pdf`. Make that final PDF the static-report link near the top of the README.
4. If you edited in Overleaf, download the source ZIP too. Keep the edited TeX files in `report/static/` and the current Overleaf package in `report/overleaf_project.zip` so the next rebuild uses your wording. After recording, put the video URL on the title page and repeat the final compile, download and upload.

[Open in Overleaf](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fraw.githubusercontent.com%2Fmstyczynski617%2FAnalytics-Project%2Fmain%2Freport%2Foverleaf_project.zip) · [Download ZIP](https://github.com/mstyczynski617/Analytics-Project/raw/refs/heads/main/report/overleaf_project.zip) · [Report folder](../report)

## 4. Rehearse, then write the postmortem

- Rehearse with the PDF slides and the 20-minute timing guide. Choose three to five figures to explain aloud and practice switching to the live browser.
- After the reports and rehearsal, fill in all 15 task ratings. For each one, give a specific prompt-log example and what you personally contributed or caught. Check three entries against the record. Write the six short answers yourself, about 500–800 words combined. Use your actual experience and record any gaps honestly.
- Add a closing slide with one task where the assistant helped, one where it fell short and what you would do differently. Save the updated slide PDF in `presentation/`. If editing the supplied deck in R, the text slides are defined near the end of `scripts/05_reports.R`. Add your closing slide before `dev.off()` and run the master script.

[Slide PDF](../presentation/college_earnings_slides.pdf) · [Timing guide](../presentation/README.md) · [Postmortem worksheet](postmortem.md) · [Dated evidence](postmortem_evidence.md) · [Prompt log](prompt_log.md)

## 5. Record and post the presentation

- In Zoom, turn on your camera and microphone. In recording settings, enable **Record video during screen sharing** and **Place video next to the shared screen in the recording**. Share your slides and record on your computer. When you switch to the explorer, share its window too.
- Record **18–22 minutes**, aiming for 20, with your face visible throughout. Spend about two minutes on the live explorer. One possible demo is to select **1980** and **Public**, read the 969 records and $33,000 median, then hold sector fixed and switch to **1991**. Explain the role of age in that comparison. Close with the recommendation, limitations, next steps and your postmortem.
- Watch the full recording. Post it as an unlisted or public YouTube video, or attach it to a GitHub Release. Put the viewing link near the top of the README, in `presentation/README.md` and on the report title page.

[Live explorer](https://mstyczynski617.github.io/Analytics-Project/#explore) · [Presentation folder](../presentation)

## 6. Test the links and submit

Open the repository in a private browser window. Follow its links to the final Overleaf PDF, live interactive report, final slides, recording and completed postmortem. Play the video and test the explorer on a phone. Submit the single public repository address on the course submission page.

**Submission URL** — https://github.com/mstyczynski617/Analytics-Project
