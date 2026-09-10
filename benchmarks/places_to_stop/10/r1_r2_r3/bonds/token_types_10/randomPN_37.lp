%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t0,a1).
ptarc(p3,t5,a0).
ptarc(p4,t3,a7).
ptarc(p5,t4,a6).
ptarc(p6,t2,a9).
ptarcb(p6,t2,a1,a2).
ptarc(p7,t6,a6).
ptarc(p8,t7,a1).
ptarc(p9,t8,a0).
tparc(t0,p8,a1).
tparc(t1,p3,a0).
tparc(t2,p2,a9).
tparcb(t2,p2,a1,a2).
tparc(t3,p1,a7).
tparc(t4,p7,a6).
tparc(t5,p9,a0).
tparc(t6,p4,a6).
tparc(t7,p5,a1).
tparc(t8,p6,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p4,a7,0).
holds(p5,a6,0).
holds(p6,a9,0).
holdsbonds(p6,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
