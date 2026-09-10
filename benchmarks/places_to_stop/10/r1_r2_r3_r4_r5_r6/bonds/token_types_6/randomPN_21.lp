%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarcb(p2,t3,a0,a3).
ptarc(p2,t5,a3).
ptarc(p3,t0,a1).
ptarcb(p3,t0,a4,a5).
ptarc(p5,t6,a0).
ptarc(p6,t2,a0).
ptarc(p7,t4,a0).
ptarc(p7,t4,a3).
ptarc(p8,t5,a0).
ptarc(p9,t7,a3).
tparcb(t0,p1,a4,a5).
tparc(t0,p4,a1).
tparc(t1,p5,a0).
tparc(t2,p9,a0).
tparcb(t3,p9,a0,a3).
tparc(t4,p8,a3).
tparc(t4,p2,a0).
tparc(t5,p6,a0).
tparc(t5,p6,a3).
tparc(t6,p7,a0).
tparc(t7,p3,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p3,a1,0).
holdsbonds(p2,a0,a3,0).
holdsbonds(p3,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
