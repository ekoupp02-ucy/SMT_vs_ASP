%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t0,a0).
ptarcb(p2,t0,a4,a6).
ptarc(p3,t3,a3).
ptarc(p4,t3,a4).
ptarcb(p4,t3,a2,a7).
ptarc(p5,t1,a2).
ptarc(p6,t4,a7).
ptarc(p6,t6,a0).
ptarc(p7,t5,a0).
ptarc(p8,t7,a4).
ptarc(p9,t1,a3).
tparc(t0,p7,a0).
tparcb(t0,p7,a4,a6).
tparc(t1,p2,a2).
tparc(t1,p2,a3).
tparc(t2,p3,a1).
tparc(t3,p1,a4).
tparcb(t3,p1,a2,a7).
tparc(t3,p9,a3).
tparc(t4,p1,a7).
tparc(t5,p4,a0).
tparc(t6,p6,a0).
tparc(t7,p6,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p2,a0,0).
holds(p3,a3,0).
holdsbonds(p2,a4,a6,0).
holdsbonds(p4,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
