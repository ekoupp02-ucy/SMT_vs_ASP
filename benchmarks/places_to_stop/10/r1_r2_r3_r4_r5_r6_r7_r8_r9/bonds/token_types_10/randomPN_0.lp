%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a9).
ptarc(p2,t3,a1).
ptarc(p2,t8,a1).
ptarc(p3,t1,a1).
ptarc(p4,t6,a0).
ptarc(p5,t2,a9).
ptarcb(p6,t4,a2,a6).
ptarc(p6,t7,a0).
ptarc(p7,t0,a0).
ptarc(p8,t9,a9).
tparc(t0,p4,a0).
tparc(t1,p2,a1).
tparc(t2,p8,a9).
tparc(t3,p2,a1).
tparcb(t4,p9,a2,a6).
tparc(t5,p5,a9).
tparc(t6,p6,a0).
tparc(t7,p6,a0).
tparc(t8,p7,a1).
tparc(t9,p3,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p4,a0,0).
holdsbonds(p6,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
