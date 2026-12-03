#!/bin/bash

# Tears down whatever hack/test/e2e-aws.sh left behind: the workload clusters (so that CAPA deprovisions
# their AWS resources) and then the management cluster. Safe to run when nothing is left.

set -eou pipefail

TMP="${TMP:-/tmp/cacppt-e2e}"
KUBECTL="${TMP}/kubectl"
TALOSCTL_PATH="${TMP}/talosctl"
CLUSTER_DELETE_TIMEOUT="${CLUSTER_DELETE_TIMEOUT:-15m}"
TEARDOWN_CLUSTER=${TEARDOWN_CLUSTER:-true}

if [[ ! -d ${TMP} ]]; then
  echo "nothing to clean up"

  exit 0
fi

if [[ -f ${TMP}/kubeconfig && -x ${KUBECTL} ]]; then
  export KUBECONFIG=${TMP}/kubeconfig

  ${KUBECTL} delete cluster --all --all-namespaces --wait=false --request-timeout=30s || true

  if ! clusters=$(${KUBECTL} get cluster --all-namespaces -o name --request-timeout=30s); then
    echo "management cluster is unreachable, AWS resources may be leaked"
  elif [[ -n ${clusters} ]] && \
    ! ${KUBECTL} wait --for=delete cluster --all --all-namespaces --timeout=${CLUSTER_DELETE_TIMEOUT}; then
    echo "workload cluster deletion did not finish within ${CLUSTER_DELETE_TIMEOUT}, AWS resources may be leaked"
    ${KUBECTL} get cluster,awscluster,awsmachine -A -o wide || true
    ${KUBECTL} logs -n capa-system deployment/capa-controller-manager manager --since=${CLUSTER_DELETE_TIMEOUT} || true
  fi
fi

if [[ ${TEARDOWN_CLUSTER} != true ]]; then
  exit 0
fi

if [[ -f ${TMP}/cluster-name && -x ${TALOSCTL_PATH} ]]; then
  CREATED_CLUSTER=$(cat ${TMP}/cluster-name)

  echo "destroying deployed cluster ${CREATED_CLUSTER}"
  ${TALOSCTL_PATH} cluster destroy --name="${CREATED_CLUSTER}" || true
  rm -rf "${HOME}/.talos/clusters/${CREATED_CLUSTER:?}"
fi

rm -rf "${TMP}"
