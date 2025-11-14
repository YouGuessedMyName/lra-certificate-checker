import sys
import os
import re
from fractions import Fraction

certificate_dir = sys.argv[1]
epsilon = sys.argv[2] if len(sys.argv) > 2 else Fraction(1, 1000000)

def parse_mec_file(mec_file) -> list:
    row_grouped = []
    rowed = []
    with open(mec_file, 'r') as f:
        lines = f.readlines()
        for line in lines:
            str_nums = re.split('\t| ', line.replace(";", "").replace("(", "").replace(")", "").replace("\n", ""))
            nums = [Fraction(i) for i in str_nums if i != '']
            row_group, row_no, *row = nums
            row_group, row_no = int(row_group), int(row_no)
            if len(row_grouped) <= row_group:
                row_grouped.append([])
            row_grouped[row_group].append(row)
            rowed.append(row)
    return row_grouped, rowed

def parse_as_vector(cert_file) -> list:
    with open(cert_file, 'r') as f:
        lines = f.read().splitlines()
        return [Fraction(i) if (not (i == "minimize" or i == "maximize")) else i for i in lines]

def check_cert(row_grouped, rowed, state_rewards, action_rewards, objective, gain, certvec, filename) -> bool:
    row_counter = 0
    for sid, s_rows in enumerate(row_grouped):
        row_values = []
        for row in s_rows:
            non_zero_successors = {index: p for index, p in enumerate(row) if p > 0}
            assert len(non_zero_successors) > 0, f"In {filename}: State {sid} has a row {row_counter} with no successors!"
            successor_sum = sum([p * certvec[succ_id] for succ_id, p in non_zero_successors.items()])
            row_values.append(successor_sum + state_rewards[sid] + action_rewards[row_counter])
            row_counter += 1
        operator_result = max(row_values) if objective == 'maximize' else min(row_values)
        temp = certvec[sid]
        result = operator_result - temp
        if gain - epsilon > result or result > gain + epsilon:
            print(f"\nState {sid}: Expected {gain} +/- {epsilon}, got {result} (state number: {sid}, objective: {objective})")
            return False
    return True

for file in os.listdir(certificate_dir):
    filename = os.fsdecode(file)
    if filename.endswith("2.mec"):
        row_grouped, rowed = parse_mec_file(os.path.join(certificate_dir, filename))
        state_rewards = parse_as_vector(os.path.join(certificate_dir, filename.replace('.mec', '.srew')))
        action_rewards = parse_as_vector(os.path.join(certificate_dir, filename.replace('.mec', '.arew')))
        objective, gain, *certvec = parse_as_vector(os.path.join(certificate_dir, filename.replace('.mec', '.cert')))
        if not check_cert(row_grouped, rowed, state_rewards, action_rewards, objective, gain, certvec, filename):
            print(f"FAILED: certificate incorrect for {certificate_dir}/{filename}!")
            quit()
print(f"All certificates in directory \"{certificate_dir}\" are OK!")
