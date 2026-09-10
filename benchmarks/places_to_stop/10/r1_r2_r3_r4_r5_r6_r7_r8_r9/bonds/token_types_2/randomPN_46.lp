%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t1,a1).
ptarc(p0,t4,a1).
ptarc(p0,t4,a0).
ptarc(p2,t0,a0).
ptarc(p2,t3,a0).
ptarcb(p3,t5,a0,a1).
ptarc(p4,t0,a1).
ptarcb(p5,t2,a0,a1).
ptarc(p9,t0,a0).
tparc(t0,p1,a0).
tparc(t0,p6,a1).
tparc(t1,p7,a1).
tparc(t1,p3,a0).
tparcb(t2,p4,a0,a1).
tparc(t3,p2,a0).
tparcb(t4,p3,a0,a1).
tparcb(t5,p5,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
