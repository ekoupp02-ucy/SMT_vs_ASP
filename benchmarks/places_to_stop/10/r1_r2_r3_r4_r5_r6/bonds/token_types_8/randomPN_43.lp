%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p2,t5,a2).
ptarc(p2,t7,a2).
ptarc(p3,t1,a7).
ptarc(p3,t6,a4).
ptarc(p5,t4,a6).
ptarc(p6,t3,a2).
ptarc(p7,t0,a3).
ptarc(p7,t0,a6).
ptarcb(p7,t0,a1,a5).
ptarc(p8,t8,a2).
ptarc(p9,t9,a2).
tparc(t0,p1,a3).
tparcb(t0,p5,a1,a5).
tparcb(t0,p5,a1,a6).
tparc(t1,p2,a7).
tparc(t2,p3,a4).
tparc(t3,p2,a2).
tparc(t4,p4,a6).
tparc(t5,p2,a2).
tparc(t6,p6,a4).
tparc(t7,p8,a2).
tparc(t8,p9,a2).
tparc(t9,p7,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p2,a2,0).
holds(p3,a7,0).
holds(p5,a6,0).
holds(p7,a3,0).
holdsbonds(p7,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
