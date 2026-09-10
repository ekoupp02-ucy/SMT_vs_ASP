%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p2,t1,a3).
ptarc(p3,t7,a0).
ptarc(p4,t8,a4).
ptarc(p5,t4,a4).
ptarc(p6,t5,a4).
ptarc(p7,t6,a0).
ptarc(p8,t0,a0).
ptarc(p9,t3,a5).
ptarcb(p9,t3,a0,a3).
tparc(t0,p7,a0).
tparc(t1,p1,a3).
tparc(t2,p6,a4).
tparc(t3,p3,a5).
tparcb(t3,p3,a0,a3).
tparc(t4,p2,a4).
tparc(t5,p4,a4).
tparc(t6,p5,a0).
tparc(t7,p8,a0).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p9,a5,0).
holdsbonds(p9,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
