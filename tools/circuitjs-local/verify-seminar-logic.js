'use strict';

const assert = require('node:assert/strict');

const validSequence = [8, 9, 10, 11, 12, 0, 1, 2, 3, 4];
const validStates = new Set(validSequence);
const recoveryTargets = new Map([[5, 10], [6, 10], [7, 8], [13, 2], [14, 2], [15, 0]]);
const lampSchedule = [
  { states: [0, 1, 2, 3], lit: ['acRed', 'bdGreen'] },
  { states: [4, 5, 6, 7], lit: ['acRed', 'bdYellow'] },
  { states: [8, 9, 10, 11], lit: ['acGreen', 'bdRed'] },
  { states: [12, 13, 14, 15], lit: ['acYellow', 'bdRed'] },
];

function bit(state, index) {
  return (state >> index) & 1;
}

function jkNext(q, j, k) {
  return (j && !q) || (!k && q) ? 1 : 0;
}

function nextState(state) {
  const q3 = bit(state, 3);
  const q2 = bit(state, 2);
  const q1 = bit(state, 1);
  const q0 = bit(state, 0);

  const n3 = jkNext(q3, q2, q2);
  const n2 = jkNext(q2, q1 && q0, 1);
  const n1 = jkNext(q1, q0, q0);
  const n0 = jkNext(q0, !q2, 1);

  return (n3 << 3) | (n2 << 2) | (n1 << 1) | n0;
}

function decoder(state) {
  const q3 = bit(state, 3);
  const q2 = bit(state, 2);
  return {
    acGreen: Boolean(q3 && !q2),
    acYellow: Boolean(q3 && q2),
    acRed: Boolean(!q3),
    bdGreen: Boolean(!q3 && !q2),
    bdYellow: Boolean(!q3 && q2),
    bdRed: Boolean(q3),
  };
}

for (let index = 0; index < validSequence.length; index += 1) {
  const state = validSequence[index];
  const expected = validSequence[(index + 1) % validSequence.length];
  assert.equal(nextState(state), expected, `state ${state} must advance to ${expected}`);
}

const unusedStates = Array.from({ length: 16 }, (_, state) => state).filter(
  (state) => !validStates.has(state),
);
assert.deepEqual([...recoveryTargets.keys()], unusedStates);
for (const [state, expected] of recoveryTargets) {
  assert.ok(validStates.has(expected), `recovery target ${expected} must belong to the valid cycle`);
  assert.equal(nextState(state), expected, `unused state ${state} must recover to ${expected}`);
}

assert.deepEqual(lampSchedule.flatMap(({ states }) => states), Array.from({ length: 16 }, (_, state) => state));
for (const { states, lit } of lampSchedule) {
  for (const state of states) {
    const activeLights = Object.entries(decoder(state))
      .filter(([, active]) => active)
      .map(([light]) => light);
    assert.deepEqual(new Set(activeLights), new Set(lit), `state ${state} must select the specified A/C and B/D lamps`);
  }
}

console.log('PASS: 10 valid state transitions follow the 4-1-4-1 sequence.');
console.log('PASS: 6 unused states recover to their documented targets in one clock edge.');
console.log('PASS: the exact A/C and B/D lamp pair matches for all 16 decoder inputs.');
