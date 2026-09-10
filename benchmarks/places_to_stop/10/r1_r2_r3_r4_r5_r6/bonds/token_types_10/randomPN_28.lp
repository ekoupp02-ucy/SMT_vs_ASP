%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarc(p0,t0,a8).
ptarc(p0,t0,a3).
ptarc(p0,t2,a6).
ptarc(p3,t5,a6).
ptarc(p4,t1,a1).
ptarcb(p4,t1,a4,a6).
ptarc(p5,t4,a2).
ptarc(p6,t3,a8).
ptarc(p7,t6,a8).
ptarc(p8,t7,a6).
ptarc(p9,t8,a2).
tparcb(t0,p1,a0,a3).
tparc(t0,p7,a8).
tparc(t1,p7,a1).
tparcb(t1,p7,a4,a6).
tparc(t2,p3,a6).
tparc(t3,p4,a8).
tparc(t4,p9,a2).
tparc(t5,p8,a6).
tparc(t6,p5,a8).
tparc(t7,p6,a6).
tparc(t8,p2,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a1,0).
holds(p5,a2,0).
holdsbonds(p4,a4,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
