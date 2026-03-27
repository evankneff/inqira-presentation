# Inqira Presentation - Speaker Script
*Target: 6-7 minutes | Audience: General/non-technical*

---

## SLIDE 1: Title (0:00 - 0:15)
**[15 seconds]**

*"Good [morning/afternoon]. We're here to share Inqira—a solution to a problem that affects billions of surveys every year."*

**[Advance to Slide 2]**

---

## SLIDE 2: The Problem (0:15 - 0:45)
**[30 seconds]**

*"Surveys are the backbone of research, especially in Information Systems. They drive corporate decisions, shape public policy, and advance our understanding of human behavior.*

*But here's the problem: Studies show that as much as 46% of survey data may be low-effort—responses that are rushed, careless, or simply not thoughtful. People clicking through without really reading or thinking."*

**[Advance to Slide 3]**

---

## SLIDE 3: Why This Matters (0:45 - 1:15)
**[30 seconds]**

*"Why does this matter?*

*Every year, platforms like Qualtrics alone deliver over 1.3 billion surveys.*

*And research shows it only takes 5 to 10% bad data to skew results enough to effectively change our conclusions. When you're making million-dollar decisions or setting policy based on that data, quality really matters."*

**[Advance to Slide 4]**

---

## SLIDE 4: Current Solutions Fall Short (1:15 - 2:00)
**[45 seconds]**

*"Traditionally, we've tried to combat this with simple methods.*

*Attention checks—like asking people to 'Select strongly agree if you're paying attention.' But these are easily gamed. You can pass them without truly engaging with the survey.*

*Or time thresholds—flagging anyone who finishes too fast. But respondents have figured this out too—just leave the tab open while you grab coffee, and boom, your time looks great.*

*What we really need is something that reflects how people think, not just what boxes they check or how long their browser was open. We need to understand their behavior."*

**[Advance to Slide 5]**

---

## SLIDE 5: Meet the Team (2:00 - 2:15)
**[15 seconds]**

*"Quick intro: I'm [name], this is [name] and [name]. [Optional: mention roles if natural—Coleman as technical lead, Evan as software engineer, Natali as PM]. We've spent the past [timeframe] building Inqira."*

**[Advance to Slide 6]**

---

## SLIDE 6: Our Solution - Overview (2:15 - 2:45)
**[30 seconds]**

*"So what did we build?*

*Inqira is a behavioral intelligence platform that integrates directly into Qualtrics surveys. It tracks over 50 real-time behavioral metrics—things like mouse movements, clicks, scrolling patterns, and focus events—to measure respondent attentiveness.*

*The key is: it's completely frictionless. You drop in a JavaScript snippet, and that's it. No survey redesign. No changes to what respondents see. Zero friction.*

*And it's research-backed. Our methodology stems from a publication at ICIS 2025 with Dr. Jeff Jenkins at BYU, where our metrics proved statistically significant in measuring attention."*

**[Advance to Slide 7]**

---

## SLIDE 7: Key Behavioral Metrics (2:45 - 3:15)
**[30 seconds]**

*"Let me give you a sense of what we're actually measuring—because this isn't just click counting.*

*We calculate things like Wandering Index, which tracks how much a person's attention drifts across the page. Jerk Cost, which measures sudden changes in mouse movement—basically attention shifts. Path Efficiency, how directly someone navigates to their answer versus wandering around.*

*We also track click ratio, speed per question at a granular level, and even focus switches—like when someone tabs out to check Twitter mid-survey.*

*It's not about any one metric. It's the pattern across all of them that reveals whether someone is really engaged or just racing through."*

**[Advance to Slide 8]**

---

## SLIDE 8: System Architecture (3:15 - 3:45)
**[30 seconds]**

*"Here's how the system works at a high level.*

*First, our tracking script captures events and sends them to AWS through an API Gateway and Lambda function. Raw events get stored in S3.*

*Then, when a session completes, a processing Lambda calculates all 50+ metrics and runs our classifier. The classifier looks at four suspicion signals and combines them into a composite score, labeling each response as 'acceptable,' 'review,' or 'low quality.'*

*All that data flows into our dashboard—a Next.js app where researchers can visualize insights, drill into individual responses, and export cleaned datasets."*

**[Advance to Slide 9]**

---

## SLIDE 9: Live Demo Setup (3:45 - 4:00)
**[15 seconds]**

*"Let me show you what this looks like in action."*

**[Switch to live demo browser tab]**

---

## DEMO: Live Walkthrough (4:00 - 6:15)
**[~2 minutes 15 seconds]**

### Part 1: Embedding the Script (30 sec)
*"First, here's a Qualtrics survey. [Show survey]. To enable Inqira, we just paste this tracking script into the survey header. [Show code briefly—don't read it]. That's it. From the respondent's perspective, nothing changes—but we're now capturing every interaction."*

### Part 2: Dashboard Overview (30 sec)
*"Now let's jump to the Inqira dashboard. [Show dashboard]. Here we can see all our surveys, response counts, and quality distribution. [Point to overview stats]. You can see at a glance how many responses are flagged for review."*

### Part 3: Drill Into Low-Quality Response (45 sec)
*"Let's drill into a specific response that was marked 'low quality.' [Click on response]. Look at these behavioral metrics. The Wandering Index is really high—this person's cursor was all over the place. Jerk Cost shows lots of sudden movements. Path Efficiency is low—they're not moving directly to answers. Speed per question is extremely fast. The pattern clearly shows someone rushing through without thoughtful engagement."*

### Part 4: Contrast With Good Response (30 sec)
*"Now compare that to this response marked 'acceptable.' [Show acceptable response]. See the difference? Lower Wandering Index. Smoother mouse movement. More time per question. The metrics tell a completely different story about how this person engaged with the survey. These are the responses you can trust."*

**[Switch back to presentation]**

---

## SLIDE 10: Results & Validation (6:15 - 6:45)
**[30 seconds]**

*"So does this actually work?*

*Our research was published at ICIS 2025. The key findings: behavioral patterns are statistically significant predictors of attentiveness. Single metrics fail—you need the combination. And critically, our classifier outperforms traditional attention checks.*

*This isn't just theory. It's validated, published research."*

**[Advance to Slide 11]**

---

## SLIDE 11: Limitations & Lessons Learned (6:45 - 7:15)
**[30 seconds]**

*"Of course, no solution is perfect. We have limitations: right now, we're Qualtrics-only. It requires JavaScript, so it won't work for every respondent. It doesn't catch every type of bot. And there are privacy considerations around tracking that we take seriously.*

*But here's what we learned: behavioral patterns are really hard to fake. Real-time processing is critical for this to be useful. And researchers don't want raw data dumps—they want actionable insights. That's what we've focused on building."*

**[Advance to Slide 12]**

---

## SLIDE 12: Path Forward (7:15 - 7:35)
**[20 seconds]**

*"Where do we go from here?*

*Platform expansion—bringing this to SurveyMonkey, Typeform, Google Forms. Moving to machine learning-based classification instead of our current deterministic model. And adding real-time alerts so researchers can flag low-quality responses as they happen, not after the fact.*

*Beyond surveys, this approach could detect engagement in online learning, e-commerce checkout, even form completion. The applications are broad."*

**[Advance to Slide 13]**

---

## SLIDE 13: The Impact (7:35 - 7:50)
**[15 seconds]**

*"At the end of the day, billions of surveys shape the decisions that affect all of us. Corporate strategy. Public health. Policy. Education.*

*Inqira ensures those decisions are built on solid ground. Better data leads to better insights, which lead to better decisions."*

**[Advance to Slide 14]**

---

## SLIDE 14: Closing (7:50 - 8:00)
**[10 seconds]**

*"Thank you for your time. Happy to answer any questions."*

**[End]**

---

## TIMING BREAKDOWN

| Section | Duration | Cumulative |
|---------|----------|------------|
| Intro & Problem | 0:45 | 0:45 |
| Impact & Current Solutions | 1:00 | 1:45 |
| Team | 0:15 | 2:00 |
| Solution Overview | 0:30 | 2:30 |
| Metrics & Architecture | 1:00 | 3:30 |
| Demo Setup | 0:15 | 3:45 |
| **LIVE DEMO** | 2:15 | 6:00 |
| Results & Validation | 0:30 | 6:30 |
| Limitations & Lessons | 0:30 | 7:00 |
| Path Forward | 0:20 | 7:20 |
| Impact & Closing | 0:25 | 7:45 |

**TOTAL: ~7:45 minutes with demo**
*(Can trim to 6:30 by shortening demo by 45-60 seconds)*

---

## TIPS FOR DELIVERY

### General
- **Speak conversationally**, not like you're reading
- **Make eye contact** with different parts of the audience
- **Don't rush through statistics**—let them land
- **Use hand gestures** to emphasize key points

### Specific Moments
- **Slide 2**: Pause after "46%"—let that number sink in
- **Slide 4**: Use a slightly frustrated/exasperated tone when talking about how current solutions are gamed
- **Slide 6**: Show enthusiasm here—this is YOUR solution
- **Demo**: Go SLOWLY. People need time to see what you're pointing at
- **Slide 11**: Be honest and matter-of-fact about limitations—it shows maturity

### Handling Questions
If you run long and need to cut time:
- **Option 1**: Skip Slide 5 (team intro) and just say names quickly on Slide 1
- **Option 2**: Shorten demo by 30-45 seconds (skip "acceptable" response comparison)
- **Option 3**: Combine Slides 12 & 13 (Path Forward + Impact)

### Demo Pro Tips
1. **Practice the demo 10+ times**—you should be able to do it with your eyes closed
2. **Have the dashboard open in a tab BEFORE you start presenting**
3. **Zoom browser to 125-150%** so people can see from the back
4. **Use your cursor to point** at specific metrics as you mention them
5. **Have a backup plan**: Take screenshots of every demo step in case the dashboard is down

---

## ROOM SETUP CHECKLIST

- [ ] Laptop fully charged (or plugged in)
- [ ] Presentation open and tested on presentation screen
- [ ] Dashboard open in separate browser tab
- [ ] Browser zoom set to 125-150% for demo
- [ ] Internet connection confirmed
- [ ] Backup: Screenshot version of demo slides ready
- [ ] Water nearby
- [ ] Clicker/remote tested (or know keyboard shortcuts)

---

Good luck! You've got this. 🚀
