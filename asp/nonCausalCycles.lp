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
% eff(t) = post(t) - pre(t), and reversal destroys EXACTLY the bonds in eff(t).
% A bond that appears on both an incoming and an outgoing arc is transported by
% the transition, not created by it, so reversing must leave it intact.  Testing
% tparcb alone breaks transported bonds too, which splits a component that the
% semantics keeps whole - and a smaller component has a different lastT, so the
% relocation goes wrong as a knock-on effect.
preBond(T,Q1,Q2) :- ptarcb(_,T,Q1,Q2).
preBond(T,Q1,Q2) :- preBond(T,Q2,Q1).

breakBond(P,Q1,Q2,TS) :- holdsbonds(P,Q1,Q2,TS),
                         reversesOC(T,TS),
                         tparcb(T,_,Q1,Q2),
                         not preBond(T,Q1,Q2).



reversalUsesToken(T,Q,TS) :- tokenOutArc(T,_,Q), reversesOC(T,TS), time(TS).

% Definition 21 tests post(t) INTERSECT C, where C is the whole connected component
% - not the individual token.  usesCommon/3 is seeded from reversalUsesToken/3, so
% without this propagation the claimant search only ever asks "which transitions
% produced Q?" and never "which produced any member of Q's component?".  A
% transition that produced a sibling token never enters the comparison, the
% component relocates to a lower-history transition's output place, and the result
% is the per-token reading.  Rule usesCommon/3 below already propagates across the
% component; this supplies the seed it propagates from.
%
% stillConnected, NOT connected.  Definition 22 applies eff(t) first and only then
% resolves lastT/lastP, so the component must be read AFTER the break.  Spreading
% the claim over `connected` lets it cross the very bond the reversal destroys, and
% a token the reversal DETACHES then inherits its former partner's claimant.
%
% randomPN_13, reversesOC(t4) at TS=5.  t4 transports the a4-a6 bond and CREATES
% a10-a6, so eff(t4) = {a10-a6} and that is the bond the reversal breaks.  t0 had
% just produced a10 (tparc(t0,p1,a10)) and produces neither a4 nor a6 - yet the
% claim reached a4 and a6 by walking a10-a6, giving lastTrans(t0,a4,5) and
% addBond(p7,a4,a6,5).  The post-break component {a4,a6} has no claimant other than
% t4 itself, so lastT = bottom and Definition 6 sends it to its initial place p2 -
% which is what the reference semantics and the fixed SMT encoding both give.
%
% stillConnected/4 is already exactly holdsbonds minus breakBond, so no new
% connectivity relation is needed.
reversalUsesToken(T,Q1,TS) :- reversalUsesToken(T,Q,TS), stillConnected(_,Q,Q1,TS), time(TS).


% H' (Definition 7): lastP is evaluated against the history with the REVERSED
% OCCURRENCE removed - not with the reversing transition removed.  The distinction
% only shows up when a transition has fired more than once, which is exactly what
% cycle/2 detects, and it is the difference between
%
%     H'(t) = H(t) \ {max H(t)}        (the definition, and what the oracle does)
%     H'(t) = {}                       (what `T!=T2` below used to assume)
%
% The transHistory frame rule further down already gets this right - on a reversal
% it keeps every occurrence H < max - so H' is just that same expression evaluated
% at TS instead of TS+1.
%
% Excluding the transition wholesale is correct when it fired once and wrong when
% it fired repeatedly.  Rule 2 ("the reversing transition has the highest history")
% was added to patch the repeated case, but the two rules were not made exclusive,
% so both fired and lastTrans/3 was NOT a function.  Two lastTrans give two
% lastPlace, and the add rule at "freed tokens claimed by an unreversed transition"
% takes any lastPlace without joining it to the winning transition - so the token
% was added in two places at once and, being bonded, could not be removed from the
% original by del/3 (which requires holds/3, and a bonded token has none).
%
% Measured on three instances where the reference semantics rejects a run ASP
% accepts: randomPN_8 (20p no_bonds), randomPN_28 (10p bonds), randomPN_8 (20p
% bonds tt=22).  In the last, a17 and a20 were duplicated at TS=4 and the phantom
% copies then moved independently - a20 was in p14 and p8 by TS=6.
histAfter(T,H,TS) :- transHistory(T,H,TS), H>0,
                     not reversesOC(T,TS), time(TS).
histAfter(T,H,TS) :- transHistory(T,H,TS), H>0,
                     reversesOC(T,TS),
                     H1=#max{HH:transHistory(T,HH,TS), history(HH)},
                     H<H1, history(H1), time(TS).

% No T!=T2: H' already removes a transition that fired once, and correctly keeps
% the earlier occurrences of one that fired repeatedly.
usesCommon(T,Q,TS) :- reversalUsesToken(_,Q,TS),
                      tokenOutArc(T,_,Q),
                      histAfter(T,_,TS).

usesCommon(T,Q1,TS) :- usesCommon(T,Q,TS), stillConnected(_,Q,Q1,TS).

% One rule, over H'.  The former rule 2 is subsumed: a reversing transition with a
% surviving earlier occurrence now competes on equal terms, and one with no
% surviving occurrence is absent from usesCommon entirely.
lastTrans(T,Q,TS) :- H1=#max{H:usesCommon(T1,Q,TS), histAfter(T1,H,TS)},
                     usesCommon(T,Q,TS), histAfter(T,H1,TS), H1>0,
                     token(Q), time(TS).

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

% present/3: the paper's marking M : P -> 2^(A u B) puts a bonded base in M(x)
% TOGETHER with its bond, so a bonded token is present at its place.  holds/3 is
% narrower - the frame axiom omits bonded tokens, so it means 'at P and FREE'.
% Reachability targets should be written over present/3; bonds are recorded
% separately as holdsbonds/4, so present + holdsbonds still pins down whether a
% token is bonded.  Defining this as a NEW predicate rather than widening holds/3
% is deliberate: notenabled/2 and del/3 consult holds/3, and widening it there
% lets bonded tokens satisfy firing preconditions (measured: 7 illegal paths).
present(P,Q,TS) :- holds(P,Q,TS).
present(P,Q,TS) :- holdsbonds(P,Q,_,TS).
present(P,Q,TS) :- holdsbonds(P,_,Q,TS).
% A token that starts life inside a bond has NO holds/3 atom - the frame axiom
% carries its location through holdsbonds/4 alone.  Without these two rules the
% lastT = bottom branch has no target for such a token, relocTarget/3 is empty,
% and the component is deleted with nowhere to go: ASP then reports UNSAT on
% instances that are reachable (randomPN_21, _44, _46).
initialPlace(P,Q) :- holdsbonds(P,Q,_,0).
initialPlace(P,Q) :- holdsbonds(P,_,Q,0).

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
% histAfter, not transHistory: these must rank claimants under the SAME history the
% definition uses, H'.  With transHistory a reversing transition is ranked by the
% very occurrence being undone, so it can win a comparison it should have lost -
% or tie with itself across two occurrences.
claimMax(Q,H,TS) :- H = #max{ HH : usesCommon(T1,Q,TS), histAfter(T1,HH,TS) },
                    reversalUsesToken(_,Q,TS), H > 0, token(Q), time(TS).

claimantAtMax(T,Q,TS) :- claimMax(Q,H,TS), usesCommon(T,Q,TS), histAfter(T,H,TS).

claimTie(Q,TS) :- claimantAtMax(T1,Q,TS), claimantAtMax(T2,Q,TS), T1 != T2.

uniqueClaimant(T,Q,TS) :- claimantAtMax(T,Q,TS), not claimTie(Q,TS).

% output place of the claimant must be unique too
claimPlaceTie(Q,TS) :- uniqueClaimant(T,Q,TS),
                       tokenOutArc(T,P1,Q), tokenOutArc(T,P2,Q), P1 != P2.

% `not reversesOC(T,TS)` removed: it is the same "the reversing transition is never
% its own lastT" assumption as the old T!=T2, in a second place.  Under H' that is
% already handled correctly and at the right granularity - a transition that fired
% once has no surviving occurrence and cannot be a claimant at all, while one that
% fired repeatedly legitimately can be.  With the guard still here, a legitimate
% reversing claimant made relocDefined false and the component was sent to its
% INITIAL place instead of the claimant's output place: randomPN_28 put the a0/a4
% component at p0 where the semantics puts it at p3, and ASP accepted a run the
% reference rejects.
relocDefined(Q,TS) :- uniqueClaimant(T,Q,TS),
                      not claimPlaceTie(Q,TS).

relocTarget(P,Q,TS) :- reversalUsesToken(_,Q,TS),
                       relocDefined(Q,TS),
                       uniqueClaimant(T,Q,TS),
                       tokenOutArc(T,P,Q).

relocTarget(P,Q,TS) :- reversalUsesToken(_,Q,TS),
                       not relocDefined(Q,TS),
                       initialPlace(P,Q).

add(P,Q,TS) :- relocTarget(P,Q,TS),
               not stillConnected(_,Q,_,TS).

% Definition 21 relocates the COMPONENT to a single lastP, but relocTarget/3 is
% per token: it needs tokenOutArc(T,P,Q) for that exact Q, so a claimant that
% produced only ONE member of a component gives a target to that member alone.
% On randomPN_22 the chain a10-a12-a19 has the single claimant t3 for all three
% (uniqueClaimant(t3,a10/a12/a19,2)), yet t3 has an out-arc only for a10:
%
%     lastPlace(p5,a10,2)    relocTarget(p5,a10,2)     <- a10 only
%     (nothing for a12, a19)
%
% so a12 and a19 were left to the orphan rules and went to p12 while a10 went to
% p5, and the component held at both places from TS=2 onward.
componentRelocTarget(P,Q,TS) :- relocTarget(P,Q,TS).
componentRelocTarget(P,Q,TS) :- relocTarget(P,Qr,TS),
                                stillConnected(_,Qr,Q,TS).

% Ambiguity guard, in the spirit of claimTie/claimPlaceTie above: if two members
% of one component name different targets, the component has no unique lastP and
% relocating it to either would be a guess.  Detect it rather than pick.
componentRelocTie(Q,TS) :- componentRelocTarget(P1,Q,TS),
                           componentRelocTarget(P2,Q,TS),
                           P1 != P2.

% Definition 21 relocates the COMPONENT, so every surviving bond travels to the
% same lastP.  The baseline rules below sent bonded components to tokenInArc -
% the reversing transition's input place - which is not one of the two cases the
% definition allows (claimant's output place, or the initial place).
% componentRelocTarget, not relocTarget: every surviving bond of the component
% travels to the one lastP, including bonds whose endpoints the claimant never
% produced (the a12-a19 link of the randomPN_22 chain).
addBond(P,Q1,Q2,TS) :- componentRelocTarget(P,Q1,TS),
                       not componentRelocTie(Q1,TS),
                       holdsbonds(_,Q1,Q2,TS),
                       stillConnected(_,Q1,Q2,TS).

delBond(From,Q1,Q2,TS) :- componentRelocTarget(_,Q1,TS),
                          not componentRelocTie(Q1,TS),
                          holdsbonds(From,Q1,Q2,TS),
                          stillConnected(From,Q1,Q2,TS).

% Bonded tokens keep the baseline behaviour untouched.
% RETIRED (Def 21: destination is never tokenInArc)
% add(P,Q,TS) :- reversesOC(T,TS),
% RETIRED (Def 21: destination is never tokenInArc)
%                lastTrans(T,Q,TS),
% RETIRED (Def 21: destination is never tokenInArc)
%                not stillConnected(_,Q,_,TS),
% RETIRED (Def 21: destination is never tokenInArc)
%                tokenInArc(P,T,Q),
% RETIRED (Def 21: destination is never tokenInArc)
%                inAnyBond(Q,TS).

%% AFTER
delBond(From,Q1,Q2,TS) :- breakBond(From,Q1,Q2,TS).

%orphan_tokens
%
% `not componentRelocTarget(_,Q,TS)` added 2026-09-01, the same exclusivity bug as
% the orphan BOND rules below and missed on the first pass because that fix only
% touched the bonded rules.  This one fires on `not lastPlace`, while relocTarget's
% bottom branch fires on `not relocDefined`; both hold whenever a freed token has
% no claimant, so the token was added twice.  On randomPN_35 at TS=9:
%
%     relocTarget(p2,a2,9)  add(p2,a2,9)     <- Definition 6: lastT = bottom -> M0
%     add(p9,a2,9)                           <- this rule: reversing t0's INPUT place
%     holds(p2,a2,10)  holds(p9,a2,10)
%
% Sampling a single model reported this instance as clean; only asking clingo
% whether a duplication is POSSIBLE (--prove) exposed it.
add(P,Q,TS):- breakBond(_,Q,_,TS),
              not lastPlace(_,Q,TS),
              not componentRelocTarget(_,Q,TS),
              reversesOC(T,TS),
              not stillConnected(_,Q,_,TS),
              tokenInArc(P,T,Q),
              token(Q), time(TS).

% freed tokens claimed by an unreversed transition return to their last place
%
% P is joined to Tlast via tokenOutArc rather than taken from lastPlace/3.  As
% separate conditions they were independent: any lastTrans satisfying "not
% reversing" could be paired with any lastPlace, including one contributed by a
% DIFFERENT lastTrans, and the token was then added at both.  With lastTrans/3 a
% function this cannot arise, but the join makes the rule correct on its own terms
% rather than relying on that - and a genuine tie would otherwise reintroduce it.
add(P,Q,TS) :- breakBond(_,Q,_,TS),
               lastTrans(Tlast,Q,TS),
               not reversesOC(Tlast,TS),
               tokenOutArc(Tlast,P,Q),
               not stillConnected(_,Q,_,TS),
               reversesOC(_,TS),
               token(Q), time(TS).

% orphan bonds: bonds that travel with orphan tokens
%
% `not relocTarget(_,Q1,TS)` added 2026-08-31.  Absent it, this branch is NOT
% exclusive with the relocTarget rules above, because those fire on
% `not relocDefined` (lastT = bottom -> initialPlace) while these fire on
% `not lastPlace` - and both hold at once whenever the component has no
% claimant.  On randomPN_10 at TS=8 the bottom branch correctly sent {a3,a9} to
% its initial place p6 AND this rule sent the same component to p15, the
% reversing transition's output place.  The component then held at BOTH:
%
%     relocTarget(p6,a3,8)  addBond(p6,a3,a9,8)      <- Definition 21
%     addBond(p15,a9,a3,8)                           <- this rule
%     stillConnected(p6,a3,a9,9)  stillConnected(p15,a3,a9,9)
%
% ASP then accepted fires(t29) at TS=10 on the strength of a3 being at p15,
% a run the reference semantics rejects ("token a3 not in M(p15)").
%
% The SMT encoder already carries the equivalent guard and records the same
% failure: orphan_bond_out is conditioned on `not (= lastK 0)` because
% "lk = 0 means lastT = bottom, which Definition 6 sends to the initial place -
% it is not an orphan", after that branch split a0 from its bonded partner a16
% on randomPN_38.  That correction was never carried across to ASP.
delBond(From, Q1, Q2, TS) :- breakBond(_, Q1, _, TS),
                              not lastPlace(_, Q1, TS),
                              not lastPlace(_, Q2, TS),
                              not componentRelocTarget(_, Q1, TS),
                              not componentRelocTarget(_, Q2, TS),
                              holdsbonds(From, Q1, Q2, TS),
                              stillConnected(From, Q1, Q2, TS),
                              time(TS).

addBond(To, Q1, Q2, TS) :- breakBond(_, Q1, _, TS),
                            not lastPlace(_, Q1, TS),
                            not lastPlace(_, Q2, TS),
                            not componentRelocTarget(_, Q1, TS),
                            not componentRelocTarget(_, Q2, TS),
                            holdsbonds(From, Q1, Q2, TS),
                            stillConnected(From, Q1, Q2, TS),
                            reversesOC(T, TS),
                            tokenOutArc(T, To, Q1),
                            time(TS).

delBond(From, Q1, Q2, TS) :- lastTrans(T, Q1, TS),
                               reversesOC(T, TS),
                               holdsbonds(From, Q1, Q2, TS).

% RETIRED (Def 21: destination is never tokenInArc)
% addBond(To, Q1, Q2, TS) :- lastTrans(T, Q1, TS),
% RETIRED (Def 21: destination is never tokenInArc)
%                              reversesOC(T, TS),
% RETIRED (Def 21: destination is never tokenInArc)
%                              tokenInArc(To, T, Q1),
% RETIRED (Def 21: destination is never tokenInArc)
%                              holdsbonds(_, Q1, Q2, TS),
% RETIRED (Def 21: destination is never tokenInArc)
%                              stillConnected(_, Q1, Q2, TS).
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

