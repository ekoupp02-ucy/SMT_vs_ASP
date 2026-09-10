%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a2).
ptarc(p2,t5,a4).
ptarc(p2,t8,a4).
ptarc(p3,t3,a5).
ptarc(p4,t0,a2).
ptarc(p5,t4,a4).
ptarc(p6,t6,a2).
ptarc(p7,t1,a4).
ptarcb(p7,t1,a1,a4).
ptarc(p8,t2,a0).
ptarc(p9,t9,a0).
tparc(t0,p6,a2).
tparc(t1,p5,a4).
tparcb(t1,p5,a1,a4).
tparc(t2,p9,a0).
tparc(t3,p4,a5).
tparc(t4,p2,a4).
tparc(t5,p2,a4).
tparc(t6,p1,a2).
tparc(t7,p7,a2).
tparc(t8,p8,a4).
tparc(t9,p3,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p3,a5,0).
holds(p8,a0,0).
holdsbonds(p7,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
