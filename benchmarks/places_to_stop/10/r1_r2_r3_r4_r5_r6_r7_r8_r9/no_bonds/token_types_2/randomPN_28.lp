%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t1,a1).
ptarc(p0,t2,a0).
ptarc(p0,t5,a0).
ptarc(p0,t5,a1).
ptarc(p0,t7,a0).
ptarc(p5,t6,a0).
ptarc(p5,t8,a1).
ptarc(p6,t0,a0).
ptarc(p6,t0,a1).
ptarc(p7,t3,a0).
ptarc(p8,t4,a1).
ptarc(p8,t4,a0).
ptarc(p9,t9,a1).
tparc(t0,p2,a1).
tparc(t0,p3,a0).
tparc(t1,p1,a0).
tparc(t1,p1,a1).
tparc(t2,p5,a0).
tparc(t3,p6,a0).
tparc(t4,p1,a1).
tparc(t4,p1,a0).
tparc(t5,p1,a0).
tparc(t5,p1,a1).
tparc(t6,p7,a0).
tparc(t7,p8,a0).
tparc(t8,p5,a1).
tparc(t9,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
