%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p5,t0,a0).
ptarc(p5,t0,a2).
ptarc(p5,t0,a1).
ptarc(p5,t0,a3).
ptarc(p5,t3,a2).
ptarc(p5,t7,a0).
ptarc(p6,t2,a3).
ptarc(p7,t4,a2).
ptarc(p8,t6,a1).
ptarc(p9,t5,a1).
ptarc(p9,t5,a2).
ptarcb(p9,t5,a0,a3).
tparc(t0,p1,a2).
tparc(t0,p1,a1).
tparc(t0,p4,a0).
tparc(t0,p4,a3).
tparc(t1,p5,a1).
tparc(t2,p2,a3).
tparc(t3,p7,a2).
tparc(t4,p5,a2).
tparc(t5,p3,a2).
tparc(t5,p1,a1).
tparcb(t5,p6,a0,a3).
tparc(t6,p3,a1).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p5,a2,0).
holdsbonds(p9,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
