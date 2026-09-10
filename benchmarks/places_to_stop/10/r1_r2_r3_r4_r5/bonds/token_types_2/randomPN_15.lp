%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t0,a0,a1).
ptarc(p0,t2,a1).
ptarc(p3,t7,a1).
ptarcb(p4,t3,a0,a1).
ptarcb(p5,t1,a0,a1).
ptarc(p6,t5,a1).
ptarc(p7,t6,a1).
ptarc(p8,t4,a1).
tparcb(t0,p7,a0,a1).
tparcb(t1,p6,a0,a1).
tparc(t2,p3,a1).
tparcb(t3,p1,a0,a1).
tparc(t4,p5,a1).
tparc(t5,p2,a1).
tparc(t6,p6,a1).
tparc(t7,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
