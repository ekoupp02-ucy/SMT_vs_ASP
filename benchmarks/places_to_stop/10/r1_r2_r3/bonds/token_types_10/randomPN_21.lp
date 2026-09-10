%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a4).
ptarc(p2,t0,a9).
ptarcb(p2,t0,a1,a7).
ptarc(p3,t2,a4).
ptarc(p4,t3,a1).
ptarc(p5,t4,a4).
ptarc(p6,t1,a1).
ptarc(p7,t6,a4).
ptarc(p8,t5,a6).
ptarc(p9,t8,a1).
tparc(t0,p1,a9).
tparcb(t0,p1,a1,a7).
tparc(t1,p4,a1).
tparc(t2,p5,a4).
tparc(t3,p9,a1).
tparc(t4,p7,a4).
tparc(t5,p6,a6).
tparc(t6,p2,a4).
tparc(t7,p8,a4).
tparc(t8,p3,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p8,a6,0).
holdsbonds(p2,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
