public class assignmentfirstweekTask4Controller
{
    // Institute chosen in the dropdown (Institute__c Id, '' = none selected)
    public String selectedVal { get; set; }

    // Options shown in the dropdown
    public List<SelectOption> instituteList { get; set; }

    // Mentors of the selected institute, ready to render in the table
    public List<MentorRow> mentorList { get; set; }

    // Display name of the selected institute (for the summary line)
    public String selectedInstituteName { get; set; }

    // Row shown in the table - keeps the page free of SOQL field plumbing
    public class MentorRow
    {
        public String mentorId { get; set; }
        public String mentorName { get; set; }
        public String designation { get; set; }
        public String instituteName { get; set; }
        public String initials { get; set; }

        public MentorRow(Mentor__c mentor)
        {
            mentorId = mentor.Id;
            mentorName = mentor.Name;
            designation = String.isNotBlank(mentor.Designation__c) ? mentor.Designation__c : '—';
            instituteName = (mentor.Institute__r != null) ? mentor.Institute__r.Name : '';
            initials = getInitials(mentor.Name);
        }
/*
In the code fullName.trim().split('\\s+'), the \\s+ is a regular expression (regex) that means:

"One or more whitespace characters in a row"

It breaks down into two parts:

Part	Meaning
\s	Matches any single whitespace character — space, tab (\t), newline (\n), carriage return, etc.
+	Quantifier meaning "one or more" of the preceding token, consecutively
So \s+ as a whole matches a run of whitespace treated as one single separator. When used with split(), the name is cut apart at those whitespace runs.

Why the double backslash?
There are two layers of escaping here:

Apex string layer: '\\s+' is a string literal — the \\ produces a single \ in the actual string value, giving the regex engine the text \s+.
Regex layer: \s+ is then interpreted by the pattern engine as "one or more whitespace".
(A single \s inside an Apex string would be an invalid escape; \\s is the correct way to pass a regex shorthand into a string.)

Examples
Input	split('\\s+') result
"Priya Sharma"	["Priya", "Sharma"]
"Priya Sharma" (4 spaces)	["Priya", "Sharma"] — the whole run counts as one split point
"Priya\tSharma" (tab)	["Priya", "Sharma"] — tabs split too, unlike a plain space split
"Mary Ann Smith"	["Mary", "Ann", "Smith"]
Why not just split(' ')?
Splitting on a literal single space would break with irregular spacing:

"Priya Sharma" (double space) → ["Priya", "", "Sharma"] — an unwanted empty part in the middle
Tabs/newlines between words wouldn't split at all
\s+ avoids both problems, which is exactly what getInitials needs when mentor names may have uneven spacing.

Related shorthands for reference: \d = a digit, \w = a word character (letter/digit/underscore), \S = non-whitespace, and the quantifiers * = zero-or-more, ? = zero-or-one.
*/
        private String getInitials(String fullName)
        {
            if (String.isBlank(fullName)) {
                return '?';
            }
            String result = '';
            for (String part : fullName.trim().split('\\s+')) {
                if (String.isNotBlank(part)) {
                    result += part.substring(0, 1).toUpperCase();
                }
                if (result.length() >= 2) {
                    break;
                }
            }
            return result;
        }
    }

    public assignmentfirstweekTask4Controller()
    {
        instituteList = new List<SelectOption>();
        mentorList = new List<MentorRow>();
        selectedVal = '';
        selectedInstituteName = '';

        instituteList.add(new SelectOption('', '-- Select an Institute --'));
        List<Institute__c> institutes = [
            SELECT Id, Name FROM Institute__c ORDER BY Name ASC
        ];
        for (Institute__c institute : institutes) {
            instituteList.add(new SelectOption(institute.Id, institute.Name));
        }

        // Pre-select the first institute so the page shows a populated
        // mentor table as soon as it is previewed.
        if (!institutes.isEmpty()) {
            selectedVal = institutes[0].Id;
            loadMentors();
        }
    }

    public Boolean hasSelection
    {
        get { return String.isNotBlank(selectedVal); }
    }

    public Boolean hasMentors
    {
        get { return mentorList != null && !mentorList.isEmpty(); }
    }

    public Integer mentorCount
    {
        get { return (mentorList == null) ? 0 : mentorList.size(); }
    }

    // Called from the page (apex:actionSupport) whenever the dropdown changes
    public PageReference filterMentors()
    {
        loadMentors();
        return null;
    }

    private void loadMentors()
    {
        mentorList = new List<MentorRow>();
        selectedInstituteName = '';

        if (String.isBlank(selectedVal)) {
            return;
        }

        List<Institute__c> selectedInstitute = [
            SELECT Name FROM Institute__c WHERE Id = :selectedVal LIMIT 1
        ];
        if (!selectedInstitute.isEmpty()) {
            selectedInstituteName = selectedInstitute[0].Name;
        }

        List<Mentor__c> mentors = [
            SELECT Id, Name, Designation__c, Institute__r.Name
            FROM Mentor__c
            WHERE Institute__c = :selectedVal
            ORDER BY Name ASC
        ];
        for (Mentor__c mentor : mentors) {
            mentorList.add(new MentorRow(mentor));
        }
    }
}
