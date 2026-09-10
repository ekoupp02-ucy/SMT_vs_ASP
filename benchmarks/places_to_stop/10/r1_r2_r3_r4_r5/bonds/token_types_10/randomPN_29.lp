%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a1).
ptarc(p2,t0,a5).
ptarc(p3,t4,a0).
ptarc(p4,t3,a5).
ptarc(p5,t2,a4).
ptarc(p6,t5,a5).
ptarcb(p6,t5,a4,a5).
ptarc(p7,t6,a5).
ptarc(p8,t7,a5).
ptarc(p9,t1,a5).
tparc(t0,p7,a5).
tparc(t1,p4,a5).
tparc(t2,p2,a4).
tparc(t3,p6,a5).
tparc(t4,p5,a0).
tparc(t5,p3,a5).
tparcb(t5,p3,a4,a5).
tparc(t6,p8,a5).
tparc(t7,p1,a5).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a0,0).
holdsbonds(p6,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
