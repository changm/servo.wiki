# Governance

The Servo project roughly follows the [Mozilla Module Owner](https://wiki.mozilla.org/Modules) guidelines at the project level. Module owners are @larsbergstrom and @metajack; peers are @pcwalton and @jdm.

# Reviewer priviledges

After demonstrated competence not only at writing code for a component of Servo, but also at reviewing code within that component, we will consider granting review / merge privileges to new members. If you would like to consider having these permissions, please bring it up with @larsbergstrom and @metajack, and they will verify with the current unofficial component owner before granting review / merge privilege.

All those with access are expected to abide by and will be held to Mozilla's Commit Access Requirements:
https://www.mozilla.org/en-US/about/governance/policies/commit/requirements/

# Review areas

While review priviledge is global to Servo and all its associated projects, it is expected that significant changes in key areas - particularly that are exposed to web content and could impact web compatibility! - are approved by one of the area owners. Those owners currently are:

* Content/DOM - jdm, manishearth, ms2ger
* Layout - simonsapin
* DevOps - edunham, jack, larsberg
* Graphics - gw, mrobinson, pcwalton
* Android/embedded - gw, larsberg, mbrubeck

## Dependencies

* Html5ever - nox, simonsapin

# All reviewers

The list of all reviewers' GitHub names is available at: https://github.com/servo/saltfs/blob/master/homu/cfg.toml#L29, which is the file that drives our installation of https://github.com/barosl/homu, our autolander and the only approved way to commit changes to the Servo repositories.



