%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p2,t8,a3).
ptarc(p3,t4,a5).
ptarc(p4,t5,a5).
ptarc(p5,t1,a3).
ptarc(p6,t3,a5).
ptarc(p7,t6,a3).
ptarc(p8,t7,a5).
ptarcb(p8,t7,a0,a5).
ptarc(p9,t0,a0).
tparc(t0,p1,a0).
tparc(t1,p7,a3).
tparc(t2,p8,a5).
tparc(t3,p3,a5).
tparc(t4,p5,a5).
tparc(t5,p6,a5).
tparc(t6,p2,a3).
tparc(t7,p4,a5).
tparcb(t7,p4,a0,a5).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p2,a3,0).
holdsbonds(p8,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
