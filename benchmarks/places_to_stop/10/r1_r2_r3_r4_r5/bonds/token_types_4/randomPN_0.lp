%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p0,t8,a1).
ptarc(p3,t3,a3).
ptarc(p3,t6,a0).
ptarc(p4,t1,a0).
ptarc(p5,t7,a3).
ptarc(p7,t5,a0).
ptarc(p8,t0,a0).
ptarc(p8,t0,a3).
ptarcb(p8,t0,a1,a2).
ptarc(p9,t4,a0).
tparc(t0,p1,a0).
tparc(t0,p2,a3).
tparcb(t0,p2,a1,a2).
tparc(t1,p7,a0).
tparc(t2,p4,a2).
tparc(t3,p5,a3).
tparc(t4,p4,a0).
tparc(t5,p3,a0).
tparc(t6,p5,a0).
tparc(t7,p8,a3).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p3,a0,0).
holds(p3,a3,0).
holdsbonds(p8,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
