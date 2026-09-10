%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a5).
ptarc(p2,t8,a4).
ptarcb(p2,t8,a0,a2).
ptarc(p3,t2,a4).
ptarc(p4,t3,a7).
ptarc(p5,t1,a7).
ptarc(p6,t0,a5).
ptarc(p7,t6,a5).
ptarc(p8,t7,a5).
ptarc(p9,t5,a5).
tparc(t0,p8,a5).
tparc(t1,p4,a7).
tparc(t2,p2,a4).
tparc(t3,p3,a7).
tparc(t4,p5,a5).
tparc(t5,p7,a5).
tparc(t6,p6,a5).
tparc(t7,p1,a5).
tparc(t8,p9,a4).
tparcb(t8,p9,a0,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p4,a7,0).
holdsbonds(p2,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
