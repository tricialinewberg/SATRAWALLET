import 'dart:async';

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart';
import 'package:flutter/material.dart';

import '../route_observer.dart';
import '../routes.dart';
import '../services/breez_service.dart';
import '../theme/colors.dart';

/// App-wide incoming-payment banner.
///
/// The first payments snapshot only establishes a baseline, preventing old
/// payments from being announced after a reconnect. The calculator is the
/// privacy/lock screen, so payments observed while it is visible are marked
/// as seen without rendering anything or queueing a later announcement.
class PaymentReceivedBanner extends StatefulWidget {
  const PaymentReceivedBanner({required this.child, super.key});

  final Widget child;

  @override
  State<PaymentReceivedBanner> createState() => _PaymentReceivedBannerState();
}

class _PaymentReceivedBannerState extends State<PaymentReceivedBanner>
    with SingleTickerProviderStateMixin {
  static const _entranceMs = 350;
  static const _holdMs = 2200;
  static const _exitMs = 450;

  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<double> _scale;
  late final Animation<Offset> _slide;
  StreamSubscription<List<Payment>>? _paymentsSubscription;
  final Set<String> _seenCompletedReceiveIds = {};
  bool _paymentsBaselineSet = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: _entranceMs + _holdMs + _exitMs),
    );
    _opacity = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: _entranceMs.toDouble(),
      ),
      TweenSequenceItem(
        tween: ConstantTween(1.0),
        weight: _holdMs.toDouble(),
      ),
      TweenSequenceItem(
        tween:
            Tween(begin: 1.0, end: 0.0).chain(CurveTween(curve: Curves.easeIn)),
        weight: _exitMs.toDouble(),
      ),
    ]).animate(_controller);
    _scale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.88, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: _entranceMs.toDouble(),
      ),
      TweenSequenceItem(
        tween: ConstantTween(1.0),
        weight: (_holdMs + _exitMs).toDouble(),
      ),
    ]).animate(_controller);
    _slide = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(begin: const Offset(0, -0.3), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: _entranceMs.toDouble(),
      ),
      TweenSequenceItem(
        tween: ConstantTween(Offset.zero),
        weight: (_holdMs + _exitMs).toDouble(),
      ),
    ]).animate(_controller);
    _paymentsSubscription =
        BreezService.instance.paymentsStream.listen(_onPaymentsUpdate);
    satraRouteObserver.currentRoute.addListener(_onRouteChanged);
  }

  void _onPaymentsUpdate(List<Payment> payments) {
    final completedReceives = payments.where(
      (payment) =>
          payment.paymentType == PaymentType.receive &&
          payment.status == PaymentStatus.completed,
    );

    if (!_paymentsBaselineSet) {
      _seenCompletedReceiveIds.addAll(completedReceives.map((p) => p.id));
      _paymentsBaselineSet = true;
      return;
    }

    var receivedNewPayment = false;
    for (final payment in completedReceives) {
      receivedNewPayment |= _seenCompletedReceiveIds.add(payment.id);
    }
    if (receivedNewPayment &&
        satraRouteObserver.currentRoute.value != SatraRoutes.calculator) {
      _controller.forward(from: 0);
    }
  }

  void _onRouteChanged() {
    if (satraRouteObserver.currentRoute.value == SatraRoutes.calculator) {
      _controller.reset();
    }
  }

  @override
  void dispose() {
    satraRouteObserver.currentRoute.removeListener(_onRouteChanged);
    _paymentsSubscription?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        ValueListenableBuilder<String?>(
          valueListenable: satraRouteObserver.currentRoute,
          builder: (context, routeName, _) {
            if (routeName == null || routeName == SatraRoutes.calculator) {
              return const SizedBox.shrink();
            }
            return Positioned(
              top: MediaQuery.paddingOf(context).top + 20,
              left: 24,
              right: 24,
              child: IgnorePointer(
                child: Center(
                  child: FadeTransition(
                    opacity: _opacity,
                    child: SlideTransition(
                      position: _slide,
                      child: ScaleTransition(
                        scale: _scale,
                        child: Container(
                          key: const ValueKey('payment_received_banner'),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: SatraColors.navy,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  color: SatraColors.success,
                                  shape: BoxShape.circle,
                                ),
                                child: SizedBox(
                                  width: 36,
                                  height: 36,
                                  child: Icon(
                                    Icons.arrow_downward,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),
                              Flexible(
                                child: Text(
                                  'Pagamento recebido',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
