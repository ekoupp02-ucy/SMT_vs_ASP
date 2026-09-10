%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarcb(p0,t2,a0,a2).
ptarc(p0,t7,a5).
ptarc(p2,t0,a2).
ptarc(p2,t9,a5).
ptarc(p3,t1,a5).
ptarc(p4,t11,a5).
ptarc(p5,t4,a5).
ptarc(p6,t8,a2).
ptarc(p7,t6,a1).
ptarc(p8,t5,a1).
ptarc(p8,t10,a2).
ptarc(p9,t3,a5).
tparc(t0,p6,a2).
tparc(t1,p5,a5).
tparc(t2,p3,a2).
tparcb(t2,p3,a0,a2).
tparc(t3,p2,a5).
tparc(t4,p4,a5).
tparc(t5,p7,a1).
tparc(t6,p1,a1).
tparc(t7,p3,a5).
tparc(t8,p8,a2).
tparc(t9,p6,a5).
tparc(t10,p7,a2).
tparc(t11,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p7,a1,0).
holdsbonds(p0,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
