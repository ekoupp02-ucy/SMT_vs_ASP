%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t3,a3).
ptarc(p3,t8,a5).
ptarc(p4,t7,a2).
ptarc(p6,t2,a5).
ptarc(p6,t5,a0).
ptarc(p7,t6,a0).
ptarc(p8,t4,a0).
ptarc(p9,t0,a3).
ptarc(p9,t0,a5).
ptarcb(p9,t0,a0,a1).
tparc(t0,p2,a5).
tparc(t0,p5,a3).
tparcb(t0,p7,a0,a1).
tparc(t1,p4,a2).
tparc(t2,p3,a5).
tparc(t3,p4,a3).
tparc(t4,p6,a0).
tparc(t5,p3,a0).
tparc(t6,p1,a0).
tparc(t7,p8,a2).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p3,a5,0).
holdsbonds(p9,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
