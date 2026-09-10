%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p0,t4,a6).
ptarc(p2,t8,a4).
ptarc(p3,t9,a8).
ptarcb(p4,t1,a3,a6).
ptarc(p5,t2,a8).
ptarc(p6,t5,a6).
ptarc(p7,t6,a1).
ptarc(p8,t7,a4).
ptarc(p9,t0,a1).
ptarc(p9,t0,a6).
ptarc(p9,t0,a4).
tparc(t0,p7,a1).
tparcb(t0,p2,a4,a6).
tparcb(t1,p2,a3,a6).
tparc(t2,p3,a8).
tparc(t3,p8,a4).
tparc(t4,p5,a6).
tparc(t5,p1,a6).
tparc(t6,p6,a1).
tparc(t7,p4,a4).
tparc(t8,p2,a4).
tparc(t9,p9,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p3,a8,0).
holds(p7,a1,0).
holdsbonds(p4,a3,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
