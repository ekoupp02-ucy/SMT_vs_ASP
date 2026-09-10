%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a0).
ptarc(p2,t5,a0).
ptarcb(p2,t5,a0,a1).
ptarc(p3,t3,a2).
ptarc(p5,t0,a2).
ptarc(p5,t0,a3).
ptarc(p5,t0,a5).
ptarc(p6,t4,a5).
ptarc(p7,t2,a2).
ptarc(p8,t7,a0).
ptarc(p9,t1,a0).
tparcb(t0,p6,a2,a5).
tparc(t0,p1,a3).
tparc(t1,p2,a0).
tparc(t2,p3,a2).
tparc(t3,p5,a2).
tparc(t4,p4,a5).
tparc(t5,p7,a0).
tparcb(t5,p7,a0,a1).
tparc(t6,p8,a0).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p3,a2,0).
holds(p5,a3,0).
holds(p5,a5,0).
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
