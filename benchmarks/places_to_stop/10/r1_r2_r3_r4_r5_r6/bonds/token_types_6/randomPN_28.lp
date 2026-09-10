%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a1).
ptarc(p0,t5,a4).
ptarc(p2,t2,a1).
ptarc(p2,t3,a1).
ptarc(p5,t8,a1).
ptarc(p6,t1,a1).
ptarc(p7,t6,a5).
ptarc(p8,t7,a1).
ptarc(p9,t0,a2).
ptarc(p9,t0,a5).
ptarcb(p9,t0,a1,a4).
tparc(t0,p1,a2).
tparc(t0,p7,a5).
tparcb(t0,p7,a1,a4).
tparc(t1,p2,a1).
tparc(t2,p2,a1).
tparc(t3,p8,a1).
tparc(t4,p2,a1).
tparc(t5,p6,a4).
tparc(t6,p4,a5).
tparc(t7,p5,a1).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p7,a5,0).
holds(p9,a2,0).
holdsbonds(p9,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
