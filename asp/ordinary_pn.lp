% =====================================================
% Ordinary Petri Net encoder in ASP.
% Adapted from Anwar, Baral, Inoue (TPLP 2013),
% "Encoding Petri Nets in Answer Set Programming for
%  Simulation Based Reasoning", arXiv:1306.3542.
%
% Uses interleaving firing semantics (footnote 9 variant:
% rules a5', a6' replacing default set firing semantics).
% This matches the SMT BMC encoder for fair comparison.
%
% Expected facts (provided by asp_writer.py):
%   place(P).
%   trans(T).
%   ptarc(P, T, W).     % input arc, weight W
%   tparc(T, P, W).     % output arc, weight W
%   holds(P, M0, 0).    % initial marking
%   time(0..k).
%   num(0..N).
% =====================================================

% --- Enabledness (rules e1, e2) ---
notenabled(T, TS) :-
    ptarc(P, T, N), holds(P, Q, TS), Q < N,
    place(P), trans(T), time(TS), num(N), num(Q).

enabled(T, TS) :- trans(T), time(TS), not notenabled(T, TS).

% --- Firing choice (rule a1) ---
{ fires(T, TS) } :- enabled(T, TS), trans(T), time(TS).

% --- Interleaving semantics (rules a5', a6' from footnote 9) ---
more_than_one_fires :- fires(T1, TS), fires(T2, TS), T1 != T2, time(TS).
:- more_than_one_fires.

% --- Token flow (rules r1, r2) ---
add(P, Q, T, TS) :- fires(T, TS), tparc(T, P, Q), time(TS).
del(P, Q, T, TS) :- fires(T, TS), ptarc(P, T, Q), time(TS).

% --- Aggregates (rules r3, r4) ---
tot_incr(P, QQ, TS) :-
    QQ = #sum { Q,T : add(P, Q, T, TS) },
    time(TS), num(QQ), place(P).

tot_decr(P, QQ, TS) :-
    QQ = #sum { Q,T : del(P, Q, T, TS) },
    time(TS), num(QQ), place(P).

% --- Marking update (rule r5) ---
holds(P, Q, TS+1) :-
    holds(P, Q1, TS), tot_incr(P, Q2, TS), tot_decr(P, Q3, TS),
    Q = Q1 + Q2 - Q3,
    place(P), num(Q), num(Q1), num(Q2), num(Q3),
    time(TS), time(TS+1).

% --- Output ---
#show fires/2.
#show holds/3.