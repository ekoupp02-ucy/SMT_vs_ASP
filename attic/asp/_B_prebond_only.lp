#include "general_rules.lp".
#include "forwardCycles_include.lp".

#const avoid_immediate_reverse=1.


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%																	%
%						OUT OF CAUSAL RULES							%
%																	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%ENABLED TRANSITIONS
enabledOC(T,TS) :- transHistory(T,H,TS), H>0,
                   not irreversible(T),
                   time(TS).

{reversesOC(T,TS)} :- enabledOC(T,TS), trans(T).



breakBond(P,Q1,Q2,TS) :- breakBond(P,Q2,Q1,TS).
preBond(T,Q1,Q2) :- ptarcb(_,T,Q1,Q2).
preBond(T,Q1,Q2) :- preBond(T,Q2,Q1).
breakBond(P,Q1,Q2,TS) :- holdsbonds(P,Q1,Q2,TS),
                         reversesOC(T,TS),
                         tparcb(T,_,Q1,Q2),
                         not preBond(T,Q1,Q2).



reversalUsesToken(T,Q,TS) :- tokenOutArc(T,_,Q), reversesOC(T,TS), time(TS).
%reversalUsesToken(T,Q1,TS) :- reversalUsesToken(T,Q,TS), connected(_,Q,Q1,TS), time(TS).


usesCommon(T,Q,TS) :- reversalUsesToken(T2,Q,TS),T!=T2,
                      tokenOutArc(T,_,Q), T!=T2,
                      transHistory(T,H,TS), H>0.

usesCommon(T,Q1,TS) :- usesCommon(T,Q,TS), connected(_,Q,Q1,TS).

lastTrans(T,Q,TS) :- H1=#max{H:usesCommon(T1,Q,TS), transHistory(T1,H,TS)},
                    transHistory(T,H1,TS), H1>0,
                    token(Q), time(TS).

% the reversing transition is the one the one with the highest history
lastTrans(T, Q, TS) :- reversalUsesToken(T, Q, TS),
                       transHistory(T, H, TS), H > 0,
                       tokenOutArc(T, _, Q), token(Q), time(TS),
                       H > #max{HH : usesCommon(T1,Q,TS), transHistory(T1,HH,TS) ; 0 : token(Q)}.

lastPlace(P,Q,TS) :- lastTrans(T,Q,TS), tokenOutArc(T,P,Q).
% AFTER

del(P,Q,TS) :- holds(P,Q,TS),
               not stillConnected(P,Q,_,TS),
               reversalUsesToken(T,Q,TS).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% lastT = bottom: relocation to the INITIAL place  (Definition 6)
%
%   lastP(C,H) = the place where lastT(C,H) placed C, or, if lastT(C,H) = bottom,
%                the place in the initial marking where C resided.
%
% Definition 7 evaluates lastP against H', the history after the reversed
% transition's entry has been removed, so the reversing transition is never its
% own lastT.  The rule below sends the token to tokenInArc(P,T,Q) - the place the
% reversing transition took it from - which equals lastP only while some OTHER
% transition with Q in its post-set still has a non-empty history.  Once every
% such transition has itself been reversed, lastT = bottom and the token belongs
% at its initial place, not at T's input place.
%
% SCOPE: this branch is deliberately restricted to tokens not currently
% participating in any bond.  The bond relocation rules further down still use
% lastPlace/tokenInArc destinations, and a token and its bonds must end up in the
% same place; a broader change that moved tokens without moving bonds turned
% satisfiable bonded instances unsatisfiable.  Extending this to bonded
% components requires changing addBond/delBond in the same edit, and a bonded
% counterexample to validate it against.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

initialPlace(P,Q) :- holds(P,Q,0).

% usesCommon/3 ranges exactly over the lastT candidates under H': transitions
% other than the reversing one, with Q in their post-set and positive history.
hasClaimant(Q,TS) :- usesCommon(_,Q,TS).

inAnyBond(Q,TS) :- holdsbonds(_,Q,_,TS).

lastTBottom(Q,TS) :- reversalUsesToken(_,Q,TS),
                     not hasClaimant(Q,TS),
                     not inAnyBond(Q,TS),
                     token(Q), time(TS).

% lastT = some OTHER transition, still with a non-empty history.
% Definition 6 puts the token at that transition's output place.  Without this the
% del/add pair is asymmetric exactly when the reversing transition is not the
% token's current claimant: del fires on reversalUsesToken, the rule below is
% blocked because lastTrans is the claimant rather than the reversing transition,
% and lastTBottom is false because a claimant exists - so the token is deleted and
% never re-added.  The baseline's equivalent rule is gated behind breakBond and so
% never fires in a bond-free net.
% Single relocation target for a bond-free released token, with the two branches of
% Definition 6 made mutually exclusive on hasClaimant/2.  Deriving add/3 from one
% predicate rather than from several independently-guarded rules removes the whole
% double-add failure mode: previously the claimant rule and the reversing-transition
% rule could both fire and place the same token in two places at once.
%
% Note that under H' (Definition 7) the reversing transition is never its own lastT,
% so for a bond-free token there are exactly two cases: some other transition still
% claims it, or none does.
% Definition 6 makes lastT UNDEFINED on a tie:
%   lastT(C,H) = t if exists t, ... and NOT exists t', ... max(H(t')) >= max(H(t))
%   bottom otherwise
% and lastP undefined unless the output place is unique:
%   lastP(C,H) = x if t = lastT(C,H), {x} = { y in t. | F(t,y) inter C /= {} }
%
% lastTrans/3 derives an atom for EVERY transition whose history equals the maximum,
% and transHistory/3 can hold more than one value for a transition (that is what
% cycle/2 detects).  So lastPlace/3 - and therefore any relocation target built from
% it - can be multi-valued, which puts the same token in two places at once.  The
% predicates below reconstruct the uniqueness the definition requires, and route both
% flavours of ambiguity to the bottom branch.
claimMax(Q,H,TS) :- H = #max{ HH : usesCommon(T1,Q,TS), transHistory(T1,HH,TS) },
                    reversalUsesToken(_,Q,TS), H > 0, token(Q), time(TS).

claimantAtMax(T,Q,TS) :- claimMax(Q,H,TS), usesCommon(T,Q,TS), transHistory(T,H,TS).

claimTie(Q,TS) :- claimantAtMax(T1,Q,TS), claimantAtMax(T2,Q,TS), T1 != T2.

uniqueClaimant(T,Q,TS) :- claimantAtMax(T,Q,TS), not claimTie(Q,TS).

% output place of the claimant must be unique too
claimPlaceTie(Q,TS) :- uniqueClaimant(T,Q,TS),
                       tokenOutArc(T,P1,Q), tokenOutArc(T,P2,Q), P1 != P2.

relocDefined(Q,TS) :- uniqueClaimant(T,Q,TS),
                      not reversesOC(T,TS),
                      not claimPlaceTie(Q,TS).

relocTarget(P,Q,TS) :- reversalUsesToken(_,Q,TS),
                       not inAnyBond(Q,TS),
                       relocDefined(Q,TS),
                       uniqueClaimant(T,Q,TS),
                       tokenOutArc(T,P,Q).

relocTarget(P,Q,TS) :- reversalUsesToken(_,Q,TS),
                       not inAnyBond(Q,TS),
                       not relocDefined(Q,TS),
                       initialPlace(P,Q).

add(P,Q,TS) :- relocTarget(P,Q,TS),
               not stillConnected(_,Q,_,TS).

% Bonded tokens keep the baseline behaviour untouched.
add(P,Q,TS) :- reversesOC(T,TS),
               lastTrans(T,Q,TS),
               not stillConnected(_,Q,_,TS),
               tokenInArc(P,T,Q),
               inAnyBond(Q,TS).

%% AFTER
delBond(From,Q1,Q2,TS) :- breakBond(From,Q1,Q2,TS).

%orphan_tokens
add(P,Q,TS):- breakBond(_,Q,_,TS),
              not lastPlace(_,Q,TS),
              reversesOC(T,TS),
              not stillConnected(_,Q,_,TS),
              tokenInArc(P,T,Q),
              token(Q), time(TS).

% freed tokens claimed by an unreversed transition return to their last place
add(P,Q,TS) :- breakBond(_,Q,_,TS),
               lastTrans(Tlast,Q,TS),
               not reversesOC(Tlast,TS),
               lastPlace(P,Q,TS),
               not stillConnected(_,Q,_,TS),
               reversesOC(_,TS),
               token(Q), time(TS).

% orphan bonds: bonds that travel with orphan tokens
delBond(From, Q1, Q2, TS) :- breakBond(_, Q1, _, TS),
                              not lastPlace(_, Q1, TS),
                              not lastPlace(_, Q2, TS),
                              holdsbonds(From, Q1, Q2, TS),
                              stillConnected(From, Q1, Q2, TS),
                              time(TS).

addBond(To, Q1, Q2, TS) :- breakBond(_, Q1, _, TS),
                            not lastPlace(_, Q1, TS),
                            not lastPlace(_, Q2, TS),
                            holdsbonds(From, Q1, Q2, TS),
                            stillConnected(From, Q1, Q2, TS),
                            reversesOC(T, TS),
                            tokenOutArc(T, To, Q1),
                            time(TS).

delBond(From, Q1, Q2, TS) :- lastTrans(T, Q1, TS),
                               reversesOC(T, TS),
                               holdsbonds(From, Q1, Q2, TS).

addBond(To, Q1, Q2, TS) :- lastTrans(T, Q1, TS),
                             reversesOC(T, TS),
                             tokenInArc(To, T, Q1),
                             holdsbonds(_, Q1, Q2, TS),
                             stillConnected(_, Q1, Q2, TS).
addBond(To, Q2, Q3, TS) :- addBond(To, _, Q2, TS),
                             holdsbonds(_, Q2, Q3, TS),
                             stillConnected(_, Q2, Q3, TS),
                             reversesOC(_, TS).

delBond(From, Q2, Q3, TS) :- addBond(_, _, Q2, TS),
                             holdsbonds(From, Q2, Q3, TS),
                             reversesOC(_, TS).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%																	%
%							UPDATE RULES							%
%																	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

stillConnected(P,Q1,Q2,TS) :-   holdsbonds(P,Q1,Q2,TS),
                                not breakBond(P,Q1,Q2,TS),
                                time(TS).

stillConnected(P,Q1,Q2,TS) :-   holdsbonds(P,Q1,Q3,TS),
                                not breakBond(P,Q1,Q3,TS),
                                stillConnected(P,Q3,Q2,TS),
                                Q1!=Q2, Q2!=Q3, Q1!=Q3,
                                time(TS).

transHistory(T1,H1+1,TS+1) :- H1=#max{H:transHistory(T,H,TS),history(H),trans(T)},
                              fires(T1,TS), time(TS), trans(T1),
                              history(H1), history(H1+1).

transHistory(T,H,TS+1) :- transHistory(T,H,TS),
                          not fires(T,TS),
                          not reversesOC(T,TS),
                          time(TS).

transHistory(T,H,TS+1) :- transHistory(T,H,TS),
                          reversesOC(T,TS), H1!=0,
                          H1=#max{HH:transHistory(T,HH,TS), history(HH)},
                          H<H1,history(H1), history(H), time(TS).

transHistory(T,0,TS+1) :- not cycle(T,TS),
                          reversesOC(T,TS),
                          time(TS).

cycle(T,TS) :- transHistory(T,H1,TS), transHistory(T,H2,TS), H1!=H2, history(H1), history(H2), time(TS).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%																	%
%							DEADLOCK RULES							%
%																	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

firing(Q,TS) :- Q1=#count{T:fires(T,TS)},
                Q2=#count{T1:reversesOC(T1,TS)},
                Q=Q1+Q2,
                time(TS).

:- firing(Q,TS), Q>1,time(TS).
:- firing(Q,TS), Q=0, enabled(T,TS),time(TS).
:- firing(Q,TS), Q=0, enabledOC(T,TS),time(TS).

% Escape guard is evaluated at TS+1 (the step of the forbidden second action),
% not TS: the intervening action changes the marking, so an alternative that
% existed at TS may be gone by TS+1. Checking at TS+1 guarantees the constraint
% only forbids the no-op when another move genuinely remains, never the last one.
:- avoid_immediate_reverse=1, fires(T, TS), reversesOC(T, TS+1), enabledOC(T2,TS+1), T2!=T.
:- avoid_immediate_reverse=1, fires(T, TS), reversesOC(T, TS+1), enabled(T2,TS+1), T2!=T.
:- avoid_immediate_reverse=1, reversesOC(T, TS), fires(T, TS+1), enabled(T2,TS+1), T2!=T.
:- avoid_immediate_reverse=1, reversesOC(T, TS), fires(T, TS+1), enabledOC(T2,TS+1), T2!=T.

#heuristic fires(T,TS). [10@1,true]
#heuristic reversesOC(T,TS). [-5@1,true]

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%																	%
%				i			PRINT RULES								%
%																	%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

