ifneq (,$(wildcard ./.env))
    include .env
    export
endif

.PHONY: scan
scan:
	sonar-scanner \
		-Dsonar.projectKey=hello-world-sonar-cxx-plugin \
		-Dsonar.sources=. \
		-Dsonar.host.url=$(SONAR_HOST_URL) \
		-Dsonar.token=$(SONAR_TOKEN)
