# Lab 1: CI/CD Exercises

## Exercise 1: Setting Up a CI/CD Pipeline
- Objective: Create a basic CI/CD pipeline using GitHub Actions.
- Steps:
  1. Fork the provided repository.
  2. Create a new branch for your CI/CD implementation.
  3. Define a GitHub Actions workflow in `.github/workflows/ci-cd.yml`.
  4. Configure the workflow to run tests on every push to the main branch.
  5. Ensure the workflow includes steps for building and deploying the application.

## Exercise 2: Implementing Continuous Integration
- Objective: Integrate automated testing into your CI/CD pipeline.
- Steps:
  1. Add a testing framework (e.g., Jest, Mocha) to your project.
  2. Write unit tests for your application.
  3. Update your GitHub Actions workflow to run tests on every pull request.
  4. Ensure that the pipeline fails if any tests do not pass.

## Exercise 3: Continuous Deployment
- Objective: Set up continuous deployment to a cloud service (e.g., Heroku, AWS).
- Steps:
  1. Choose a cloud service for deployment.
  2. Configure your GitHub Actions workflow to deploy the application automatically on successful builds.
  3. Set up environment variables and secrets in your GitHub repository for deployment credentials.
  4. Test the deployment process by merging changes to the main branch.

## Exercise 4: Monitoring and Feedback
- Objective: Implement monitoring for your deployed application.
- Steps:
  1. Choose a monitoring tool (e.g., New Relic, Prometheus).
  2. Integrate the monitoring tool with your application.
  3. Set up alerts for critical issues (e.g., downtime, performance degradation).
  4. Document the monitoring setup and how to interpret the data.

## Exercise 5: Review and Reflection
- Objective: Review your CI/CD implementation and reflect on improvements.
- Steps:
  1. Conduct a peer review of your CI/CD pipeline with a classmate.
  2. Gather feedback on your implementation and identify areas for improvement.
  3. Write a short reflection on what you learned during this lab and how you can apply it in real-world scenarios.