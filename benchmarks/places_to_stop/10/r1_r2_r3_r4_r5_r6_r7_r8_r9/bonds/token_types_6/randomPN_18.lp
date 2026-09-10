%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t1,a5).
ptarcb(p0,t1,a0,a4).
ptarc(p0,t4,a4).
ptarc(p2,t2,a4).
ptarc(p2,t9,a3).
ptarc(p3,t3,a3).
ptarc(p4,t0,a3).
ptarc(p4,t7,a5).
ptarc(p5,t5,a2).
ptarc(p5,t5,a4).
ptarc(p6,t6,a3).
ptarc(p8,t8,a4).
ptarc(p9,t10,a4).
tparc(t0,p3,a3).
tparcb(t1,p7,a1,a5).
tparcb(t1,p9,a0,a4).
tparc(t2,p5,a4).
tparc(t3,p2,a3).
tparc(t4,p8,a4).
tparc(t5,p1,a2).
tparc(t5,p7,a4).
tparc(t6,p4,a3).
tparc(t7,p4,a5).
tparc(t8,p6,a4).
tparc(t9,p2,a3).
tparc(t10,p1,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p2,a3,0).
holds(p5,a2,0).
holdsbonds(p0,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
