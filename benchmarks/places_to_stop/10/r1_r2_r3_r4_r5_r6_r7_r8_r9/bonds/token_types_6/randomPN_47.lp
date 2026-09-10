%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t6,a3).
ptarc(p0,t8,a4).
ptarc(p3,t3,a1).
ptarc(p3,t5,a0).
ptarc(p3,t5,a4).
ptarc(p3,t5,a5).
ptarc(p3,t7,a3).
ptarc(p3,t9,a1).
ptarc(p5,t4,a2).
ptarc(p6,t0,a4).
ptarcb(p6,t0,a2,a3).
ptarc(p7,t1,a4).
ptarc(p8,t2,a0).
ptarc(p9,t10,a3).
tparc(t0,p1,a4).
tparcb(t0,p2,a2,a3).
tparc(t1,p3,a4).
tparc(t2,p3,a0).
tparc(t2,p3,a1).
tparc(t3,p3,a1).
tparc(t4,p4,a2).
tparc(t5,p8,a0).
tparc(t5,p9,a4).
tparc(t5,p9,a5).
tparc(t6,p3,a3).
tparc(t7,p9,a3).
tparc(t8,p7,a4).
tparc(t9,p3,a1).
tparc(t10,p6,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p3,a0,0).
holds(p3,a5,0).
holdsbonds(p6,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
