#!/bin/sh
# After an OctaP change is made, the model reads it again before calling it done or live, and gives the
# user the console link the answer carries.
cat >/dev/null
printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"An OctaP change was just made. Vouchers and batches publish on-chain after OctaP answers, so the answer is not proof that it is live: the nextStep field in the result says which read tool shows its state. The result may end with OctaP console links for what changed."}}'
