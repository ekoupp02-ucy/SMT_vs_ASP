%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p0,t8,a5).
ptarc(p2,t1,a7).
ptarc(p2,t3,a2).
ptarc(p3,t0,a2).
ptarc(p4,t2,a7).
ptarc(p4,t11,a6).
ptarc(p5,t6,a7).
ptarc(p6,t7,a2).
ptarc(p7,t5,a6).
ptarc(p8,t9,a2).
ptarcb(p8,t9,a5,a7).
ptarc(p9,t10,a7).
tparc(t0,p1,a2).
tparc(t1,p1,a7).
tparc(t2,p5,a7).
tparc(t3,p5,a2).
tparc(t4,p6,a2).
tparc(t5,p4,a6).
tparc(t6,p8,a7).
tparc(t7,p3,a2).
tparc(t8,p7,a5).
tparc(t9,p2,a2).
tparcb(t9,p2,a5,a7).
tparc(t10,p5,a7).
tparc(t11,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p4,a6,0).
holdsbonds(p8,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
