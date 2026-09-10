%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p2,t0,a3).
ptarc(p2,t0,a0).
ptarc(p2,t0,a5).
ptarcb(p2,t0,a4,a9).
ptarc(p2,t2,a7).
ptarc(p2,t4,a1).
ptarc(p3,t1,a9).
ptarc(p3,t2,a9).
ptarc(p7,t5,a2).
ptarc(p8,t6,a9).
ptarc(p9,t7,a0).
tparc(t0,p4,a5).
tparc(t0,p4,a3).
tparcb(t0,p6,a4,a9).
tparc(t0,p9,a0).
tparc(t1,p8,a9).
tparcb(t2,p2,a7,a9).
tparc(t3,p3,a2).
tparc(t4,p2,a1).
tparc(t5,p2,a2).
tparc(t6,p7,a9).
tparc(t7,p1,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a0,0).
holds(p2,a1,0).
holds(p2,a3,0).
holds(p2,a5,0).
holds(p2,a7,0).
holdsbonds(p2,a4,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
