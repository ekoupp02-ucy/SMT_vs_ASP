%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t3,a4).
ptarc(p2,t6,a5).
ptarc(p2,t9,a6).
ptarc(p3,t11,a4).
ptarcb(p3,t11,a0,a4).
ptarc(p4,t8,a1).
ptarc(p5,t2,a5).
ptarc(p6,t7,a6).
ptarc(p6,t10,a6).
ptarc(p7,t1,a6).
ptarc(p8,t4,a4).
ptarc(p9,t0,a3).
tparc(t0,p1,a3).
tparc(t1,p6,a6).
tparc(t2,p1,a5).
tparc(t3,p3,a4).
tparc(t4,p1,a4).
tparc(t5,p4,a1).
tparc(t6,p5,a5).
tparc(t7,p2,a6).
tparc(t8,p7,a1).
tparc(t9,p8,a6).
tparc(t10,p6,a6).
tparc(t11,p9,a4).
tparcb(t11,p9,a0,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a7,0).
holds(p2,a5,0).
holds(p2,a6,0).
holds(p9,a3,0).
holdsbonds(p3,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
