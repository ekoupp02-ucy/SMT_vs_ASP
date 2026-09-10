%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p2,t0,a6).
ptarc(p2,t0,a7).
ptarc(p2,t0,a5).
ptarc(p2,t6,a1).
ptarc(p2,t8,a0).
ptarc(p3,t2,a6).
ptarc(p3,t4,a1).
ptarc(p4,t5,a4).
ptarcb(p5,t3,a3,a9).
ptarc(p6,t7,a1).
ptarcb(p6,t7,a0,a4).
ptarc(p8,t9,a8).
ptarc(p9,t10,a0).
tparc(t0,p1,a6).
tparc(t0,p7,a7).
tparc(t0,p7,a5).
tparc(t1,p4,a4).
tparc(t2,p2,a6).
tparcb(t3,p7,a3,a9).
tparc(t4,p2,a1).
tparc(t5,p3,a4).
tparc(t6,p5,a1).
tparc(t7,p1,a1).
tparcb(t7,p9,a0,a4).
tparc(t8,p6,a0).
tparc(t9,p7,a8).
tparc(t10,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a1,0).
holds(p2,a5,0).
holds(p2,a6,0).
holds(p2,a7,0).
holds(p8,a8,0).
holdsbonds(p5,a3,a9,0).
holdsbonds(p6,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
