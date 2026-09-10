%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t8,a2).
ptarc(p3,t4,a1).
ptarc(p4,t5,a4).
ptarcb(p4,t5,a2,a5).
ptarc(p5,t0,a5).
ptarc(p6,t2,a1).
ptarc(p7,t6,a4).
ptarc(p8,t7,a2).
ptarc(p9,t3,a4).
tparc(t0,p1,a5).
tparc(t1,p8,a2).
tparc(t2,p3,a1).
tparc(t3,p4,a4).
tparc(t4,p5,a1).
tparc(t5,p7,a4).
tparcb(t5,p7,a2,a5).
tparc(t6,p6,a4).
tparc(t7,p2,a2).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p3,a1,0).
holds(p4,a4,0).
holdsbonds(p4,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
