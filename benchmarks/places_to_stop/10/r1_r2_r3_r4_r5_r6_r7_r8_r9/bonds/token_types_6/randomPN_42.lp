%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p0,t7,a3).
ptarcb(p2,t2,a0,a1).
ptarc(p2,t4,a0).
ptarc(p2,t8,a5).
ptarc(p3,t1,a0).
ptarcb(p3,t1,a2,a4).
ptarc(p3,t9,a0).
ptarc(p5,t6,a5).
ptarc(p7,t0,a1).
ptarc(p7,t0,a5).
ptarc(p8,t5,a4).
ptarc(p8,t5,a0).
ptarc(p8,t5,a3).
ptarc(p8,t5,a2).
ptarc(p9,t10,a1).
tparc(t0,p5,a5).
tparc(t0,p4,a1).
tparcb(t1,p6,a2,a4).
tparc(t1,p1,a0).
tparcb(t2,p6,a0,a1).
tparc(t3,p9,a1).
tparc(t4,p5,a0).
tparcb(t5,p6,a0,a3).
tparc(t5,p1,a2).
tparc(t5,p1,a4).
tparc(t6,p2,a5).
tparc(t7,p7,a3).
tparc(t8,p8,a5).
tparc(t9,p1,a0).
tparc(t10,p3,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p2,a5,0).
holdsbonds(p2,a0,a1,0).
holdsbonds(p3,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
