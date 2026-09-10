%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p2,t7,a6).
ptarc(p3,t1,a6).
ptarc(p4,t3,a5).
ptarc(p5,t0,a1).
ptarc(p6,t5,a1).
ptarcb(p6,t5,a1,a7).
ptarc(p7,t6,a1).
ptarc(p8,t4,a2).
ptarc(p9,t8,a5).
tparc(t0,p6,a1).
tparc(t1,p2,a6).
tparc(t2,p3,a3).
tparc(t3,p9,a5).
tparc(t4,p5,a2).
tparc(t5,p7,a1).
tparcb(t5,p7,a1,a7).
tparc(t6,p4,a1).
tparc(t7,p8,a6).
tparc(t8,p1,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a6,0).
holds(p4,a5,0).
holds(p8,a2,0).
holdsbonds(p6,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
