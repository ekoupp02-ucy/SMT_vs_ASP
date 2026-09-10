%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t1,a1).
ptarcb(p3,t4,a0,a1).
ptarc(p3,t5,a0).
ptarc(p4,t2,a0).
ptarcb(p5,t3,a0,a1).
ptarc(p8,t0,a1).
ptarc(p8,t0,a0).
ptarc(p9,t5,a1).
tparcb(t0,p2,a0,a1).
tparc(t1,p5,a0).
tparc(t1,p6,a1).
tparc(t2,p1,a0).
tparcb(t3,p3,a0,a1).
tparcb(t4,p2,a0,a1).
tparcb(t5,p8,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
