%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a5).
ptarcb(p0,t3,a0,a2).
ptarc(p2,t1,a5).
ptarc(p2,t1,a7).
ptarc(p2,t1,a1).
ptarc(p2,t1,a0).
ptarc(p3,t2,a3).
ptarc(p4,t4,a5).
ptarc(p6,t6,a5).
ptarc(p7,t5,a0).
ptarc(p8,t0,a3).
ptarc(p9,t7,a3).
tparc(t0,p3,a3).
tparc(t1,p1,a1).
tparc(t1,p1,a5).
tparc(t1,p7,a7).
tparc(t1,p7,a0).
tparc(t2,p9,a3).
tparc(t3,p4,a5).
tparcb(t3,p4,a0,a2).
tparc(t4,p6,a5).
tparc(t5,p5,a0).
tparc(t6,p8,a5).
tparc(t7,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a1,0).
holds(p2,a7,0).
holds(p3,a3,0).
holdsbonds(p0,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
