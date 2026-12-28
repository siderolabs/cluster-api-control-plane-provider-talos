## [CAPI Control Plane Provider Talos 0.6.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.6.0) (2026-12-28)

Welcome to the v0.6.0 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Failure Domain Spreading

Control plane machines now stay spread across failure domains during a rollout, not only when
the cluster is first created. A new machine goes to the domain holding the fewest up-to-date
machines, ties are broken by the fewest machines overall, and scaling down removes a machine
from the domain holding the most, so a rolling update no longer drains a domain.

The failure domain chosen for each machine is logged along with the domains that were eligible.


### CAPI updates for v1beta2

Core CAPI contract updated to v1beta2.


### Contributors

* Pip Oomen
* Andrey Smirnov
* SNCF - Matthieu STROHL
* Enrique Hernández Bello
* Matthieu S
* Spencer Smith
* renovate[bot]

### Changes
<details><summary>26 commits</summary>
<p>

* [`0df8ebc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/0df8ebcc201c6a402c0d449db332c4dc2eba2c0c) feat: update Talos compat to 1.15
* [`d0a543f`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d0a543f08d50374496c46fca6eedf702de037af3) fix: tear down e2e AWS clusters when the CI job is canceled
* [`8a39dbf`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8a39dbf5967eea0c2f8d104a91ba14d08adfc28a) release(v0.6.0-rc.0): prepare release
* [`29b3f99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/29b3f993b3ee0ef4c691edaab2c22790719da9ce) chore: update dependencies
* [`40b13b5`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/40b13b5466e623765bc71a10e0d3bf2c3b974d24) fix: match etcd members to machines by their member ID
* [`aaa14ec`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/aaa14ec83cc3acb36e1d93a4e62a61c437142eb2) feat: support the machine template taints of the v1beta2 contract
* [`66636c6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/66636c647ba73c96d727ef994df675cea355a3c1) fix: propagate the machine template metadata to the cloned objects
* [`7343165`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/73431657520ead8464bbb6edbfc7dfbd470a9bf6) fix: propagate the deletion timeouts to control plane Machines being deleted
* [`74a957f`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/74a957f0fe1bc4d19e4a95fcd076c11bfefbacee) chore: update dependencies and pin the e2e CAPI version from go.mod
* [`4539468`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/453946870eea504b7ee77f3b2e6121c53a846086) fix: skip link-local addresses as Talos API endpoints
* [`fac8a99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/fac8a99c026148c74b2cf24dbed9ec12a05c00fd) fix: keep reconciling the control plane without its infrastructure template
* [`f714060`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f7140607364245b21016df538f07e75a05f50050) fix: report every infrastructure template resolution failure
* [`8e85c41`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8e85c41abaa311de842b0969cf89256743488e03) fix: delete the cloned objects of a Machine that could not be created
* [`e1a6d11`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e1a6d111d069eba26bdab6f49fef6f78d8a93445) fix: back off on a missing infrastructure template before booting
* [`4a863d3`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/4a863d3619834af96f186748ea9cb7ba504201c0) fix: do not add the finalizer to a deleting TalosControlPlane
* [`b2abafc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/b2abafc3fd6a56533f3145a060db600640e156af) fix: label the cloned objects of a control plane Machine like the Machine
* [`211cc9d`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/211cc9db2fb8fce496861a2025ca31e3b4aa3446) fix: remove the fields dropped from the machine template from Machines
* [`a1d1587`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a1d1587c73852b8b630d7ecc967446c00b8f7cd3) feat: ship the v1beta1 CRDs, webhooks and ClusterClass samples
* [`dd9d1a7`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/dd9d1a74024970a759acaeb89224c65c7ab4b196) feat: add ClusterClass support with a v1beta1 TalosControlPlane hub
* [`8d3a83a`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8d3a83a84c125c2624f3c3cb411f3ea29e8d733a) chore: update dependencies
* [`409b531`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/409b5318e7c4a7618499bef79f1abec617cc5a6f) fix: pick the failure domain with most machines when scaling down
* [`a7743cb`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a7743cb2c0ff90942cc0b9b8c60fdb9a7e7065bf) release(v0.6.0-alpha.0): prepare release
* [`25d0027`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/25d0027986d3d914aca09bf0fbebb77baeea7e16) feat: upgrade to CAPI v1.14 and implement the v1beta2 contract
* [`8144d35`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8144d3592d668da974534807b09d8367895cc8ef) feat: remediate control plane machines flagged by a MachineHealthCheck
* [`04b8d99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/04b8d990a50489a5398a0c4e955547147f9de4f6) fix: tighten the etcd membership check
* [`ef5bd86`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ef5bd86da62fb6ceec3e019a70ed8d7111b9a633) fix: skip remediating machines in etcd health check
</p>
</details>

### Changes since v0.6.0-rc.0
<details><summary>2 commits</summary>
<p>

* [`0df8ebc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/0df8ebcc201c6a402c0d449db332c4dc2eba2c0c) feat: update Talos compat to 1.15
* [`d0a543f`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d0a543f08d50374496c46fca6eedf702de037af3) fix: tear down e2e AWS clusters when the CI job is canceled
</p>
</details>

### Dependency Changes

* **github.com/google/go-cmp**                                    v0.7.0 **_new_**
* **github.com/onsi/gomega**                                      v1.38.2 -> v1.47.5
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.13 -> v0.7.0
* **github.com/siderolabs/crypto**                                v0.6.5 -> v0.7.1
* **github.com/siderolabs/talos/pkg/machinery**                   v1.14.1 -> v1.15.0
* **github.com/spf13/pflag**                                      v1.0.10 -> v1.1.0
* **github.com/spf13/viper**                                      v1.21.0 **_new_**
* **golang.org/x/sync**                                           v0.22.0 -> v0.25.0
* **google.golang.org/grpc**                                      v1.83.2 -> v1.86.0
* **k8s.io/api**                                                  v0.32.3 -> v0.37.3
* **k8s.io/apiextensions-apiserver**                              v0.32.3 -> v0.37.3
* **k8s.io/apimachinery**                                         v0.32.3 -> v0.37.3
* **k8s.io/client-go**                                            v0.32.3 -> v0.37.3
* **k8s.io/component-base**                                       v0.32.3 -> v0.37.3
* **k8s.io/klog/v2**                                              v2.130.1 -> v2.140.0
* **k8s.io/utils**                                                bc988d571ff4 -> 0fdc4ec4e9cd
* **sigs.k8s.io/cluster-api**                                     v1.10.9 -> v1.15.1
* **sigs.k8s.io/cluster-api/api**                                 v1.15.1 **_new_**
* **sigs.k8s.io/controller-runtime**                              v0.20.4 -> v0.25.3
* **sigs.k8s.io/randfill**                                        v1.0.0 **_new_**
* **sigs.k8s.io/yaml**                                            v1.6.0 **_new_**

Previous release can be found at [v0.5.14](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.14)

## [CAPI Control Plane Provider Talos 0.6.0-rc.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.6.0-rc.0) (2026-12-03)

Welcome to the v0.6.0-rc.0 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Failure Domain Spreading

Control plane machines now stay spread across failure domains during a rollout, not only when
the cluster is first created. A new machine goes to the domain holding the fewest up-to-date
machines, ties are broken by the fewest machines overall, and scaling down removes a machine
from the domain holding the most, so a rolling update no longer drains a domain.

The failure domain chosen for each machine is logged along with the domains that were eligible.


### CAPI updates for v1beta2

Core CAPI contract updated to v1beta2.


### Contributors

* Pip Oomen
* Andrey Smirnov
* SNCF - Matthieu STROHL
* Enrique Hernández Bello
* Matthieu S
* renovate[bot]

### Changes
<details><summary>23 commits</summary>
<p>

* [`29b3f99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/29b3f993b3ee0ef4c691edaab2c22790719da9ce) chore: update dependencies
* [`40b13b5`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/40b13b5466e623765bc71a10e0d3bf2c3b974d24) fix: match etcd members to machines by their member ID
* [`aaa14ec`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/aaa14ec83cc3acb36e1d93a4e62a61c437142eb2) feat: support the machine template taints of the v1beta2 contract
* [`66636c6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/66636c647ba73c96d727ef994df675cea355a3c1) fix: propagate the machine template metadata to the cloned objects
* [`7343165`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/73431657520ead8464bbb6edbfc7dfbd470a9bf6) fix: propagate the deletion timeouts to control plane Machines being deleted
* [`74a957f`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/74a957f0fe1bc4d19e4a95fcd076c11bfefbacee) chore: update dependencies and pin the e2e CAPI version from go.mod
* [`4539468`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/453946870eea504b7ee77f3b2e6121c53a846086) fix: skip link-local addresses as Talos API endpoints
* [`fac8a99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/fac8a99c026148c74b2cf24dbed9ec12a05c00fd) fix: keep reconciling the control plane without its infrastructure template
* [`f714060`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f7140607364245b21016df538f07e75a05f50050) fix: report every infrastructure template resolution failure
* [`8e85c41`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8e85c41abaa311de842b0969cf89256743488e03) fix: delete the cloned objects of a Machine that could not be created
* [`e1a6d11`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e1a6d111d069eba26bdab6f49fef6f78d8a93445) fix: back off on a missing infrastructure template before booting
* [`4a863d3`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/4a863d3619834af96f186748ea9cb7ba504201c0) fix: do not add the finalizer to a deleting TalosControlPlane
* [`b2abafc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/b2abafc3fd6a56533f3145a060db600640e156af) fix: label the cloned objects of a control plane Machine like the Machine
* [`211cc9d`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/211cc9db2fb8fce496861a2025ca31e3b4aa3446) fix: remove the fields dropped from the machine template from Machines
* [`a1d1587`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a1d1587c73852b8b630d7ecc967446c00b8f7cd3) feat: ship the v1beta1 CRDs, webhooks and ClusterClass samples
* [`dd9d1a7`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/dd9d1a74024970a759acaeb89224c65c7ab4b196) feat: add ClusterClass support with a v1beta1 TalosControlPlane hub
* [`8d3a83a`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8d3a83a84c125c2624f3c3cb411f3ea29e8d733a) chore: update dependencies
* [`409b531`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/409b5318e7c4a7618499bef79f1abec617cc5a6f) fix: pick the failure domain with most machines when scaling down
* [`a7743cb`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a7743cb2c0ff90942cc0b9b8c60fdb9a7e7065bf) release(v0.6.0-alpha.0): prepare release
* [`25d0027`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/25d0027986d3d914aca09bf0fbebb77baeea7e16) feat: upgrade to CAPI v1.14 and implement the v1beta2 contract
* [`8144d35`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8144d3592d668da974534807b09d8367895cc8ef) feat: remediate control plane machines flagged by a MachineHealthCheck
* [`04b8d99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/04b8d990a50489a5398a0c4e955547147f9de4f6) fix: tighten the etcd membership check
* [`ef5bd86`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ef5bd86da62fb6ceec3e019a70ed8d7111b9a633) fix: skip remediating machines in etcd health check
</p>
</details>

### Changes since v0.6.0-alpha.0
<details><summary>18 commits</summary>
<p>

* [`29b3f99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/29b3f993b3ee0ef4c691edaab2c22790719da9ce) chore: update dependencies
* [`40b13b5`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/40b13b5466e623765bc71a10e0d3bf2c3b974d24) fix: match etcd members to machines by their member ID
* [`aaa14ec`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/aaa14ec83cc3acb36e1d93a4e62a61c437142eb2) feat: support the machine template taints of the v1beta2 contract
* [`66636c6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/66636c647ba73c96d727ef994df675cea355a3c1) fix: propagate the machine template metadata to the cloned objects
* [`7343165`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/73431657520ead8464bbb6edbfc7dfbd470a9bf6) fix: propagate the deletion timeouts to control plane Machines being deleted
* [`74a957f`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/74a957f0fe1bc4d19e4a95fcd076c11bfefbacee) chore: update dependencies and pin the e2e CAPI version from go.mod
* [`4539468`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/453946870eea504b7ee77f3b2e6121c53a846086) fix: skip link-local addresses as Talos API endpoints
* [`fac8a99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/fac8a99c026148c74b2cf24dbed9ec12a05c00fd) fix: keep reconciling the control plane without its infrastructure template
* [`f714060`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f7140607364245b21016df538f07e75a05f50050) fix: report every infrastructure template resolution failure
* [`8e85c41`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8e85c41abaa311de842b0969cf89256743488e03) fix: delete the cloned objects of a Machine that could not be created
* [`e1a6d11`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e1a6d111d069eba26bdab6f49fef6f78d8a93445) fix: back off on a missing infrastructure template before booting
* [`4a863d3`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/4a863d3619834af96f186748ea9cb7ba504201c0) fix: do not add the finalizer to a deleting TalosControlPlane
* [`b2abafc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/b2abafc3fd6a56533f3145a060db600640e156af) fix: label the cloned objects of a control plane Machine like the Machine
* [`211cc9d`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/211cc9db2fb8fce496861a2025ca31e3b4aa3446) fix: remove the fields dropped from the machine template from Machines
* [`a1d1587`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a1d1587c73852b8b630d7ecc967446c00b8f7cd3) feat: ship the v1beta1 CRDs, webhooks and ClusterClass samples
* [`dd9d1a7`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/dd9d1a74024970a759acaeb89224c65c7ab4b196) feat: add ClusterClass support with a v1beta1 TalosControlPlane hub
* [`8d3a83a`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8d3a83a84c125c2624f3c3cb411f3ea29e8d733a) chore: update dependencies
* [`409b531`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/409b5318e7c4a7618499bef79f1abec617cc5a6f) fix: pick the failure domain with most machines when scaling down
</p>
</details>

### Dependency Changes

* **github.com/google/go-cmp**                                    v0.7.0 **_new_**
* **github.com/onsi/gomega**                                      v1.38.2 -> v1.44.0
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.13 -> v0.7.0-rc.0
* **github.com/siderolabs/crypto**                                v0.6.5 -> v0.6.6
* **github.com/siderolabs/talos/pkg/machinery**                   v1.14.1 -> v1.14.7
* **github.com/spf13/pflag**                                      v1.0.10 -> v1.1.0
* **github.com/spf13/viper**                                      v1.21.0 **_new_**
* **golang.org/x/sync**                                           v0.22.0 -> v0.25.0
* **google.golang.org/grpc**                                      v1.83.2 -> v1.85.0
* **k8s.io/api**                                                  v0.32.3 -> v0.37.3
* **k8s.io/apiextensions-apiserver**                              v0.32.3 -> v0.37.3
* **k8s.io/apimachinery**                                         v0.32.3 -> v0.37.3
* **k8s.io/client-go**                                            v0.32.3 -> v0.37.3
* **k8s.io/component-base**                                       v0.32.3 -> v0.37.3
* **k8s.io/klog/v2**                                              v2.130.1 -> v2.140.0
* **k8s.io/utils**                                                bc988d571ff4 -> ca04ba58ecab
* **sigs.k8s.io/cluster-api**                                     v1.10.9 -> v1.14.4
* **sigs.k8s.io/cluster-api/api**                                 v1.14.4 **_new_**
* **sigs.k8s.io/controller-runtime**                              v0.20.4 -> v0.25.3
* **sigs.k8s.io/randfill**                                        v1.0.0 **_new_**
* **sigs.k8s.io/yaml**                                            v1.6.0 **_new_**

Previous release can be found at [v0.5.14](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.14)

## [CAPI Control Plane Provider Talos 0.6.0-alpha.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.6.0-alpha.0) (2026-10-29)

Welcome to the v0.6.0-alpha.0 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### CAPI updates for v1beta2

Core CAPI contract updated to v1beta2.


### Contributors

* Andrey Smirnov
* Matthieu S

### Changes
<details><summary>4 commits</summary>
<p>

* [`25d0027`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/25d0027986d3d914aca09bf0fbebb77baeea7e16) feat: upgrade to CAPI v1.14 and implement the v1beta2 contract
* [`8144d35`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8144d3592d668da974534807b09d8367895cc8ef) feat: remediate control plane machines flagged by a MachineHealthCheck
* [`04b8d99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/04b8d990a50489a5398a0c4e955547147f9de4f6) fix: tighten the etcd membership check
* [`ef5bd86`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ef5bd86da62fb6ceec3e019a70ed8d7111b9a633) fix: skip remediating machines in etcd health check
</p>
</details>

### Changes since v0.6.0-alpha.1
<details><summary>10 commits</summary>
<p>

* [`25d0027`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/25d0027986d3d914aca09bf0fbebb77baeea7e16) feat: upgrade to CAPI v1.14 and implement the v1beta2 contract
* [`8144d35`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8144d3592d668da974534807b09d8367895cc8ef) feat: remediate control plane machines flagged by a MachineHealthCheck
* [`04b8d99`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/04b8d990a50489a5398a0c4e955547147f9de4f6) fix: tighten the etcd membership check
* [`ef5bd86`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ef5bd86da62fb6ceec3e019a70ed8d7111b9a633) fix: skip remediating machines in etcd health check
* [`8fac5ae`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8fac5ae5e405f4e4671639d8d803bdee04c4c020) release(v0.5.14): prepare release
* [`ec104e0`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ec104e032ee3ffa8f76832fec74dfc2ec400554e) feat: update Talos compat to 1.14
* [`d5230cc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d5230cccb9f93f7e725d4b587a380afe684c5e8d) fix: spread control plane machines across failure domains (least-used)
* [`1404e87`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/1404e87142e4f73c88bbaa58765a4182698ecb42) fix: match etcd members against nodeRef and MachineHostName in auditEtcd
* [`1b2562c`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/1b2562ce40254270f523970434cd27284918cd3e) chore: re-enable AWS for integration testing
* [`9e552e4`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/9e552e428c2acc5f3d4a3e462299775444bd4eea) docs: add deprecation notice
</p>
</details>

### Dependency Changes

* **github.com/onsi/gomega**                                      v1.38.2 -> v1.44.0
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.13 -> v0.7.0-alpha.3
* **github.com/siderolabs/talos/pkg/machinery**                   v1.14.1 -> v1.14.4
* **golang.org/x/sync**                                           v0.22.0 -> v0.24.0
* **google.golang.org/grpc**                                      v1.83.2 -> v1.84.0
* **k8s.io/api**                                                  v0.32.3 -> v0.37.1
* **k8s.io/apiextensions-apiserver**                              v0.32.3 -> v0.37.1
* **k8s.io/apimachinery**                                         v0.32.3 -> v0.37.1
* **k8s.io/apiserver**                                            v0.32.3 -> v0.37.1
* **k8s.io/client-go**                                            v0.32.3 -> v0.37.1
* **k8s.io/component-base**                                       v0.32.3 -> v0.37.1
* **k8s.io/klog/v2**                                              v2.130.1 -> v2.140.0
* **k8s.io/utils**                                                bc988d571ff4 -> cf1189d6abe3
* **sigs.k8s.io/cluster-api**                                     v1.10.9 -> v1.14.3
* **sigs.k8s.io/cluster-api/api**                                 v1.14.3 **_new_**
* **sigs.k8s.io/controller-runtime**                              v0.20.4 -> v0.25.2

Previous release can be found at [v0.5.14](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.14)

## [Unreleased]

### Cluster API v1beta2 contract

- The v0.6 release series implements the Cluster API v1beta2 contract (`config/metadata/metadata.yaml`: `0.6` -> `v1beta2`) and requires Cluster API core v1.11 or later; it is tested with Cluster API v1.14.
- `v1alpha3` stays the only (storage) version of `TalosControlPlane`: the CRD is labelled `cluster.x-k8s.io/v1beta1: v1alpha3` and `cluster.x-k8s.io/v1beta2: v1alpha3`, so no conversion or storage migration is needed.
- The controller is built with Cluster API v1.13.7 and controller-runtime v0.23 and uses the core `cluster.x-k8s.io/v1beta2` Cluster and Machine types, with the ClusterCache replacing the ClusterCacheTracker.
- New v1beta2 contract status fields: `status.initialization.controlPlaneInitialized`, `status.readyReplicas`, `status.availableReplicas` and `status.upToDateReplicas`. `status.conditions` are now `metav1.Condition`s; the legacy `status.initialized`, `status.ready` and `status.unavailableReplicas` fields are still set.
- New field `spec.minReadySeconds`, propagated to the Machines without a rollout.
- The infrastructure template apiVersion is resolved through the contract labels of its CRD, so a `TalosControlPlane` that pins an older apiVersion keeps working after the infrastructure provider moved on.

### Conditions

- `Available` is `True` when the control plane is initialized, the workload cluster can be reached, etcd has quorum and a control plane Machine has a Node. A degraded etcd cluster that keeps quorum doesn't make it `False`, and it doesn't depend on the Node Ready condition (Nodes stay NotReady until a CNI is installed).
- When the workload cluster can't be reached, `Available` keeps its last state for a 5 minute grace period, e.g. after a controller restart, then becomes `Unknown`.
- Each Machine gets an `UpToDate` condition, computed with the same predicate that selects the Machines to roll out (version, infrastructure template and controlplane config); `MachinesReady` and `MachinesUpToDate` are set on the `TalosControlPlane`.
- `EtcdClusterHealthy` and `ControlPlaneComponentsHealthy` tell an unhealthy cluster from one that can't be inspected; each machine is checked with its own timeout and etcd learners don't count towards quorum.
- The `Paused` condition is reported, and empty condition reasons stored by v0.5.x are fixed up so that status patches are no longer rejected.

### Remediation and scaling

- Control plane Machines marked by a MachineHealthCheck are remediated, as KubeadmControlPlane does: one Machine at a time, only while etcd keeps quorum, with retry limits, and after removing the etcd member (gracefully, or through another control plane Machine when unreachable).
- A Machine is never deleted while its etcd member could not be removed; a Machine that left etcd but could not be deleted is deleted on the next reconcile.
- Machines are only created once `status.initialization.infrastructureProvisioned` is set on the Cluster.

### Testing

- The e2e test runs against Cluster API v1.14 with the bootstrap provider version from `go.mod`, the suite is bounded by a timeout, and on failure the workload clusters get a bounded amount of time to be deleted so that AWS resources are not leaked.

### Contributors

* [SNCF](https://github.com/SNCFdevelopers)
* [InsideGroup](https://github.com/InsideCommunity)
* [mstrohl](https://github.com/mstrohl)
* [bephinix](https://github.com/bephinix)
* [steffen-karlsson](https://github.com/steffen-karlsson)

## [CAPI Control Plane Provider Talos 0.5.14](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.14) (2026-09-21)

Welcome to the v0.5.14 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Talos Linux

CACPPT updated for Talos 1.14.


### Contributors

* Andrey Smirnov
* Mikel Aristu
* Oleg Tsarev
* Spencer Smith

### Changes
<details><summary>5 commits</summary>
<p>

* [`ec104e0`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ec104e032ee3ffa8f76832fec74dfc2ec400554e) feat: update Talos compat to 1.14
* [`d5230cc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d5230cccb9f93f7e725d4b587a380afe684c5e8d) fix: spread control plane machines across failure domains (least-used)
* [`1404e87`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/1404e87142e4f73c88bbaa58765a4182698ecb42) fix: match etcd members against nodeRef and MachineHostName in auditEtcd
* [`1b2562c`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/1b2562ce40254270f523970434cd27284918cd3e) chore: re-enable AWS for integration testing
* [`9e552e4`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/9e552e428c2acc5f3d4a3e462299775444bd4eea) docs: add deprecation notice
</p>
</details>

### Changes since v0.5.14-truvity.1
<details><summary>5 commits</summary>
<p>

* [`ec104e0`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ec104e032ee3ffa8f76832fec74dfc2ec400554e) feat: update Talos compat to 1.14
* [`d5230cc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d5230cccb9f93f7e725d4b587a380afe684c5e8d) fix: spread control plane machines across failure domains (least-used)
* [`1404e87`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/1404e87142e4f73c88bbaa58765a4182698ecb42) fix: match etcd members against nodeRef and MachineHostName in auditEtcd
* [`1b2562c`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/1b2562ce40254270f523970434cd27284918cd3e) chore: re-enable AWS for integration testing
* [`9e552e4`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/9e552e428c2acc5f3d4a3e462299775444bd4eea) docs: add deprecation notice
</p>
</details>

### Dependency Changes

* **github.com/go-logr/logr**                                     v1.4.3 -> v1.4.4
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.12 -> v0.6.13
* **github.com/siderolabs/gen**                                   v0.8.6 -> v0.8.8
* **github.com/siderolabs/talos/pkg/machinery**                   v1.13.0 -> v1.14.1
* **github.com/stretchr/testify**                                 v1.11.1 -> v1.12.1
* **golang.org/x/sync**                                           v0.20.0 -> v0.22.0
* **google.golang.org/grpc**                                      v1.80.0 -> v1.83.2
* **google.golang.org/protobuf**                                  f2248ac996af -> v1.36.12

Previous release can be found at [v0.5.13](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.13)

## [CAPI Control Plane Provider Talos 0.5.13](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.13) (2026-04-27)

Welcome to the v0.5.13 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Talos Linux

CACPPT updated for Talos 1.13.


### Contributors

* Andrey Smirnov
* Kyle Tse
* Paul Thuriot

### Changes
<details><summary>4 commits</summary>
<p>

* [`5eeb00b`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/5eeb00b432aa65eb80448afa5af456beb306fc4c) feat: update Talos to 1.13.0
* [`dd6aab3`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/dd6aab3de41c1a83cf03da19ea2e3c24d2c6cd98) feat: update Talos to v1.13.0-rc.0
* [`6c6303b`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6c6303b3347ec1881495912eae50ad6e505ff685) fix: prevent etcd deadlock when reconciliation crashes during scale-down
* [`6254d39`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6254d39cf77ce5c30f2ae1a18e53579117f23419) fix: add WithDefaultGRPCDialOptions to Talos client creation
</p>
</details>

### Dependency Changes

* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.11 -> v0.6.12
* **github.com/siderolabs/crypto**                                v0.6.4 -> v0.6.5
* **github.com/siderolabs/talos/pkg/machinery**                   v1.12.0 -> v1.13.0
* **golang.org/x/sync**                                           v0.18.0 -> v0.20.0
* **google.golang.org/grpc**                                      v1.76.0 -> v1.80.0
* **google.golang.org/protobuf**                                  v1.36.10 -> f2248ac996af

Previous release can be found at [v0.5.12](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.12)

## [CAPI Control Plane Provider Talos 0.5.12](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.12) (2025-12-24)

Welcome to the v0.5.12 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Talos Linux

CACPPT updated for Talos 1.12.


### Contributors

* Andrey Smirnov
* Laura Brehm
* sartemov

### Changes
<details><summary>3 commits</summary>
<p>

* [`38ec279`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/38ec27901eec14f75afa593adfc4017079edd079) feat: update Talos to v1.12.0
* [`3fb1f3e`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/3fb1f3ec430f00c4dba0c29d2d76ee8a2051a48a) chore: bump Talos to `v1.12.0-beta.0`
* [`23556bc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/23556bc8620cf33576157eb52295df97e2ca37fe) feat: set up default namespace for the InfrastructureTemplate in Talos CP
</p>
</details>

### Dependency Changes

* **github.com/onsi/gomega**                                      v1.36.3 -> v1.38.2
* **github.com/siderolabs/capi-utils**                            8d7036d74b13 -> 4ee8a1b7d4d0
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.10 -> v0.6.11
* **github.com/siderolabs/crypto**                                v0.6.3 -> v0.6.4
* **github.com/siderolabs/gen**                                   v0.8.5 -> v0.8.6
* **github.com/siderolabs/talos/pkg/machinery**                   v1.11.0 -> v1.12.0
* **github.com/spf13/pflag**                                      v1.0.7 -> v1.0.10
* **github.com/stretchr/testify**                                 v1.10.0 -> v1.11.1
* **golang.org/x/sync**                                           v0.15.0 -> v0.18.0
* **google.golang.org/grpc**                                      v1.74.2 -> v1.76.0
* **google.golang.org/protobuf**                                  v1.36.6 -> v1.36.10
* **k8s.io/utils**                                                3ea5e8cea738 -> bc988d571ff4
* **sigs.k8s.io/cluster-api**                                     v1.10.4 -> v1.10.9

Previous release can be found at [v0.5.11](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.11)

## [CAPI Control Plane Provider Talos 0.5.11](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.11) (2025-09-01)

Welcome to the v0.5.11 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Talos Linux

CACPPT updated for Talos 1.11.


### Contributors

* Andrey Smirnov
* Andrew Longwill

### Changes
<details><summary>4 commits</summary>
<p>

* [`c1ff5f3`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/c1ff5f3c8064cf708cf4acf11088b1ff027f030b) feat: update Talos to v1.11.0 final
* [`702501b`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/702501b5c3f33f6246535054d8d4de25104f88a3) feat: update Talos to v1.11.0-beta.2
* [`e1ad387`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e1ad38762ba25d88f0f32f72a627c0d8f2559e09) chore: rotate aws iam credentials
* [`d3cec6d`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d3cec6d77ad58f190adb445c44f4f43d22aa3751) chore: update sops GPG keys
</p>
</details>

### Dependency Changes

* **github.com/go-logr/logr**                                     v1.4.2 -> v1.4.3
* **github.com/siderolabs/capi-utils**                            935cc561d36b -> 8d7036d74b13
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.8 -> v0.6.10
* **github.com/siderolabs/crypto**                                v0.5.1 -> v0.6.3
* **github.com/siderolabs/gen**                                   v0.8.0 -> v0.8.5
* **github.com/siderolabs/talos/pkg/machinery**                   v1.10.0 -> v1.11.0
* **github.com/spf13/pflag**                                      v1.0.6 -> v1.0.7
* **golang.org/x/sync**                                           v0.13.0 -> v0.15.0
* **google.golang.org/grpc**                                      v1.71.1 -> v1.74.2
* **sigs.k8s.io/cluster-api**                                     v1.10.1 -> v1.10.4

Previous release can be found at [v0.5.10](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.10)

## [CAPI Control Plane Provider Talos 0.5.10](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.10) (2025-05-02)

Welcome to the v0.5.10 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Contributors

* Noel Georgi

### Changes
<details><summary>1 commit</summary>
<p>

* [`9c71ab8`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/9c71ab82e007e73746b11eb38f786b10ee02d938) fix(ci): arm64 container image asset
</p>
</details>

### Dependency Changes

This release has no dependency changes

Previous release can be found at [v0.5.9](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.9)

## [CAPI Control Plane Provider Talos 0.5.9](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.9) (2025-05-01)

Welcome to the v0.5.9 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Cluster API

CACPPT is now built and tested with Cluster API 1.10.0.


### Talos Linux

CACPPT updated for Talos 1.10.


### Contributors

* Andrey Smirnov
* Noel Georgi

### Changes
<details><summary>3 commits</summary>
<p>

* [`0cefd49`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/0cefd49d46d2b68b0f649e6bd1caf8b52bc9776c) feat: updare to Talos 1.10.0 final
* [`a1c862e`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a1c862ed743b65a46b06a62084dfa9d462574f76) feat: update CACPPT to Talos 1.10
* [`7fb93f5`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/7fb93f51ed5b1b6ca5a9a5473e9647a6b382f2d3) feat: use kres for github actions
</p>
</details>

### Dependency Changes

* **github.com/onsi/gomega**                                      v1.36.0 -> v1.36.3
* **github.com/siderolabs/capi-utils**                            24ca6292f181 -> 935cc561d36b
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.7 -> v0.6.8
* **github.com/siderolabs/crypto**                                v0.5.0 -> v0.5.1
* **github.com/siderolabs/gen**                                   v0.7.0 -> v0.8.0
* **github.com/siderolabs/talos/pkg/machinery**                   v1.9.0 -> v1.10.0
* **github.com/spf13/pflag**                                      v1.0.5 -> v1.0.6
* **golang.org/x/sync**                                           v0.10.0 -> v0.13.0
* **google.golang.org/grpc**                                      v1.68.1 -> v1.71.1
* **google.golang.org/protobuf**                                  v1.35.2 -> v1.36.6
* **k8s.io/api**                                                  v0.31.3 -> v0.32.3
* **k8s.io/apiextensions-apiserver**                              v0.31.3 -> v0.32.3
* **k8s.io/apimachinery**                                         v0.31.3 -> v0.32.3
* **k8s.io/apiserver**                                            v0.31.3 -> v0.32.3
* **k8s.io/client-go**                                            v0.31.3 -> v0.32.3
* **k8s.io/component-base**                                       v0.31.3 -> v0.32.3
* **k8s.io/utils**                                                18e509b52bc8 -> 3ea5e8cea738
* **sigs.k8s.io/cluster-api**                                     v1.9.1 -> v1.10.1
* **sigs.k8s.io/controller-runtime**                              v0.19.3 -> v0.20.4

Previous release can be found at [v0.5.8](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.8)

## [CAPI Control Plane Provider Talos 0.5.8](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.8) (2024-12-19)

Welcome to the v0.5.8 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Cluster API

CACPPT is now built and tested with Cluster API 1.9.0.


### Talos Linux

CACPPT updated for Talos 1.8.


### Contributors

* Andrey Smirnov

### Changes
<details><summary>2 commits</summary>
<p>

* [`09f7338`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/09f73382000a3851714b02615bb314e2a997438e) feat: update to Talos 1.9.0 final
* [`a2ac6f6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a2ac6f6b957a24c1604f2a57523f929ac257900a) feat: update for Talos 1.9
</p>
</details>

### Dependency Changes

* **github.com/gobuffalo/flect**                                  v1.0.2 -> v1.0.3
* **github.com/onsi/gomega**                                      v1.34.2 -> v1.36.0
* **github.com/siderolabs/capi-utils**                            d888b3297a6f -> 24ca6292f181
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.6 -> v0.6.7
* **github.com/siderolabs/crypto**                                v0.4.4 -> v0.5.0
* **github.com/siderolabs/gen**                                   v0.5.0 -> v0.7.0
* **github.com/siderolabs/talos/pkg/machinery**                   v1.8.0 -> v1.9.0
* **github.com/stretchr/testify**                                 v1.9.0 -> v1.10.0
* **golang.org/x/sync**                                           v0.8.0 -> v0.10.0
* **google.golang.org/grpc**                                      v1.66.0 -> v1.68.1
* **google.golang.org/protobuf**                                  v1.34.2 -> v1.35.2
* **k8s.io/api**                                                  v0.31.1 -> v0.31.3
* **k8s.io/apiextensions-apiserver**                              v0.31.1 -> v0.31.3
* **k8s.io/apiserver**                                            v0.31.1 -> v0.31.3
* **k8s.io/client-go**                                            v0.31.1 -> v0.31.3
* **k8s.io/component-base**                                       v0.31.1 -> v0.31.3
* **sigs.k8s.io/cluster-api**                                     v1.8.3 -> v1.9.1
* **sigs.k8s.io/controller-runtime**                              v0.19.0 -> v0.19.3

Previous release can be found at [v0.5.7](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.7)

## [CAPI Control Plane Provider Talos 0.5.7](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.7) (2024-09-23)

Welcome to the v0.5.7 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Talos Linux

CACPPT updated for Talos 1.8.


### Contributors

* Andrey Smirnov
* ekarlso

### Changes
<details><summary>3 commits</summary>
<p>

* [`f8ea245`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f8ea245576be3d257197c1925089ebe74d1a45e8) fix: remove CA bundle
* [`74f637e`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/74f637e7fb8ed0d0e829ac68f651cae0f5333600) feat: update for Talos 1.8
* [`9d73e5b`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/9d73e5b799b2b601060a9511a93087dfd003e59d) fix: propagate ControlPlane label
</p>
</details>

### Dependency Changes

* **github.com/go-logr/logr**                                     v1.4.1 -> v1.4.2
* **github.com/onsi/gomega**                                      v1.32.0 -> v1.34.2
* **github.com/siderolabs/capi-utils**                            8470421c5823 -> d888b3297a6f
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.5 -> c0a615238eef
* **github.com/siderolabs/gen**                                   v0.4.8 -> v0.5.0
* **github.com/siderolabs/talos/pkg/machinery**                   v1.7.0 -> v1.8.0-beta.0
* **golang.org/x/sync**                                           v0.7.0 -> v0.8.0
* **google.golang.org/grpc**                                      v1.62.1 -> v1.66.0
* **google.golang.org/protobuf**                                  v1.33.0 -> v1.34.2
* **k8s.io/api**                                                  v0.29.3 -> v0.31.0
* **k8s.io/apiextensions-apiserver**                              v0.29.3 -> v0.31.0
* **k8s.io/apimachinery**                                         v0.29.3 -> v0.31.0
* **k8s.io/apiserver**                                            v0.29.3 -> v0.31.0
* **k8s.io/client-go**                                            v0.29.3 -> v0.31.0
* **k8s.io/component-base**                                       v0.29.3 -> v0.31.0
* **k8s.io/klog/v2**                                              v2.110.1 -> v2.130.1
* **k8s.io/utils**                                                b307cd553661 -> 18e509b52bc8
* **sigs.k8s.io/cluster-api**                                     v1.7.0 -> v1.8.2
* **sigs.k8s.io/controller-runtime**                              v0.17.3 -> v0.19.0

Previous release can be found at [v0.5.6](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.6)

## [CAPI Control Plane Provider Talos 0.5.6](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.6) (2024-04-19)

Welcome to the v0.5.6 release of CAPI Control Plane Provider Talos!



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Contributors

* Andrey Smirnov

### Changes
<details><summary>2 commits</summary>
<p>

* [`5d46924`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/5d46924c333f205d63dc897c66ad14f492b63608) feat: update Talos to final 1.7.0
* [`282f029`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/282f029013e7fa73a2249022e5b97d43c32cca76) feat: update Talos to 1.7.0-beta.1
</p>
</details>

### Dependency Changes

* **github.com/go-logr/logr**                                     v1.3.0 -> v1.4.1
* **github.com/google/uuid**                                      v1.4.0 -> v1.6.0
* **github.com/onsi/gomega**                                      v1.30.0 -> v1.32.0
* **github.com/siderolabs/capi-utils**                            996c8c23eba6 -> 8470421c5823
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.3 -> v0.6.5
* **github.com/siderolabs/crypto**                                v0.4.1 -> v0.4.4
* **github.com/siderolabs/gen**                                   v0.4.7 -> v0.4.8
* **github.com/siderolabs/talos/pkg/machinery**                   v1.6.0 -> v1.7.0
* **github.com/stretchr/testify**                                 v1.8.4 -> v1.9.0
* **golang.org/x/sync**                                           v0.5.0 -> v0.7.0
* **google.golang.org/grpc**                                      v1.59.0 -> v1.62.1
* **google.golang.org/protobuf**                                  v1.31.0 -> v1.33.0
* **k8s.io/api**                                                  v0.28.4 -> v0.29.3
* **k8s.io/apiextensions-apiserver**                              v0.28.4 -> v0.29.3
* **k8s.io/apimachinery**                                         v0.28.4 -> v0.29.3
* **k8s.io/apiserver**                                            v0.28.4 -> v0.29.3
* **k8s.io/client-go**                                            v0.28.4 -> v0.29.3
* **k8s.io/component-base**                                       v0.28.4 -> v0.29.3
* **k8s.io/klog/v2**                                              v2.100.1 -> v2.110.1
* **k8s.io/utils**                                                d93618cff8a2 -> b307cd553661
* **sigs.k8s.io/cluster-api**                                     v1.6.0 -> v1.7.0
* **sigs.k8s.io/controller-runtime**                              v0.16.3 -> v0.17.3

Previous release can be found at [v0.5.5](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.5)

## [CAPI Control Plane Provider Talos 0.5.5](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.5) (2024-01-23)

Welcome to the v0.5.5 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Contributors

* Andrey Smirnov

### Changes
<details><summary>1 commit</summary>
<p>

* [`c3a4cf6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/c3a4cf6ae50864f9a0f00668b234adf55e02be2b) fix: set a default controller runtime log
</p>
</details>

### Dependency Changes

This release has no dependency changes

Previous release can be found at [v0.5.4](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.4)

## [CAPI Control Plane Provider Talos 0.5.4](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.4) (2023-12-15)

Welcome to the v0.5.4 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Contributors

* Andrey Smirnov
* Artem Chernyshev

### Changes
<details><summary>2 commits</summary>
<p>

* [`32bb923`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/32bb92370800ec9ea5c4c87b03b9a87ae49fe322) feat: update to Talos 1.6.0
* [`db597a9`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/db597a94f46dc04bea1d1adde1b7386444d3f7a3) fix: properly handle uppercase hostnames in the etcd audit flow
</p>
</details>

### Dependency Changes

* **github.com/go-logr/logr**                                     v1.2.4 -> v1.3.0
* **github.com/google/uuid**                                      v1.3.0 -> v1.4.0
* **github.com/onsi/gomega**                                      v1.27.8 -> v1.30.0
* **github.com/siderolabs/capi-utils**                            28f5eb63b7c0 -> 996c8c23eba6
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.6.1 -> v0.6.3
* **github.com/siderolabs/gen**                                   v0.4.5 -> v0.4.7
* **github.com/siderolabs/go-retry**                              v0.3.2 -> v0.3.3
* **github.com/siderolabs/talos/pkg/machinery**                   v1.5.0 -> v1.6.0
* **github.com/spf13/pflag**                                      v1.0.5 **_new_**
* **golang.org/x/sync**                                           v0.3.0 -> v0.5.0
* **google.golang.org/grpc**                                      v1.57.0 -> v1.59.0
* **k8s.io/api**                                                  v0.27.2 -> v0.28.4
* **k8s.io/apiextensions-apiserver**                              v0.27.2 -> v0.28.4
* **k8s.io/apimachinery**                                         v0.27.2 -> v0.28.4
* **k8s.io/apiserver**                                            v0.27.2 -> v0.28.4
* **k8s.io/client-go**                                            v0.27.2 -> v0.28.4
* **k8s.io/component-base**                                       v0.28.4 **_new_**
* **k8s.io/klog/v2**                                              v2.90.1 -> v2.100.1
* **k8s.io/utils**                                                a36077c30491 -> d93618cff8a2
* **sigs.k8s.io/cluster-api**                                     v1.5.0 -> v1.6.0
* **sigs.k8s.io/controller-runtime**                              v0.15.1 -> v0.16.3

Previous release can be found at [v0.5.3](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.3)

## [CAPI Control Plane Provider Talos 0.5.3](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.3) (2023-08-25)

Welcome to the v0.5.3 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Contributors

* Andrey Smirnov

### Changes
<details><summary>1 commit</summary>
<p>

* [`7f8e2be`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/7f8e2be69ef4a0274cf948962e59270e0db7e33e) fix: attempt etcd leave before deleting a Machine
</p>
</details>

### Dependency Changes

This release has no dependency changes

Previous release can be found at [v0.5.2](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.2)

## [CAPI Control Plane Provider Talos 0.5.2](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.2) (2023-08-17)

Welcome to the v0.5.2 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Contributors

* Artem Chernyshev
* Andrey Smirnov
* Nico Jahn

### Changes
<details><summary>4 commits</summary>
<p>

* [`bb404b6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/bb404b67c0b697dcc26da5dca0cc24106931513b) feat: update for Talos 1.5.0
* [`210c95c`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/210c95c958fa56a7e210220e76d5eafc083084a6) docs: fix typo in README
* [`24262e7`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/24262e75fc37c4e8029c41a74623455c8cdd44f6) fix: introduce 5 second timeout for each Talos client call
* [`b0a8ce2`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/b0a8ce2aad21a401797a1dee3c0354210a775456) fix: log actual error message in the reconcile error
</p>
</details>

### Dependency Changes

* **github.com/go-logr/logr**                                     v1.2.3 -> v1.2.4
* **github.com/onsi/gomega**                                      v1.27.5 -> v1.27.8
* **github.com/siderolabs/capi-utils**                            835519e95d9c -> 28f5eb63b7c0
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.5.6 -> v0.6.1
* **github.com/siderolabs/crypto**                                v0.4.0 -> v0.4.1
* **github.com/siderolabs/gen**                                   v0.4.5 **_new_**
* **github.com/siderolabs/talos/pkg/machinery**                   v1.4.0 -> v1.5.0
* **github.com/stretchr/testify**                                 v1.8.2 -> v1.8.4
* **golang.org/x/sync**                                           v0.1.0 -> v0.3.0
* **google.golang.org/grpc**                                      v1.54.0 -> v1.57.0
* **google.golang.org/protobuf**                                  v1.30.0 -> v1.31.0
* **k8s.io/api**                                                  v0.26.1 -> v0.27.2
* **k8s.io/apiextensions-apiserver**                              v0.26.1 -> v0.27.2
* **k8s.io/apimachinery**                                         v0.26.1 -> v0.27.2
* **k8s.io/apiserver**                                            v0.26.1 -> v0.27.2
* **k8s.io/client-go**                                            v0.26.1 -> v0.27.2
* **sigs.k8s.io/cluster-api**                                     v1.4.1 -> v1.5.0
* **sigs.k8s.io/controller-runtime**                              v0.14.6 -> v0.15.1

Previous release can be found at [v0.5.1](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.1)



## [CAPI Control Plane Provider Talos 0.5.1](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.1) (2023-05-11)

Welcome to the v0.5.1 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Trigger Rolling Updates on Talos Config Changes

The controller now reacts to `TalosConfig` spec changes
and can do rolling updates of the control plane machines.


### Contributors

* Artem Chernyshev

### Changes
<details><summary>2 commits</summary>
<p>

* [`59c39a8`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/59c39a8e1d0f3062b2b5e9bb47a178b9dfe27bed) fix: introduce 5 second timeout for each Talos client call
* [`d2f21be`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d2f21beb4c3f20e6ad1a406a04a694005e36922c) fix: log actual error message in the reconcile error
</p>
</details>

### Dependency Changes

This release has no dependency changes

Previous release can be found at [v0.5.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.0)

## [CAPI Control Plane Provider Talos 0.5.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.0) (2023-05-04)

Welcome to the v0.5.0 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Trigger Rolling Updates on Talos Config Changes

The controller now reacts to `TalosConfig` spec changes
and can do rolling updates of the control plane machines.


### Contributors

* Artem Chernyshev
* Andrey Smirnov
* Spencer Smith
* Benjamin Gentil
* Damiano Donati
* Gerard de Leeuw
* Noel Georgi
* Steve Francis
* Ströger Florian
* i.kvasov

### Changes
<details><summary>36 commits</summary>
<p>

* [`8c0eba4`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8c0eba4c6129a80ae4f05ca11bb07bf79fc5c042) release(v0.5.0-alpha.2): prepare release
* [`1401505`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/1401505f2533e0d0bcdeca2c8f671f7c7b984bdf) feat: trigger rollout on controlPlaneConfig changes
* [`6be6eec`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6be6eec73e04a82f11f1cdbc945d708c05b415b3) fix: rewrite scale down code to be resilient to API calls failures
* [`db4f973`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/db4f973c8a3824427659935347a5f54bc10302af) release(v0.5.0-alpha.1): prepare release
* [`ab24901`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ab24901f4e2d444a50a67032ccb0f781b1fdf42e) release(v0.5.0-alpha.0): prepare release
* [`feaa35f`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/feaa35f3f3aed7ece7a8ec3369e5739b1d74d9af) chore: bump deps, implement unit tests
* [`e9b6948`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e9b694840da093249f139cba82ff536d28b7e5c7) fix: nil check replicas ptr before de-referencing
* [`b10e2e7`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/b10e2e771483ef374e539a0d69b3a2176cc6547b) fix: properly write desired replicas count in scale conditions
* [`4bdb103`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/4bdb10379ab2ef3e39a3397ace714beb68e4e991) feat: add Tilt support
* [`d105ecc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d105ecc9e9dd3862d2bb708df1d9fe9de60d8398) feat: update for Talos 1.3.0
* [`051fad9`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/051fad9cbed443dadc5adef8f364adb74e872183) fix: regenerate kubeconfig on expiration
* [`b5a5fc6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/b5a5fc6e54d3da9ac9af55bfa556dd74b641553c) feat: update to Talos 1.2.0
* [`6fdde72`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6fdde729b8551eef897756f42f9bfc0030855623) fix: use 'control-plane' Kubernetes node label
* [`ac90f86`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ac90f865c3c21c71716a51c4be5138aeb86a813a) fix: stop reporting negative unavailable replicas
* [`678aad5`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/678aad59da46722d3676321d1e37e12484c79e1f) feat: introduce 'OnDelete' rollout strategy type
* [`f3ff7ad`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f3ff7ad82e541aedea34b49cf29bae8b68938631) fix: fallback to ExternalIP for boostrap if no InternalIP is found
* [`d8b6d34`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d8b6d3441b58a557fadc3a64e8e6fc44382272fd) feat: update CABPT to 0.5.4, Talos to 1.1.0
* [`86d8ebf`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/86d8ebf64b7b66da81edf3c2aeb2eb716b0f6c82) fix: tcp webhook resource name and version
* [`466b501`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/466b5011f1cec48514a2f2317c0de4dce8c007fd) docs: add top level CAPI diagram with CACPPT role in it
* [`3cdfa0e`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/3cdfa0eff73e7a23363699263bc276260255ea48) fix: mark control plane as initialized as soon as endpoints are ready
* [`04b0570`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/04b05702289ac99f72964f170f77e935ef0b7f3c) feat: support `TalosControlPlane` rolling upgrade
* [`40a0174`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/40a0174b19bbc3a84129636cb1e2fd2b43f85f77) fix: skip nodes with empty hostname on etcd audit
* [`f530a1e`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f530a1ea27e1c84711444c11d341ab989ed36618) refactor: use cached client tracker in the provider
* [`e1bf749`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e1bf7495f90de6723faf349754f194c4b7201b1a) feat: update for Talos 1.0
* [`7d43ba8`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/7d43ba8954f05cf1f4db4111031b6504c58ce47f) docs: add note for clusterctl rename bug
* [`7a0436d`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/7a0436d3e24b2241d048620fe10c1008d6906cc8) chore: rename github organization to siderolabs
* [`6f1b876`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6f1b87654f67e0a4f4b68fafeac04cc481c2459b) docs: update README.md
* [`a0b8ea4`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a0b8ea4e74575067047e32b1c4ec3149e8fd5daf) fix: get talosconfig from secrets instead of talosconfig resources
* [`d6d9c02`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d6d9c022a5f9253f201e17717d1abc703076da19) chore: bump cert-manager to v1
* [`da3b925`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/da3b92568827f56894c7835817cabf5f2f97da2c) feat: update CABPT to 0.5.2
* [`6c6b810`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6c6b810b5f6884e7aba7426677b3c967063087c5) fix: fall back to old scheme of getting talsoconfig for older templates
* [`f3cba54`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f3cba54e1f3f62116e728023731e0f4a6ad5a6a1) refactor: change reconcile loop flow
* [`c2d7edf`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/c2d7edfa0b63ca222d38f7f0827a59229340a0ba) fix: avoid long backoff when trying to bootstrap the cluster
* [`698e669`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/698e6690ba8ca2a19b807ed4d451ab718ee13889) fix: patch the status and use APIReader to get resource
* [`e0041f6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e0041f6567a61a388f5e69769fe28924e4f4fe7f) fix: ensure that bootstrap is called only a single time
* [`65043b7`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/65043b7cf85407e9e4683dbda1d96083d9e1de45) test: update templates to v1beta1
</p>
</details>

### Changes since v0.5.0-alpha.2
<details><summary>0 commit</summary>
<p>

</p>
</details>

### Dependency Changes

* **github.com/coreos/go-semver**                                 v0.3.0 -> v0.3.1
* **github.com/go-logr/logr**                                     v0.4.0 -> v1.2.3
* **github.com/gobuffalo/flect**                                  v1.0.2 **_new_**
* **github.com/onsi/gomega**                                      v1.16.0 -> v1.27.5
* **github.com/siderolabs/capi-utils**                            835519e95d9c **_new_**
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.5.6 **_new_**
* **github.com/siderolabs/crypto**                                v0.4.0 **_new_**
* **github.com/siderolabs/go-retry**                              v0.3.2 **_new_**
* **github.com/siderolabs/talos**                                 v1.3.5 **_new_**
* **github.com/siderolabs/talos/pkg/machinery**                   v1.4.0 **_new_**
* **github.com/stretchr/testify**                                 v1.7.0 -> v1.8.2
* **golang.org/x/sync**                                           v0.1.0 **_new_**
* **google.golang.org/grpc**                                      v1.41.0 -> v1.54.0
* **google.golang.org/protobuf**                                  v1.30.0 **_new_**
* **gopkg.in/typ.v4**                                             v4.2.0 **_new_**
* **gopkg.in/yaml.v3**                                            496545a6307b -> v3.0.1
* **k8s.io/api**                                                  v0.22.2 -> v0.26.1
* **k8s.io/apiextensions-apiserver**                              v0.26.1 **_new_**
* **k8s.io/apimachinery**                                         v0.22.2 -> v0.26.1
* **k8s.io/apiserver**                                            v0.22.2 -> v0.26.1
* **k8s.io/client-go**                                            v0.22.2 -> v0.26.1
* **k8s.io/klog/v2**                                              v2.90.1 **_new_**
* **k8s.io/utils**                                                cb0fa318a74b -> a36077c30491
* **sigs.k8s.io/cluster-api**                                     v1.0.0 -> v1.4.1
* **sigs.k8s.io/controller-runtime**                              v0.10.2 -> v0.14.6

Previous release can be found at [v0.4.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.4.0)

## [CAPI Control Plane Provider Talos 0.5.0-alpha.2](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.0-alpha.2) (2023-04-28)

Welcome to the v0.5.0-alpha.2 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Trigger Rolling Updates on Talos Config Changes

The controller now reacts to `TalosConfig` spec changes
and can do rolling updates of the control plane machines.


### Contributors

* Artem Chernyshev
* Ströger Florian

### Changes
<details><summary>2 commits</summary>
<p>

* [`1401505`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/1401505f2533e0d0bcdeca2c8f671f7c7b984bdf) feat: trigger rollout on controlPlaneConfig changes
* [`6be6eec`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6be6eec73e04a82f11f1cdbc945d708c05b415b3) fix: rewrite scale down code to be resilient to API calls failures
</p>
</details>

### Dependency Changes

* **golang.org/x/sync**  v0.1.0 **_new_**

Previous release can be found at [v0.5.0-alpha.1](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.0-alpha.1)




## [CAPI Control Plane Provider Talos 0.5.0-alpha.1](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.5.0-alpha.1) (2023-04-19)

Welcome to the v0.5.0-alpha.1 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### Contributors

* Andrey Smirnov
* Artem Chernyshev
* Spencer Smith
* Benjamin Gentil
* Damiano Donati
* Gerard de Leeuw
* Noel Georgi
* Steve Francis
* i.kvasov

### Changes
<details><summary>31 commits</summary>
<p>

* [`feaa35f`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/feaa35f3f3aed7ece7a8ec3369e5739b1d74d9af) chore: bump deps, implement unit tests
* [`e9b6948`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e9b694840da093249f139cba82ff536d28b7e5c7) fix: nil check replicas ptr before de-referencing
* [`b10e2e7`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/b10e2e771483ef374e539a0d69b3a2176cc6547b) fix: properly write desired replicas count in scale conditions
* [`4bdb103`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/4bdb10379ab2ef3e39a3397ace714beb68e4e991) feat: add Tilt support
* [`d105ecc`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d105ecc9e9dd3862d2bb708df1d9fe9de60d8398) feat: update for Talos 1.3.0
* [`051fad9`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/051fad9cbed443dadc5adef8f364adb74e872183) fix: regenerate kubeconfig on expiration
* [`b5a5fc6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/b5a5fc6e54d3da9ac9af55bfa556dd74b641553c) feat: update to Talos 1.2.0
* [`6fdde72`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6fdde729b8551eef897756f42f9bfc0030855623) fix: use 'control-plane' Kubernetes node label
* [`ac90f86`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/ac90f865c3c21c71716a51c4be5138aeb86a813a) fix: stop reporting negative unavailable replicas
* [`678aad5`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/678aad59da46722d3676321d1e37e12484c79e1f) feat: introduce 'OnDelete' rollout strategy type
* [`f3ff7ad`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f3ff7ad82e541aedea34b49cf29bae8b68938631) fix: fallback to ExternalIP for boostrap if no InternalIP is found
* [`d8b6d34`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d8b6d3441b58a557fadc3a64e8e6fc44382272fd) feat: update CABPT to 0.5.4, Talos to 1.1.0
* [`86d8ebf`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/86d8ebf64b7b66da81edf3c2aeb2eb716b0f6c82) fix: tcp webhook resource name and version
* [`466b501`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/466b5011f1cec48514a2f2317c0de4dce8c007fd) docs: add top level CAPI diagram with CACPPT role in it
* [`3cdfa0e`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/3cdfa0eff73e7a23363699263bc276260255ea48) fix: mark control plane as initialized as soon as endpoints are ready
* [`04b0570`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/04b05702289ac99f72964f170f77e935ef0b7f3c) feat: support `TalosControlPlane` rolling upgrade
* [`40a0174`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/40a0174b19bbc3a84129636cb1e2fd2b43f85f77) fix: skip nodes with empty hostname on etcd audit
* [`f530a1e`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f530a1ea27e1c84711444c11d341ab989ed36618) refactor: use cached client tracker in the provider
* [`e1bf749`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e1bf7495f90de6723faf349754f194c4b7201b1a) feat: update for Talos 1.0
* [`7d43ba8`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/7d43ba8954f05cf1f4db4111031b6504c58ce47f) docs: add note for clusterctl rename bug
* [`7a0436d`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/7a0436d3e24b2241d048620fe10c1008d6906cc8) chore: rename github organization to siderolabs
* [`6f1b876`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6f1b87654f67e0a4f4b68fafeac04cc481c2459b) docs: update README.md
* [`a0b8ea4`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a0b8ea4e74575067047e32b1c4ec3149e8fd5daf) fix: get talosconfig from secrets instead of talosconfig resources
* [`d6d9c02`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/d6d9c022a5f9253f201e17717d1abc703076da19) chore: bump cert-manager to v1
* [`da3b925`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/da3b92568827f56894c7835817cabf5f2f97da2c) feat: update CABPT to 0.5.2
* [`6c6b810`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6c6b810b5f6884e7aba7426677b3c967063087c5) fix: fall back to old scheme of getting talsoconfig for older templates
* [`f3cba54`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/f3cba54e1f3f62116e728023731e0f4a6ad5a6a1) refactor: change reconcile loop flow
* [`c2d7edf`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/c2d7edfa0b63ca222d38f7f0827a59229340a0ba) fix: avoid long backoff when trying to bootstrap the cluster
* [`698e669`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/698e6690ba8ca2a19b807ed4d451ab718ee13889) fix: patch the status and use APIReader to get resource
* [`e0041f6`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/e0041f6567a61a388f5e69769fe28924e4f4fe7f) fix: ensure that bootstrap is called only a single time
* [`65043b7`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/65043b7cf85407e9e4683dbda1d96083d9e1de45) test: update templates to v1beta1
</p>
</details>

### Dependency Changes

* **github.com/coreos/go-semver**                                 v0.3.0 -> v0.3.1
* **github.com/go-logr/logr**                                     v0.4.0 -> v1.2.3
* **github.com/gobuffalo/flect**                                  v1.0.2 **_new_**
* **github.com/onsi/gomega**                                      v1.16.0 -> v1.27.5
* **github.com/siderolabs/capi-utils**                            835519e95d9c **_new_**
* **github.com/siderolabs/cluster-api-bootstrap-provider-talos**  v0.5.6 **_new_**
* **github.com/siderolabs/crypto**                                v0.4.0 **_new_**
* **github.com/siderolabs/go-retry**                              v0.3.2 **_new_**
* **github.com/siderolabs/talos**                                 v1.3.5 **_new_**
* **github.com/siderolabs/talos/pkg/machinery**                   v1.4.0 **_new_**
* **github.com/stretchr/testify**                                 v1.7.0 -> v1.8.2
* **google.golang.org/grpc**                                      v1.41.0 -> v1.54.0
* **gopkg.in/typ.v4**                                             v4.2.0 **_new_**
* **gopkg.in/yaml.v3**                                            496545a6307b -> v3.0.1
* **k8s.io/api**                                                  v0.22.2 -> v0.26.1
* **k8s.io/apiextensions-apiserver**                              v0.26.1 **_new_**
* **k8s.io/apimachinery**                                         v0.22.2 -> v0.26.1
* **k8s.io/apiserver**                                            v0.22.2 -> v0.26.1
* **k8s.io/client-go**                                            v0.22.2 -> v0.26.1
* **k8s.io/klog/v2**                                              v2.90.1 **_new_**
* **k8s.io/utils**                                                cb0fa318a74b -> a36077c30491
* **sigs.k8s.io/cluster-api**                                     v1.0.0 -> v1.4.1
* **sigs.k8s.io/controller-runtime**                              v0.10.2 -> v0.14.6

Previous release can be found at [v0.4.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.4.0)

## [CAPI Control Plane Provider Talos 0.4.0-alpha.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.4.0-alpha.0) (2021-11-10)

Welcome to the v0.4.0-alpha.0 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### CAPI v1beta1

This release of CACPPT brings compatibility with CAPI v1beta1.


### Contributors

* Artem Chernyshev
* Andrey Smirnov
* Spencer Smith

### Changes
<details><summary>3 commits</summary>
<p>

* [`bbe8822`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/bbe88224359300a829aae84cd842d0be5ab7d372) release(v0.4.0-alpha.0): prepare release
* [`b8db449`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/b8db4492d55f910e8a7d2a3b69ab08740963683e) fix: properly pick talos client configuration
* [`61fb582`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/61fb5826391e4434b64619f0590683f7fa7b82b6) feat: support clusterapi v1beta1
</p>
</details>

### Changes from talos-systems/capi-utils
<details><summary>5 commits</summary>
<p>

* [`144451c`](https://github.com/talos-systems/capi-utils/commit/144451cdef39bf6aed0cf1395ff69f9ce0496243) feat: switch to CAPI v1beta1
* [`151aac2`](https://github.com/talos-systems/capi-utils/commit/151aac243655ecf5ac82fde99db1d11795f4c14c) fix: properly define calico version
* [`658f48a`](https://github.com/talos-systems/capi-utils/commit/658f48a2034f991278ba7eeebccb3519dc1ee30a) feat: support getting cluster template files by http urls
* [`e0cadf5`](https://github.com/talos-systems/capi-utils/commit/e0cadf51e3dec7f7af7acfc533233365e01860a1) feat: add method to fetch a k8s client
* [`b018ea2`](https://github.com/talos-systems/capi-utils/commit/b018ea29c13a09ae2fdb2a071c5b7c8bd626bb50) feat: add ability to pass custom `Proxy` implementation in clusterapi
</p>
</details>

### Changes from talos-systems/cluster-api-bootstrap-provider-talos
<details><summary>6 commits</summary>
<p>

* [`2a4115f`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/2a4115f1211a20e5058a7b0430c4dc4081acfcfe) release(v0.5.0-alpha.0): prepare release
* [`d124c07`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/d124c072c9db8d402b353a73646d2d197bae76a4) docs: update README with usage and compatibility matrix
* [`20792f3`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/20792f345b7ff3c8ffa9d65c9ca8dcab1932f49e) feat: generate talosconfig as a secret with proper endpoints
* [`abd206f`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/abd206fd8a98f5478f8ffd0f8686e32be3b7defe) feat: update to CAPI v1.0.x contract (v1beta1)
* [`b7faf9e`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/b7faf9e730b7c9f50ffa94be194ddcf908708a2c) feat: update Talos machinery to 0.13.0
* [`04742b9`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/04742b96bf757413c88d0f15bee91679644f0337) feat: import fixes/updates from kubeadm bootstrap provider
</p>
</details>

### Dependency Changes

* **github.com/onsi/gomega**                                         v1.15.0 -> v1.16.0
* **github.com/talos-systems/capi-utils**                            b2f8f83d3df6 -> 144451cdef39
* **github.com/talos-systems/cluster-api-bootstrap-provider-talos**  v0.4.0-alpha.0 -> v0.5.0-alpha.0
* **google.golang.org/grpc**                                         v1.40.0 -> v1.41.0
* **k8s.io/api**                                                     v0.22.1 -> v0.22.2
* **k8s.io/apimachinery**                                            v0.22.1 -> v0.22.2
* **k8s.io/apiserver**                                               v0.22.1 -> v0.22.2
* **k8s.io/client-go**                                               v0.22.1 -> v0.22.2
* **k8s.io/utils**                                                   bdf08cb9a70a -> cb0fa318a74b
* **sigs.k8s.io/cluster-api**                                        v0.4.3 -> v1.0.0
* **sigs.k8s.io/controller-runtime**                                 v0.9.7 -> v0.10.2

Previous release can be found at [v0.3.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.3.0)

## [CAPI Control Plane Provider Talos 0.3.0-alpha.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.3.0-alpha.0) (2021-10-01)

Welcome to the v0.3.0-alpha.0 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### CAPI v1alpha4

This release of CACPPT brings compatibility with CAPI v1alpha4.


### Contributors

* Andrey Smirnov
* Artem Chernyshev
* Gerard de Leeuw
* Spencer Smith

### Changes
<details><summary>1 commit</summary>
<p>

* [`48d834b`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/48d834b5dfb364b8e9ae2269771e41a2dc646692) feat: support CAPI v1alpha4
</p>
</details>

### Changes since v0.3.0
<details><summary>1 commit</summary>
<p>

* [`48d834b`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/48d834b5dfb364b8e9ae2269771e41a2dc646692) feat: support CAPI v1alpha4
</p>
</details>

### Changes from talos-systems/capi-utils
<details><summary>2 commits</summary>
<p>

* [`b2f8f83`](https://github.com/talos-systems/capi-utils/commit/b2f8f83d3df6a7cd0308ae724d7423280c6924a8) feat: update cluster API library to the latest version
* [`f2a34fd`](https://github.com/talos-systems/capi-utils/commit/f2a34fdddec066097e346c144bb8660398a5e69d) chore: do not rely on ENV variables to configure CAPI client
</p>
</details>

### Changes from talos-systems/cluster-api-bootstrap-provider-talos
<details><summary>5 commits</summary>
<p>

* [`548b7fb`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/548b7fbd38b89b9790a0daa2380fddb34157cdd5) release(v0.4.0-alpha.0): prepare release
* [`442ee41`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/442ee41bafb2a912e49928c5d61f52c4c61a2593) test: don't set the talosconfig owner ref to the machine
* [`8c7fec8`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/8c7fec8e373bd12609f6274d79ca07d187212d91) fix: don't write incomplete `<cluster>-ca` secret for configtype none
* [`f46c83d`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/f46c83d328ee44db2ccb5eef67b366cc73c13319) feat: bump Talos machinery to 0.12.3
* [`7b760cf`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/7b760cf69ecab93200821dded931171657a5dedc) feat: support CAPI v1alpha4
</p>
</details>

### Dependency Changes

* **github.com/onsi/gomega**                                         v1.14.0 -> v1.15.0
* **github.com/talos-systems/capi-utils**                            9587089e8425 -> b2f8f83d3df6
* **github.com/talos-systems/cluster-api-bootstrap-provider-talos**  v0.3.0 -> v0.4.0-alpha.0
* **github.com/talos-systems/talos/pkg/machinery**                   7e63e43eb399 -> v0.12.3
* **k8s.io/api**                                                     v0.17.9 -> v0.21.4
* **k8s.io/apimachinery**                                            v0.17.9 -> v0.21.4
* **k8s.io/apiserver**                                               v0.17.9 -> v0.21.4
* **k8s.io/client-go**                                               v0.17.9 -> v0.21.4
* **k8s.io/utils**                                                   6e3d28b6ed19 -> bdf08cb9a70a
* **sigs.k8s.io/cluster-api**                                        v0.3.23 -> v0.4.3
* **sigs.k8s.io/controller-runtime**                                 v0.5.14 -> v0.9.7

Previous release can be found at [v0.2.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.2.0)

## [CAPI Control Plane Provider Talos 0.2.0-alpha.0](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.2.0-alpha.0) (2021-09-23)

Welcome to the v0.2.0-alpha.0 release of CAPI Control Plane Provider Talos!  
*This is a pre-release of CAPI Control Plane Provider Talos*



Please try out the release binaries and report any issues at
https://github.com/talos-systems/cluster-api-control-plane-provider-talos/issues.

### CAPI v1alpha3

This release of CACPPT is compatible with CAPI v1alpha3 (v0.3.x).
Next release of CACPPT will bring compatibility with CAPI v1alpha4 (v0.4.x).


### Scaling Fixes

Control plane scaling up and down now runs slower but is more reliable.


### Contributors

* Artem Chernyshev
* Alexey Palazhchenko
* Andrey Smirnov
* Andrey Smirnov
* Spencer Smith
* Alexey Palazhchenko
* Andrey Smirnov
* Spencer Smith

### Changes
<details><summary>9 commits</summary>
<p>

* [`701511f`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/701511f2539bfb653e42295b08b05ddc49ae36b1) release(v0.2.0-alpha.0): prepare release
* [`8b52b8a`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/8b52b8addd9fa4235c542b0b8554a76f5c76a643) chore: update go to 1.17
* [`86d679a`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/86d679a44e543789474c0b8edaf435a764f7dd2e) chore: update cabpt to v0.3.0
* [`a616f4b`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/a616f4b4bd3b208595cd102eb9e32c8a31b95e18) test: add machine removal test
* [`6ad6aac`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/6ad6aac1315ad5bc8e1264af6162863418cdb280) test: implement scale up and down tests and fix found issues
* [`9435b12`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/9435b1247f010bee00b4a8e4dc592121a0eb2449) chore: add e2e test running on AWS infra
* [`4c7d42c`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/4c7d42caf79ca209f5cda84db2eb712433d3c68b) chore: update bootstrap provider
* [`119b969`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/119b969be2fe152a0e8a63d189563deed55110b4) fix: clean up couple small issues in the etcd member audit code
* [`9be7b88`](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/commit/9be7b88bf4a14aec584fe68561c3fda3fbeaf990) chore: update bootstrap provider to stable release
</p>
</details>

### Changes from talos-systems/capi-utils
<details><summary>15 commits</summary>
<p>

* [`9587089`](https://github.com/talos-systems/capi-utils/commit/9587089e8425e11ef34d00c33b38b1d3c1710b42) feat: add API method to get CAPI version
* [`3053852`](https://github.com/talos-systems/capi-utils/commit/3053852b107c9dd0a82340accc98b798abd6160c) chore: update go mod to remove requires
* [`2e0c2fe`](https://github.com/talos-systems/capi-utils/commit/2e0c2fe20b78c10d8af6f62662063ae2c41124c9) feat: allow for specifying namespace in infra providers
* [`e5fdc2a`](https://github.com/talos-systems/capi-utils/commit/e5fdc2a068ac8bfed8effdd33e717aa3f97a62a9) feat: enable builds of darwin/windows
* [`028c7d3`](https://github.com/talos-systems/capi-utils/commit/028c7d3c025764260fb37ae5618c59122027640d) fix: call sync until number of replicas != actual replicas
* [`0fbad9a`](https://github.com/talos-systems/capi-utils/commit/0fbad9a4d06661e7fc8816d98663a349f4bde936) fix: sync talos config and nodes list after scaling
* [`c1830ba`](https://github.com/talos-systems/capi-utils/commit/c1830ba4aada30e9b968b456620526bf35c73190) feat: support scaling cluster nodes up and down
* [`5e78193`](https://github.com/talos-systems/capi-utils/commit/5e78193aff23909ec8516fad8a02f077d57d5ad5) feat: add ability to detect CAPI version and installed infra providers
* [`c20b1a8`](https://github.com/talos-systems/capi-utils/commit/c20b1a80b4277c1729d0b5d4972aa2794203e83c) fix: do CAPI init once if several infra providers are defined
* [`83353b6`](https://github.com/talos-systems/capi-utils/commit/83353b6b16d0ebc813ac43f45f2a18a1f451e016) fix: remove lots of unused indirect dependencies
* [`9a6b78a`](https://github.com/talos-systems/capi-utils/commit/9a6b78a78edbbcb662f349ede1d66c0b1326a4d0) chore: move provider creation code to the common method
* [`c2adaee`](https://github.com/talos-systems/capi-utils/commit/c2adaee0629a0b73565a0a67ccb4b393c32f6063) feat: add `DestroyCluster` function
* [`81aabe0`](https://github.com/talos-systems/capi-utils/commit/81aabe04803fa529ce73c2dbf49dc3f83394c66d) feat: support bootstrapping AWS clusters
* [`64a30e7`](https://github.com/talos-systems/capi-utils/commit/64a30e7fcd5f6fc488f70b8f8b08548a1a959199) feat: add the code for bootstrapping CAPI using kubeconfig
* [`6f52762`](https://github.com/talos-systems/capi-utils/commit/6f527622e0ae356ddbc59622bd673a8071650304) Initial commit
</p>
</details>

### Changes from talos-systems/cluster-api-bootstrap-provider-talos
<details><summary>20 commits</summary>
<p>

* [`1122f4c`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/1122f4c4e47ccf1f83ebccf24daf98e9f2124335) release(v0.3.0): prepare release
* [`3147ba4`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/3147ba4fe57b88975133c598c226ff4e397efb44) release(v0.3.0-alpha.1): prepare release
* [`977121a`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/977121ad14dc0637f7c4282e69a4ee26e28372d4) fix: construct properly data secret name
* [`f8c75c8`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/f8c75c89c4653de30165fb1538e906256a4eec66) fix: update metadata.yaml for v0.3 of CABPT
* [`db60f9e`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/db60f9eb0697c4949be9c00cf8dc7787d383bad2) release(v0.3.0-alpha.0): prepare release
* [`755a2dd`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/755a2dd90c3668db89f8eae14f60db4564764475) fix: update Talos machinery to 0.12, fix secrets persistence
* [`f91b032`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/f91b032935776c1224f824cc860bfa4df5e220b1) fix: use bootstrap data secret names
* [`6bff239`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/6bff2393840655c2361def455b601511b86ba71f) chore: use Go 1.17
* [`56fb73b`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/56fb73b53f41b91b12ba2b3c331d7a04b7263a17) test: add test for the second machine
* [`e5b7738`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/e5b773833120fdd7ca4d57e0a0a4fe781495bf7e) test: add more tests
* [`bc4105d`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/bc4105d9e8366d4e840705a6cecfbc81bdcca00a) test: wait for CAPI availability
* [`c82b8ab`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/c82b8ab47bca5313cb96df1b70de0914da285331) chore: make versions configurable
* [`5594c96`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/5594c96daa55fb9fc9af585e8f2fc26551ce9bb5) chore: use codecov uploader from build-container
* [`cced038`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/cced038257d3eec5b7c48bc524de5165b5734496) chore: fix license headers
* [`7b5dc51`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/7b5dc51e83a54a1f5fa707c66a296ca9514c8722) chore: do not run tests on ARM
* [`d6258cf`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/d6258cf21778149a254d9669b03ac10bae9e0955) chore: improve tests runner
* [`c6ce363`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/c6ce36375ef145760647c632d64a9a3c93574e4b) chore: sign Drone CI configuration
* [`ad592d1`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/ad592d16fa8397f88a28e6a4151bc64b0a1c097d) chore: add basic integration test
* [`9fb0d07`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/9fb0d07ca4d2e8333b0b61ee0fe0ba3e6660489f) chore: add missing LICENSE file
* [`acf18d2`](https://github.com/talos-systems/cluster-api-bootstrap-provider-talos/commit/acf18d2bb09aab64687c1fccf1e628ef76e9cff8) chore: update machinery to v0.11.3
</p>
</details>

### Changes from talos-systems/go-retry
<details><summary>8 commits</summary>
<p>

* [`c78cc95`](https://github.com/talos-systems/go-retry/commit/c78cc953d9e95992575305b4e8648392c6c9b9e6) fix: implement `errors.Is` for all errors in the set
* [`7885e16`](https://github.com/talos-systems/go-retry/commit/7885e16b2cb0267bcc8b07cdd0eced14e8005864) feat: add ExpectedErrorf
* [`3d83f61`](https://github.com/talos-systems/go-retry/commit/3d83f6126c1a3a238d1d1d59bfb6273e4087bdac) feat: deprecate UnexpectedError
* [`b9dc1a9`](https://github.com/talos-systems/go-retry/commit/b9dc1a990133dd3399549b4ea199759bdfe58bb8) feat: add support for `context.Context` in Retry
* [`8c63d29`](https://github.com/talos-systems/go-retry/commit/8c63d290a6884095ea2e754c52e575603abe4bc0) fix: correctly implement error interfaces on wrapped errors
* [`752f081`](https://github.com/talos-systems/go-retry/commit/752f081252cfef6106151dc285fcbe4849ab0a0c) feat: add an option to log errors being retried
* [`073067b`](https://github.com/talos-systems/go-retry/commit/073067bd95a70e9b0a2a8d07d33311be69c24923) feat: copy initial version from talos-systems/talos
* [`c7968c5`](https://github.com/talos-systems/go-retry/commit/c7968c54b4b1743d14dedce51431bf6e79a67a4f) Initial commit
</p>
</details>

### Dependency Changes

* **github.com/coreos/go-semver**                                    v0.3.0 **_new_**
* **github.com/go-logr/logr**                                        v0.1.0 -> v0.4.0
* **github.com/google/uuid**                                         v1.1.2 **_new_**
* **github.com/onsi/ginkgo**                                         v1.15.0 -> v1.16.4
* **github.com/onsi/gomega**                                         v1.10.1 -> v1.14.0
* **github.com/stretchr/testify**                                    v1.7.0 **_new_**
* **github.com/talos-systems/capi-utils**                            9587089e8425 **_new_**
* **github.com/talos-systems/cluster-api-bootstrap-provider-talos**  v0.2.0 -> v0.3.0
* **github.com/talos-systems/go-retry**                              v0.3.1 **_new_**
* **github.com/talos-systems/talos/pkg/machinery**                   828772cec9a3 -> 7e63e43eb399
* **google.golang.org/grpc**                                         v1.40.0 **_new_**
* **gopkg.in/yaml.v3**                                               496545a6307b **_new_**
* **sigs.k8s.io/cluster-api**                                        v0.3.12 -> v0.3.23

Previous release can be found at [v0.1.1](https://github.com/talos-systems/cluster-api-control-plane-provider-talos/releases/tag/v0.1.1)


<a name="v0.1.0-alpha.13"></a>
## [v0.1.0-alpha.13](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.12...v0.1.0-alpha.13) (2021-05-14)

### Chore

* rework build, move to ghcr.io, build for arm64/amd64

### Fix

* back down resource requests


<a name="v0.1.0-alpha.12"></a>
## [v0.1.0-alpha.12](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.11...v0.1.0-alpha.12) (2021-02-18)

### Fix

* update resources for deployment
* use Talos API client correctly (wrapped version)

### Release

* **v0.1.0-alpha.12:** prepare release


<a name="v0.1.0-alpha.11"></a>
## [v0.1.0-alpha.11](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.10...v0.1.0-alpha.11) (2021-02-17)

### Feat

* support talosVersion in TalosControlPlane CRD

### Release

* **v0.1.0-alpha.11:** prepare release


<a name="v0.1.0-alpha.10"></a>
## [v0.1.0-alpha.10](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.9...v0.1.0-alpha.10) (2020-12-10)

### Fix

* update initialization for CAPI v0.3.11

### Release

* **v0.1.0-alpha.10:** prepare release


<a name="v0.1.0-alpha.9"></a>
## [v0.1.0-alpha.9](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.8...v0.1.0-alpha.9) (2020-12-03)

### Feat

* update imported bootstrap provider package

### Release

* **v0.1.0-alpha.9:** prepare release


<a name="v0.1.0-alpha.8"></a>
## [v0.1.0-alpha.8](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.7...v0.1.0-alpha.8) (2020-10-20)

### Chore

* update talos machinery v0.7.0-alpha.7

### Release

* **v0.1.0-alpha.8:** prepare release


<a name="v0.1.0-alpha.7"></a>
## [v0.1.0-alpha.7](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.6...v0.1.0-alpha.7) (2020-10-16)

### Fix

* address scale down issues

### Release

* **v0.1.0-alpha.7:** prepare release


<a name="v0.1.0-alpha.6"></a>
## [v0.1.0-alpha.6](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.5...v0.1.0-alpha.6) (2020-10-13)

### Fix

* ensure we handle finalizer removal properly

### Release

* **v0.1.0-alpha.6:** prepare release


<a name="v0.1.0-alpha.5"></a>
## [v0.1.0-alpha.5](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.4...v0.1.0-alpha.5) (2020-10-08)

### Chore

* update image pull policy

### Fix

* leave etcd on scale down
* remove requeue time
* scale down the control plane

### Release

* **v0.1.0-alpha.5:** prepare release


<a name="v0.1.0-alpha.4"></a>
## [v0.1.0-alpha.4](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.3...v0.1.0-alpha.4) (2020-09-23)

### Fix

* ensure talosconfigs are created w/o controller=true in ownerref

### Release

* **v0.1.0-alpha.4:** prepare release


<a name="v0.1.0-alpha.3"></a>
## [v0.1.0-alpha.3](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.2...v0.1.0-alpha.3) (2020-09-22)

### Fix

* ensure cleanup happens properly

### Release

* **v0.1.0-alpha.3:** prepare release


<a name="v0.1.0-alpha.2"></a>
## [v0.1.0-alpha.2](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.1...v0.1.0-alpha.2) (2020-07-21)

### Fix

* ensure we select a failure domain for clusters that support it

### Release

* **v0.1.0-alpha.2:** prepare release


<a name="v0.1.0-alpha.1"></a>
## [v0.1.0-alpha.1](https://github.com/talos-systems/talos/compare/v0.1.0-alpha.0...v0.1.0-alpha.1) (2020-07-17)

### Chore

* add readme info

### Fix

* ensure machines get proper labels
* ensure infra templates get labeled

### Release

* **v0.1.0-alpha.1:** prepare release
