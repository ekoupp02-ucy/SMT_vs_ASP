%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p2,t5,a4).
ptarc(p3,t2,a4).
ptarc(p4,t3,a7).
ptarc(p5,t4,a4).
ptarc(p6,t0,a9).
ptarc(p7,t6,a4).
ptarc(p8,t8,a4).
ptarcb(p8,t8,a5,a9).
ptarc(p9,t7,a8).
tparc(t0,p8,a9).
tparc(t1,p3,a4).
tparc(t2,p5,a4).
tparc(t3,p1,a7).
tparc(t4,p2,a4).
tparc(t5,p7,a4).
tparc(t6,p6,a4).
tparc(t7,p4,a8).
tparc(t8,p9,a4).
tparcb(t8,p9,a5,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p4,a7,0).
holds(p9,a8,0).
holdsbonds(p8,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
