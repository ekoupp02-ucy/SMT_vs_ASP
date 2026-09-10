%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p0,t8,a1).
ptarc(p2,t3,a2).
ptarc(p3,t7,a2).
ptarc(p5,t5,a2).
ptarcb(p6,t0,a2,a4).
ptarc(p7,t6,a0).
ptarc(p8,t1,a1).
ptarc(p9,t4,a0).
ptarc(p9,t4,a5).
ptarc(p9,t4,a2).
tparcb(t0,p5,a2,a4).
tparc(t1,p1,a1).
tparc(t2,p5,a5).
tparc(t3,p3,a2).
tparc(t4,p6,a2).
tparc(t4,p6,a5).
tparc(t4,p7,a0).
tparc(t5,p2,a2).
tparc(t6,p4,a0).
tparc(t7,p8,a2).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p7,a0,0).
holdsbonds(p6,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
