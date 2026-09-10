%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p2,t1,a7).
ptarc(p3,t7,a5).
ptarcb(p3,t7,a0,a5).
ptarc(p4,t3,a5).
ptarc(p5,t4,a5).
ptarc(p6,t0,a7).
ptarc(p6,t0,a3).
ptarc(p6,t0,a2).
ptarc(p6,t0,a5).
ptarc(p7,t6,a5).
ptarc(p8,t2,a0).
ptarc(p9,t8,a4).
tparc(t0,p2,a7).
tparc(t0,p2,a3).
tparc(t0,p4,a5).
tparc(t0,p4,a2).
tparc(t1,p2,a7).
tparc(t2,p1,a0).
tparc(t3,p7,a5).
tparc(t4,p3,a5).
tparc(t5,p9,a4).
tparc(t6,p5,a5).
tparc(t7,p8,a5).
tparcb(t7,p8,a0,a5).
tparc(t8,p6,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p2,a7,0).
holds(p6,a2,0).
holds(p6,a3,0).
holdsbonds(p3,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
