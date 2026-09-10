%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t6,a1).
ptarc(p3,t8,a0).
ptarc(p4,t3,a0).
ptarc(p5,t4,a0).
ptarcb(p5,t4,a1,a4).
ptarc(p6,t5,a1).
ptarc(p7,t0,a3).
ptarc(p8,t1,a1).
ptarc(p9,t7,a4).
tparc(t0,p1,a3).
tparc(t1,p6,a1).
tparc(t2,p5,a0).
tparc(t3,p3,a0).
tparc(t4,p4,a0).
tparcb(t4,p4,a1,a4).
tparc(t5,p2,a1).
tparc(t6,p7,a1).
tparc(t7,p8,a4).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p7,a3,0).
holdsbonds(p5,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
