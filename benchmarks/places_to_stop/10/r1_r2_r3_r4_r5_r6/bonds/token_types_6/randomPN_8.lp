%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p0,t3,a5).
ptarc(p0,t5,a0).
ptarc(p0,t6,a3).
ptarc(p2,t0,a2).
ptarc(p2,t7,a3).
ptarc(p3,t4,a0).
ptarc(p3,t4,a2).
ptarc(p3,t4,a3).
ptarc(p3,t4,a5).
ptarc(p4,t9,a3).
ptarc(p6,t1,a5).
ptarcb(p7,t8,a2,a3).
ptarc(p8,t10,a0).
ptarc(p9,t11,a2).
tparc(t0,p9,a2).
tparc(t1,p1,a5).
tparc(t2,p1,a3).
tparc(t3,p1,a5).
tparc(t4,p5,a3).
tparc(t4,p5,a5).
tparc(t4,p7,a0).
tparc(t4,p7,a2).
tparc(t5,p8,a0).
tparc(t6,p4,a3).
tparc(t7,p2,a3).
tparcb(t8,p2,a2,a3).
tparc(t9,p6,a3).
tparc(t10,p3,a0).
tparc(t11,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a5,0).
holdsbonds(p7,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
