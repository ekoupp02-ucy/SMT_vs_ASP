%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p2,t3,a3).
ptarc(p3,t2,a3).
ptarc(p4,t4,a4).
ptarc(p5,t5,a3).
ptarcb(p6,t8,a0,a4).
ptarc(p7,t0,a6).
ptarc(p7,t0,a0).
ptarc(p7,t0,a4).
ptarc(p7,t0,a5).
ptarc(p7,t7,a3).
ptarc(p8,t6,a4).
ptarc(p9,t1,a3).
ptarc(p9,t1,a4).
ptarc(p9,t1,a1).
ptarc(p9,t1,a7).
tparcb(t0,p1,a0,a5).
tparc(t0,p4,a4).
tparc(t0,p4,a6).
tparc(t1,p3,a7).
tparc(t1,p3,a3).
tparc(t1,p6,a4).
tparc(t1,p6,a1).
tparc(t2,p2,a3).
tparc(t3,p5,a3).
tparc(t4,p8,a4).
tparc(t5,p7,a3).
tparc(t6,p4,a4).
tparc(t7,p8,a3).
tparcb(t8,p9,a0,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a3,0).
holds(p7,a5,0).
holds(p7,a6,0).
holds(p9,a1,0).
holds(p9,a7,0).
holdsbonds(p6,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
