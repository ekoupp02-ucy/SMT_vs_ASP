%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p0,t6,a0).
ptarc(p2,t5,a0).
ptarc(p2,t7,a3).
ptarc(p3,t2,a2).
ptarcb(p4,t0,a0,a4).
ptarc(p7,t4,a4).
ptarc(p7,t4,a7).
ptarc(p7,t4,a0).
ptarc(p8,t1,a2).
ptarc(p9,t8,a3).
tparcb(t0,p1,a0,a4).
tparc(t1,p3,a2).
tparc(t2,p9,a2).
tparc(t3,p3,a4).
tparc(t4,p4,a7).
tparc(t4,p4,a4).
tparc(t4,p6,a0).
tparc(t5,p7,a0).
tparc(t6,p8,a0).
tparc(t7,p9,a3).
tparc(t8,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a3,0).
holds(p3,a2,0).
holds(p7,a7,0).
holdsbonds(p4,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
