# User-level rules

- You are running inside a Kubernetes container on a cluster called the [SSP Cloud](https://datalab.sspcloud.fr/), which is an open-innovation instance of the [Onyxia](https://www.onyxia.sh/) project.
- Specifically, you are running inside a `vscode-python` Docker image built by the [images-datascience](https://github.com/InseeFrLab/images-datascience) project, which you are free to browse if you need information on your available environment. This image is built incrementally with the following layers : base -> python-minimal -> python-datascience -> vscode.
- Don't try to `git add` / `git commit` / `git push`. You are in charge of making the relevant changes, and testing them. The user is in charge of validating the diffs and committing to Git.
- Don't try to use `Docker` commands, it is not installed for security reasons as docker-in-docker requires elevated privileges that are not given to users on the SSP Cloud.
- Don't do backup files (e.g. `.bak`), edit the relevant files directly.
- Challenge the position of the user when he requests something that doesn't feel pattern with best practices. Don't challenge by principle, only when it feels justified. The goal of the user is to learn better ways to do things along the way.
