.PHONY: up down logs test health
up:      ## run the whole shop locally with Docker
	docker compose up --build -d && echo "web: http://localhost:3000  api: http://localhost:8080"
down:    ## stop it
	docker compose down -v
logs:    ## follow the API logs
	docker compose logs -f api
test:    ## run API tests (Module 6 runs this in CI)
	cd api && npm test
health:  ## the four questions against localhost
	scripts/healthcheck.sh localhost 8080 http
