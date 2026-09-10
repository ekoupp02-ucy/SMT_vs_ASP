%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t11,a4).
ptarc(p2,t0,a4).
ptarc(p2,t5,a0).
ptarc(p3,t6,a0).
ptarc(p3,t10,a4).
ptarc(p4,t1,a0).
ptarc(p4,t8,a4).
ptarc(p5,t9,a3).
ptarc(p6,t7,a4).
ptarc(p7,t4,a4).
ptarc(p8,t2,a0).
ptarcb(p8,t2,a1,a5).
ptarc(p9,t3,a3).
tparc(t0,p6,a4).
tparc(t1,p2,a0).
tparc(t2,p1,a0).
tparcb(t2,p1,a1,a5).
tparc(t3,p5,a3).
tparc(t4,p4,a4).
tparc(t5,p3,a0).
tparc(t6,p1,a0).
tparc(t7,p3,a4).
tparc(t8,p2,a4).
tparc(t9,p7,a3).
tparc(t10,p8,a4).
tparc(t11,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a4,0).
holds(p2,a0,0).
holds(p5,a3,0).
holdsbonds(p8,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
