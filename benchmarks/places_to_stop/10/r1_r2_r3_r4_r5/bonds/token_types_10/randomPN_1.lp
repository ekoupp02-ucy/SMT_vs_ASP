%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a6).
ptarc(p0,t6,a8).
ptarc(p4,t1,a0).
ptarc(p4,t2,a1).
ptarc(p4,t7,a8).
ptarc(p5,t0,a6).
ptarc(p5,t0,a0).
ptarcb(p5,t0,a3,a9).
ptarc(p6,t4,a6).
ptarc(p7,t5,a6).
ptarc(p8,t8,a6).
ptarc(p9,t9,a9).
tparc(t0,p4,a0).
tparc(t0,p6,a6).
tparcb(t0,p6,a3,a9).
tparc(t1,p1,a0).
tparc(t2,p1,a1).
tparc(t3,p8,a6).
tparc(t4,p7,a6).
tparc(t5,p2,a6).
tparc(t6,p5,a8).
tparc(t7,p1,a8).
tparc(t8,p5,a6).
tparc(t9,p3,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p4,a0,0).
holds(p4,a1,0).
holdsbonds(p5,a3,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
