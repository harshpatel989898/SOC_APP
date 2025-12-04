
import 'package:flutter/material.dart';

import 'ColorCode.dart';
import 'Utils.dart';

class DraggableFloatingActionButton extends StatefulWidget {

  final VoidCallback onPressed;
  final String tag;

  DraggableFloatingActionButton({
    required this.onPressed, required this.tag,
  });

  @override
  State<StatefulWidget> createState() => _DraggableFloatingActionButtonState();
}

class _DraggableFloatingActionButtonState extends State<DraggableFloatingActionButton> {

  bool _isDragging = false;
  late Offset _offset;

  @override
  void initState() {
    super.initState();
    _offset = Offset(290,610);
  }

  void _updatePosition(PointerMoveEvent pointerMoveEvent) {
    double newOffsetX = _offset.dx + pointerMoveEvent.delta.dx;
    double newOffsetY = _offset.dy + pointerMoveEvent.delta.dy;

    setState(() {

      double screenHightSize=MediaQuery.of(context).size.height-120;
      double screenWidthSize=MediaQuery.of(context).size.width-50;


      //if(newOffsetX < 305 && newOffsetX > 2 && newOffsetY < 620 && newOffsetY > 5)
      if(newOffsetX < screenWidthSize && newOffsetX > 2 && newOffsetY < screenHightSize && newOffsetY > 5)
      {
        _offset = Offset(newOffsetX, newOffsetY);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: _offset.dx,
      top: _offset.dy,
      child: Listener(
        onPointerMove: (PointerMoveEvent pointerMoveEvent) {
          _updatePosition(pointerMoveEvent);

          setState(() {
            _isDragging = true;
          });
        },
        onPointerUp: (PointerUpEvent pointerUpEvent) {
          print('onPointerUp');

          if (_isDragging) {
            setState(() {
              _isDragging = false;
            });
          }
        },
        child: FloatingActionButton(
          heroTag: widget.tag,
          onPressed: () {
            widget.onPressed();
          },
          shape: CircleBorder(), // 🔹 Ensures round shape
          backgroundColor: Utils.getColor(ColorCode.orange),
          child: Icon(Icons.add,color: Utils.getColor(ColorCode.white),),
        ),
      ),
    );
  }
}