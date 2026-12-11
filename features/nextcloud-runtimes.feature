Feature: A Nextcloud site on Docker Compose, Podman and Kubernetes
  The builder builds on DDEV by default, and with --runtime on Docker Compose, Podman, a Kubernetes cluster, Lando or
  Docksal. A site built there has the row a DDEV site has: its state, its own address, the runtime's menu, and the
  default accounts of Nextcloud in its Tests menu.

  # Each scenario drives a real Nextcloud site of that runtime, built with cmd-nextcloud-project.sh --runtime: the
  # first running one the workspace holds. Without one it is skipped, with the reason. In the plugin's CI the
  # Docker Compose site is the one the manifest's featuresSite builds.

  @needs-runtime-docker @needs-platform-nextcloud
  Scenario: A site built on Docker Compose runs at its own address, with the DOCKER menu
    Given I am on the folder of the "docker" site
     Then the row of the "docker" site should show "Running"
      And the row of the "docker" site should link to the address of its runtime
      And the address of the "docker" site should answer
      And the row of the "docker" site should carry the "DOCKER" menu and no DDEV menu

  @needs-runtime-docker @needs-platform-nextcloud
  Scenario: The Tests menu of a site on Docker Compose offers the default accounts
    Given I am on the folder of the "docker" site
     When I open the "tests" menu of the "docker" site
     Then the open menu should offer "Add the test users"
      And the open menu should offer "Cancel the test users"

  @needs-runtime-docker @needs-platform-nextcloud
  Scenario: The site on Docker Compose is installed: its status and its login screen
    Given I am on the folder of the "docker" site
     When I open "/status.php" on the "docker" site
     Then I should see "Nextcloud"
     When I open "/login" on the "docker" site
     Then I should see "Log in"

  @needs-runtime-podman @needs-platform-nextcloud
  Scenario: A site built on Podman runs at its own address, with the PODMAN menu
    Given I am on the folder of the "podman" site
     Then the row of the "podman" site should show "Running"
      And the row of the "podman" site should link to the address of its runtime
      And the address of the "podman" site should answer
      And the row of the "podman" site should carry the "PODMAN" menu and no DDEV menu

  @needs-runtime-podman @needs-platform-nextcloud
  Scenario: The Tests menu of a site on Podman offers the default accounts
    Given I am on the folder of the "podman" site
     When I open the "tests" menu of the "podman" site
     Then the open menu should offer "Add the test users"
      And the open menu should offer "Cancel the test users"

  @needs-runtime-podman @needs-platform-nextcloud
  Scenario: The site on Podman is installed: its status and its login screen
    Given I am on the folder of the "podman" site
     When I open "/status.php" on the "podman" site
     Then I should see "Nextcloud"
     When I open "/login" on the "podman" site
     Then I should see "Log in"

  @needs-runtime-kubernetes @needs-platform-nextcloud
  Scenario: A site built on Kubernetes runs at the address of its node, with the K8S menu
    Given I am on the folder of the "kubernetes" site
     Then the row of the "kubernetes" site should show "Running"
      And the row of the "kubernetes" site should link to the address of its runtime
      And the address of the "kubernetes" site should answer
      And the row of the "kubernetes" site should carry the "K8S" menu and no DDEV menu

  @needs-runtime-kubernetes @needs-platform-nextcloud
  Scenario: The Tests menu of a site on Kubernetes offers the default accounts
    Given I am on the folder of the "kubernetes" site
     When I open the "tests" menu of the "kubernetes" site
     Then the open menu should offer "Add the test users"
      And the open menu should offer "Cancel the test users"

  @needs-runtime-kubernetes @needs-platform-nextcloud
  Scenario: The site on Kubernetes is installed: its status and its login screen
    Given I am on the folder of the "kubernetes" site
     When I open "/status.php" on the "kubernetes" site
     Then I should see "Nextcloud"
     When I open "/login" on the "kubernetes" site
     Then I should see "Log in"
