%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t8,a5).
ptarc(p3,t3,a3).
ptarcb(p3,t3,a0,a3).
ptarc(p4,t0,a4).
ptarc(p4,t0,a0).
ptarc(p4,t0,a5).
ptarc(p6,t4,a5).
ptarc(p6,t5,a2).
ptarc(p7,t6,a5).
ptarc(p8,t7,a4).
ptarc(p9,t2,a3).
tparcb(t0,p8,a0,a4).
tparc(t0,p6,a5).
tparc(t1,p7,a5).
tparc(t2,p3,a3).
tparc(t3,p4,a3).
tparcb(t3,p4,a0,a3).
tparc(t4,p5,a5).
tparc(t5,p5,a2).
tparc(t6,p2,a5).
tparc(t7,p1,a4).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a4,0).
holds(p6,a2,0).
holdsbonds(p3,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
