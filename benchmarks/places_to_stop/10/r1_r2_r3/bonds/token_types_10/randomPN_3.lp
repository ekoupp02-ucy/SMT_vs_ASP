%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a8).
ptarc(p2,t2,a4).
ptarc(p3,t0,a6).
ptarc(p4,t3,a1).
ptarc(p5,t4,a6).
ptarc(p6,t5,a1).
ptarcb(p6,t5,a6,a8).
ptarc(p7,t6,a6).
ptarc(p8,t1,a6).
ptarc(p9,t8,a8).
tparc(t0,p7,a6).
tparc(t1,p5,a6).
tparc(t2,p3,a4).
tparc(t3,p2,a1).
tparc(t4,p4,a6).
tparc(t5,p1,a1).
tparcb(t5,p1,a6,a8).
tparc(t6,p6,a6).
tparc(t7,p9,a8).
tparc(t8,p8,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p4,a1,0).
holdsbonds(p6,a6,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
