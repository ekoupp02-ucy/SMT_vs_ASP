%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p2,t0,a2).
ptarc(p3,t3,a5).
ptarc(p3,t3,a7).
ptarc(p3,t3,a2).
ptarc(p3,t7,a3).
ptarc(p4,t1,a2).
ptarcb(p4,t1,a5,a6).
ptarc(p5,t6,a7).
ptarc(p6,t5,a2).
ptarc(p7,t4,a2).
ptarc(p8,t1,a7).
ptarc(p9,t8,a2).
tparc(t0,p1,a2).
tparcb(t1,p5,a2,a7).
tparcb(t1,p5,a5,a6).
tparc(t2,p3,a3).
tparc(t3,p4,a2).
tparc(t3,p4,a5).
tparc(t3,p8,a7).
tparc(t4,p6,a2).
tparc(t5,p9,a2).
tparc(t6,p7,a7).
tparc(t7,p3,a3).
tparc(t8,p2,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p2,a2,0).
holds(p3,a7,0).
holdsbonds(p4,a5,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
