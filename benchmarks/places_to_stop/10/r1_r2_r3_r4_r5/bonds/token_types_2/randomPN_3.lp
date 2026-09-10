%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t3,a0).
ptarc(p3,t0,a0).
ptarc(p3,t0,a1).
ptarc(p4,t2,a1).
ptarc(p5,t6,a1).
ptarc(p7,t5,a0).
ptarc(p8,t7,a1).
ptarc(p8,t7,a0).
ptarcb(p9,t4,a0,a1).
ptarc(p9,t6,a0).
tparc(t0,p6,a0).
tparc(t0,p6,a1).
tparc(t1,p8,a0).
tparc(t2,p3,a1).
tparc(t3,p4,a0).
tparcb(t4,p2,a0,a1).
tparc(t5,p1,a0).
tparcb(t6,p2,a0,a1).
tparc(t7,p5,a1).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p3,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
