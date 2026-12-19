#!/usr/bin/env bash
set -euo pipefail

mkdir -p results
java -version 2>&1 | tee results/versions.txt
mvn -version 2>&1 | tee -a results/versions.txt
mvn -B clean verify 2>&1 | tee results/mvn-verify-fixed.txt
cp target/site/jacoco/jacoco.csv results/jacoco-fixed.csv
mvn -B test-compile org.pitest:pitest-maven:mutationCoverage 2>&1 | tee results/pit-after.txt

echo "Check results/ and commit them in a pull request."
