%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarcb(p0,t5,a0,a1).
ptarc(p2,t3,a0).
ptarc(p3,t1,a1).
ptarc(p3,t7,a0).
ptarcb(p4,t0,a0,a1).
ptarc(p5,t1,a0).
ptarc(p5,t7,a1).
ptarc(p7,t8,a1).
ptarc(p8,t6,a0).
ptarcb(p9,t2,a0,a1).
tparcb(t0,p5,a0,a1).
tparc(t1,p7,a0).
tparc(t1,p7,a1).
tparcb(t2,p3,a0,a1).
tparc(t3,p4,a0).
tparc(t4,p3,a0).
tparcb(t5,p6,a0,a1).
tparc(t6,p2,a0).
tparcb(t7,p7,a0,a1).
tparc(t8,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
