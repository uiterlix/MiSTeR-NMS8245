// Philips NMS 8245 MiSTer core: simulation tests, then the Quartus build.
//
// - Simulate: Verilator unit test of the board logic (sim/tb_core.cpp) and a
//   compile check of the full-system simulation (A-Z80 + core). The boot run
//   itself needs the copyrighted system ROM, so it is not run here.
// - Synthesize: Quartus Prime Lite 17.0.2 for Cyclone V, the version used for
//   MiSTer cores (no license needed). The image is ~3 GB: the first build on a
//   node spends a while pulling it. k3s pulls through the Docker Hub cache on
//   the home network (k3s/registries.yaml in the Jenkins repo).
//
// The RBF is archived as MSX-NMS8245_<date>-<commit>.rbf, the name the
// core has on the MiSTer.
pipeline {
  agent {
    kubernetes {
      yaml """
apiVersion: v1
kind: Pod
spec:
  containers:
  - name: verilator
    # Same Verilator version as used for development (older ones reject
    # constructs in the sources). The image's entrypoint is a wrapper script,
    # so it is replaced by sleep like the other containers.
    image: verilator/verilator:v5.044
    command:
    - sleep
    args:
    - 9999999
    resources:
      requests:
        cpu: "2"
        memory: 2Gi
      limits:
        memory: 4Gi
  - name: quartus
    image: theypsilon/quartus-lite-c5:17.0.2
    command:
    - sleep
    args:
    - 9999999
    # Same sizing as the HX20 core: the fitter peaks at ~2.5 GB, CPU is what
    # speeds a build up.
    resources:
      requests:
        cpu: "5"
        memory: 4Gi
      limits:
        memory: 6Gi
"""
    }
  }

  options {
    timeout(time: 90, unit: 'MINUTES')
    disableConcurrentBuilds()
    buildDiscarder(logRotator(numToKeepStr: '20', artifactNumToKeepStr: '10'))
  }

  environment {
    CORE_NAME    = 'NMS8245'               // Quartus project / revision
    RELEASE_NAME = 'MSX-NMS8245'   // core name on the MiSTer
  }

  stages {
    stage('Simulate') {
      steps {
        container('verilator') {
          sh '''
            set -e
            # The image is Ubuntu based; add the C++ toolchain if it lacks it.
            if ! command -v g++ >/dev/null || ! command -v make >/dev/null || [ ! -f /usr/include/zlib.h ]; then
              apt-get update -qq
              DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends \
                make g++ zlib1g-dev >/dev/null
            fi
            verilator --version

            make -C sim test
            make -C sim boot
          '''
        }
      }
    }

    stage('Synthesize') {
      steps {
        container('quartus') {
          sh '''
            set -e
            # Use quartus_sh from PATH, or find it in the usual install locations.
            if ! command -v quartus_sh >/dev/null 2>&1; then
              QBIN=$(ls -d /opt/*/*/quartus/bin /opt/*/quartus/bin /opt/*/*/*/quartus/bin 2>/dev/null | head -n 1)
              [ -n "$QBIN" ] || { echo "quartus_sh not found"; exit 1; }
              export PATH="$QBIN:$PATH"
            fi
            quartus_sh --version | head -n 3

            quartus_sh --flow compile "$CORE_NAME"
          '''
        }
      }
    }

    stage('Check timing') {
      steps {
        sh '''
          grep -E "^(Type|Slack)" "output_files/$CORE_NAME.sta.summary" | paste - - | sort -t: -k3 -n | head -n 5
        '''
        script {
          // Negative slack still gives a working core most of the time, but
          // should be looked at: mark the build unstable instead of failing it.
          def negative = sh(returnStatus: true,
                            script: "grep -q 'Slack : -' output_files/${env.CORE_NAME}.sta.summary") == 0
          if (negative) {
            unstable('Timing not met: negative slack in output_files/' + env.CORE_NAME + '.sta.summary')
          }
        }
      }
    }

    stage('Archive') {
      steps {
        sh '''
          STAMP="$(date +%Y%m%d)-$(git rev-parse --short HEAD)"
          mkdir -p dist
          cp "output_files/$CORE_NAME.rbf" "dist/${RELEASE_NAME}_${STAMP}.rbf"
        '''
        archiveArtifacts artifacts: 'dist/*.rbf', fingerprint: true
      }
    }
  }

  post {
    always {
      archiveArtifacts artifacts: 'output_files/*.summary, output_files/*.flow.rpt, output_files/*.map.rpt, output_files/*.sta.rpt',
                       allowEmptyArchive: true
    }
    success {
      echo "Core built: dist/${RELEASE_NAME}_<date>-<commit>.rbf"
    }
    failure {
      echo "Build failed, see the console log and output_files/*.rpt in the archived artifacts."
    }
  }
}
