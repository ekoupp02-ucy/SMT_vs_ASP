%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p2,t0,a5).
ptarc(p3,t2,a4).
ptarc(p4,t4,a4).
ptarc(p5,t3,a3).
ptarc(p6,t6,a4).
ptarc(p7,t1,a4).
ptarc(p8,t7,a4).
ptarc(p9,t8,a2).
ptarcb(p9,t8,a3,a5).
tparc(t0,p9,a5).
tparc(t1,p3,a4).
tparc(t2,p4,a4).
tparc(t3,p2,a3).
tparc(t4,p5,a4).
tparc(t5,p6,a4).
tparc(t6,p7,a4).
tparc(t7,p1,a4).
tparc(t8,p8,a2).
tparcb(t8,p8,a3,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p9,a2,0).
holdsbonds(p9,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
