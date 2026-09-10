%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a2).
ptarc(p2,t4,a0).
ptarc(p2,t5,a0).
ptarc(p3,t2,a0).
ptarc(p4,t3,a0).
ptarc(p5,t0,a2).
ptarc(p6,t1,a0).
ptarc(p7,t8,a2).
ptarcb(p7,t8,a2,a4).
ptarc(p8,t7,a0).
ptarc(p9,t9,a0).
tparc(t0,p7,a2).
tparc(t1,p4,a0).
tparc(t2,p2,a0).
tparc(t3,p9,a0).
tparc(t4,p2,a0).
tparc(t5,p5,a0).
tparc(t6,p6,a2).
tparc(t7,p1,a0).
tparc(t8,p8,a2).
tparcb(t8,p8,a2,a4).
tparc(t9,p3,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p2,a0,0).
holdsbonds(p7,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
