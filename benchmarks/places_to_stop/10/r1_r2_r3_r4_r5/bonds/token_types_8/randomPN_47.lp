%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t5,a0).
ptarc(p3,t2,a5).
ptarc(p4,t0,a2).
ptarcb(p4,t0,a4,a7).
ptarc(p6,t3,a2).
ptarc(p7,t4,a2).
ptarc(p8,t6,a0).
ptarc(p9,t7,a7).
tparcb(t0,p2,a4,a7).
tparcb(t0,p2,a2,a7).
tparc(t1,p7,a2).
tparc(t2,p4,a5).
tparc(t3,p1,a2).
tparc(t4,p3,a2).
tparc(t5,p8,a0).
tparc(t6,p7,a0).
tparc(t7,p6,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p3,a5,0).
holdsbonds(p4,a4,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
