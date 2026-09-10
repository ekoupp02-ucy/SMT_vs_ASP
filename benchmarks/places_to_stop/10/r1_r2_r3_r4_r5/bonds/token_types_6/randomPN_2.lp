%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a2).
ptarc(p0,t4,a2).
ptarc(p2,t7,a2).
ptarc(p3,t2,a2).
ptarc(p4,t8,a2).
ptarc(p5,t5,a1).
ptarc(p6,t6,a5).
ptarc(p7,t1,a0).
ptarc(p8,t3,a5).
ptarcb(p8,t3,a0,a4).
ptarc(p9,t9,a5).
tparc(t0,p3,a2).
tparc(t1,p1,a0).
tparc(t2,p2,a2).
tparc(t3,p6,a5).
tparcb(t3,p6,a0,a4).
tparc(t4,p4,a2).
tparc(t5,p3,a1).
tparc(t6,p9,a5).
tparc(t7,p7,a2).
tparc(t8,p8,a2).
tparc(t9,p5,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p5,a1,0).
holds(p6,a5,0).
holdsbonds(p8,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
