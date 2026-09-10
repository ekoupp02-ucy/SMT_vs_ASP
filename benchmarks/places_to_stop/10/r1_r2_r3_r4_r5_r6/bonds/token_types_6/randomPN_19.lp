%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t2,a0).
ptarc(p2,t4,a0).
ptarc(p3,t10,a3).
ptarc(p4,t0,a4).
ptarc(p5,t5,a4).
ptarc(p5,t6,a3).
ptarc(p6,t7,a0).
ptarc(p7,t8,a3).
ptarc(p8,t9,a0).
ptarc(p9,t3,a1).
ptarcb(p9,t3,a3,a5).
tparc(t0,p5,a4).
tparc(t1,p8,a0).
tparc(t2,p6,a0).
tparc(t3,p1,a1).
tparcb(t3,p1,a3,a5).
tparc(t4,p4,a0).
tparc(t5,p7,a4).
tparc(t6,p7,a3).
tparc(t7,p2,a0).
tparc(t8,p3,a3).
tparc(t9,p1,a0).
tparc(t10,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p4,a4,0).
holds(p9,a1,0).
holdsbonds(p9,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
