%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a5).
ptarc(p2,t6,a2).
ptarc(p3,t2,a2).
ptarc(p4,t0,a4).
ptarc(p5,t8,a4).
ptarc(p6,t5,a2).
ptarcb(p6,t5,a4,a5).
ptarc(p7,t3,a2).
ptarc(p8,t1,a2).
ptarc(p9,t4,a4).
tparc(t0,p5,a4).
tparc(t1,p3,a2).
tparc(t2,p6,a2).
tparc(t3,p4,a2).
tparc(t4,p1,a4).
tparc(t5,p2,a2).
tparcb(t5,p2,a4,a5).
tparc(t6,p7,a2).
tparc(t7,p8,a5).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p2,a2,0).
holdsbonds(p6,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
