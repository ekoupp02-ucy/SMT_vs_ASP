%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p0,t6,a4).
ptarc(p2,t2,a1).
ptarc(p4,t3,a2).
ptarc(p4,t3,a4).
ptarc(p4,t3,a0).
ptarc(p5,t0,a1).
ptarc(p6,t7,a4).
ptarc(p7,t5,a4).
ptarcb(p8,t8,a0,a4).
ptarc(p9,t1,a4).
tparc(t0,p2,a1).
tparc(t1,p1,a4).
tparc(t2,p4,a1).
tparc(t3,p8,a4).
tparcb(t3,p3,a0,a2).
tparc(t4,p6,a2).
tparc(t5,p5,a4).
tparc(t6,p6,a4).
tparc(t7,p7,a4).
tparcb(t8,p9,a0,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p2,a1,0).
holdsbonds(p8,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
