%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a5).
ptarc(p2,t0,a0).
ptarc(p2,t3,a5).
ptarc(p2,t5,a5).
ptarc(p2,t6,a2).
ptarc(p3,t4,a5).
ptarc(p4,t2,a4).
ptarc(p5,t1,a0).
ptarcb(p5,t1,a2,a5).
ptarc(p6,t8,a5).
ptarc(p7,t9,a0).
ptarc(p8,t11,a0).
ptarc(p9,t10,a0).
tparc(t0,p7,a0).
tparc(t1,p3,a0).
tparcb(t1,p3,a2,a5).
tparc(t2,p1,a4).
tparc(t3,p3,a5).
tparc(t4,p2,a5).
tparc(t5,p2,a5).
tparc(t6,p4,a2).
tparc(t7,p6,a5).
tparc(t8,p5,a5).
tparc(t9,p8,a0).
tparc(t10,p1,a0).
tparc(t11,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a0,0).
holds(p4,a4,0).
holdsbonds(p5,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
