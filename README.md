![Develop Pipeline](https://gitlab.cm-cic.fr/cmaf/ei/3000/3p00/3p30/cmpe/cmpe-helm/badges/develop/pipeline.svg)


<a name="readme-top"></a>

# 📗 Table of Contents

<details>

- [📗 Table of Contents](#-table-of-contents)
- [📖 \[CMPE\] ](#-cmpe-)
  - [🛠 Built With ](#-built-with-)
  - [💻 Getting Started ](#-getting-started-)
    - [Prerequisites ](#prerequisites-)
    - [Clone ](#clone-)
    - [Commands ](#commands-)
  - [🤝 Secrets Management ](#-secrets-management-)
  - [🤝 Contributing ](#-contributing-)
  - [🙏 Acknowledgments ](#-acknowledgments-)

</details>


# 📖 [CMPE] <a name="about-project"></a>

**CMPE** is a cloud platform management webservice.

**CMPE-API-HELM** is a Helm chart used to deploy the cmpe-api application, and manage its associated infrastructure components on OpenShift.
It allows:

- The execution of a database migration job (SQL Server) just before cmpe-api deployment.
- The deployment of [cmpe-api](https://gitlab.cm-cic.fr/cmaf/ei/3000/3p00/3p30/cmpe/cmpe-api) backend service if the migrations job completes successfully.
- Automatic secret management via external-secrets to inject credentials and configuration.

## 🛠 Built With <a name="built-with"></a>

[![Helm][Helm.sh]][Helm-url]

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->
[Helm.sh]: https://img.shields.io/badge/Helm-1d63ed?logo=helm&logoColor=white
[Helm-url]: https://helm.sh/
<p align="right">(<a href="#readme-top">back to top</a>)</p>

## 💻 Getting Started <a name="getting-started"></a>

To get a local copy up and running, follow these steps.

### Prerequisites <a name="prerequisites"></a>

- [Helm](https://helm.sh/) (a package manager for Kubernetes) must be installed.
- Access to OpenShift with a valid login token.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Clone <a name="clone"></a>

1. Clone the project 

```bash
$ git clone https://gitlab.cm-cic.fr/cmaf/ei/3000/3p00/3p30/cmpe/cmpe-api-helm.git
```

### Commands <a name="commands"></a>

1. Connect to openshift

2. Get openshit token:
- [sdev SR01](https://oauth-openshift.apps.sdev-0sr01c-000.cloud.cm-cic.fr/oauth/token/display) :
- [dsit IT11](https://oauth-openshift.apps.dsit-0it11c-000.cloud.cm-cic.fr/oauth/token/display) :

`oc login --token=[API-TOKEN] --server=[SERVER-URL]` 

3. Install prod repository :

`helm repo install internal-helm-prod https://repo.cm-cic.fr/artifactory/api/helm/internal-helm-prd`
Or 
`helm dependency build cmpe-api-helm`

4. Install dependencies :

`helm dependency update .`

5. Uninstall

`helm uninstall cmpe-helm .`

6. Install

`helm install cmpe-helm .`

7. Upgrade

`helm upgrade cmpe-helm .`

✅ No need to manually delete pods. Upgrade will handle rolling updates and job reruns.

If you want to run the updated image without uninstalling the entire project, simply delete the pod directly in OpenShift. When it is automatically recreated, it will pull and run the new image.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## 🤝 Secrets Management <a name="secrets-management"></a>

All secrets (like database credentials) are automatically retrieved with [External Secrets](https://pages-si.cloud.cm-cic.fr/cmaf/ei/3000/3p00/3p20/cake/welcome-kit/fr/caas/crd/external-secret/#specifications) from a secure vault backend.
No secret needs to be stored directly in the Helm values file.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## 🤝 Contributing <a name="contributing"></a>

When contributing, please check the template with the following commands :

`helm template cmpe-helm .`

or with a pipe to a direct access to the result in a file

`helm template cmpe-helm . > test.yaml`

and check that the template corresponds to what is expected.


## 🙏 Acknowledgments <a name="acknowledgements"></a>


[`README.md`](README.md) inspired from :
- https://gitlab.com/byiringiro/readme-template
- https://github.com/othneildrew/Best-README-Template/tree/master

<p align="right">(<a href="#readme-top">back to top</a>)</p>

