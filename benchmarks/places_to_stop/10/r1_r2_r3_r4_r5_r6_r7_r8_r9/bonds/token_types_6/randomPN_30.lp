%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a5).
ptarc(p0,t7,a0).
ptarc(p3,t1,a3).
ptarc(p3,t6,a4).
ptarc(p3,t8,a0).
ptarc(p3,t9,a2).
ptarc(p4,t4,a0).
ptarc(p5,t0,a4).
ptarc(p5,t0,a3).
ptarc(p6,t11,a0).
ptarc(p7,t3,a4).
ptarc(p8,t10,a5).
ptarc(p9,t2,a0).
ptarc(p9,t2,a3).
ptarc(p9,t2,a5).
ptarcb(p9,t2,a1,a2).
tparc(t0,p2,a4).
tparc(t0,p3,a3).
tparc(t1,p1,a3).
tparc(t2,p8,a5).
tparcb(t2,p4,a1,a2).
tparcb(t2,p4,a0,a3).
tparc(t3,p3,a4).
tparc(t4,p3,a0).
tparc(t5,p8,a5).
tparc(t6,p1,a4).
tparc(t7,p6,a0).
tparc(t8,p1,a0).
tparc(t9,p7,a2).
tparc(t10,p5,a5).
tparc(t11,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a5,0).
holds(p3,a3,0).
holds(p3,a4,0).
holdsbonds(p9,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
