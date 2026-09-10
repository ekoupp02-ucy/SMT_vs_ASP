%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t0,a1).
ptarc(p3,t4,a0).
ptarc(p4,t3,a4).
ptarc(p5,t1,a4).
ptarc(p6,t5,a1).
ptarc(p7,t6,a0).
ptarc(p8,t7,a4).
ptarc(p9,t8,a8).
ptarcb(p9,t8,a4,a6).
tparc(t0,p6,a1).
tparc(t1,p4,a4).
tparc(t2,p3,a0).
tparc(t3,p8,a4).
tparc(t4,p7,a0).
tparc(t5,p1,a1).
tparc(t6,p5,a0).
tparc(t7,p9,a4).
tparc(t8,p2,a8).
tparcb(t8,p2,a4,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p9,a8,0).
holdsbonds(p9,a4,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
