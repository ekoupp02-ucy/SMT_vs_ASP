%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarcb(p0,t2,a4,a5).
ptarc(p0,t3,a4).
ptarc(p0,t5,a1).
ptarc(p0,t8,a2).
ptarc(p2,t6,a1).
ptarc(p4,t4,a2).
ptarc(p5,t1,a2).
ptarc(p5,t1,a5).
ptarc(p6,t9,a1).
ptarc(p7,t0,a4).
ptarc(p7,t0,a3).
ptarcb(p7,t0,a1,a2).
ptarc(p8,t10,a1).
ptarc(p9,t7,a2).
tparc(t0,p3,a4).
tparc(t0,p6,a3).
tparcb(t0,p6,a1,a2).
tparc(t1,p1,a5).
tparc(t1,p3,a2).
tparc(t2,p1,a1).
tparcb(t2,p3,a4,a5).
tparc(t3,p2,a4).
tparc(t4,p1,a2).
tparc(t5,p2,a1).
tparc(t6,p5,a1).
tparc(t7,p4,a2).
tparc(t8,p7,a2).
tparc(t9,p8,a1).
tparc(t10,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p7,a3,0).
holdsbonds(p0,a4,a5,0).
holdsbonds(p7,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
