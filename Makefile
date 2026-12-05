.PHONY: install packages skills

install: packages skills

packages:
	pi install .
	pi install ../pi-web
	pi install npm:@earendil-works/pi-radius-web-search

skills: engineering-skills workflow-skills tool-skills

engineering-skills:
	npx skills add goofansu/skills/skills/engineering -a pi -a claude-code -g -y
	npx skills add https://github.com/mattpocock/skills/tree/v1.3.2/skills/engineering -a pi -g -y
	npx skills add https://github.com/mattpocock/skills/tree/v1.3.2/skills/productivity -a pi -g -y

workflow-skills:
	npx skills add goofansu/skills/skills/creative -a pi -a claude-code -g -y
	npx skills add mitsuhiko/agent-stuff -s librarian -a pi -a claude-code -g -y

tool-skills:
	npx skills add cli/cli -s gh -a pi -a claude-code -g -y
	npx skills add typesafe-ai/skills -s typesafe-ai -a pi -g -y

claude-marketplaces:
	claude plugin marketplace add max-sixty/worktrunk
	claude plugin marketplace add typesafe-ai/skills

claude-plugins: claude-marketplaces
	claude plugin install typesafe@typesafe-ai
	claude plugin install worktrunk@worktrunk

claude-plugins-official:
	claude plugin install mattpocock-skills@claude-plugins-official
	claude plugin install skill-creator@claude-plugins-official
