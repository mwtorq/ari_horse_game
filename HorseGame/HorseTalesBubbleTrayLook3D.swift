import SceneKit
import UIKit

/// Soft HT BubbleTray accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBubbleTrayLook3D {

    static func applyAll(on root: SCNNode) {
        addBubblePan(on: root)
        addBubbleSoap(on: root)
        addBubbleWands(on: root)
        addBubbleOrbs(on: root)
        addBubbleBottle(on: root)
        addBubbleTable(on: root)
        addBubbleStool(on: root)
        addBubbleTowel(on: root)
        addBubbleFunnel(on: root)
        addBubbleSign(on: root)
        addBubbleBase(on: root)
        addBubbleShadow(on: root)
        polishBubbleTrayMaterials(on: root)
    }

    private static func addBubblePan(on root: SCNNode) {
        if root.childNode(withName: "htBubblePan", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubblePan"
        let p = WorldCoords3D.place(.lawn)
        let pan = GeometryKit3D.bubbleTrayPan()
        pan.position = SCNVector3(p.x + 1.0, 0.6, p.z + 1.2)
        group.addChildNode(pan)
        root.addChildNode(group)
    }

    private static func addBubbleSoap(on root: SCNNode) {
        if root.childNode(withName: "htBubbleSoap", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleSoap"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.bubbleTraySoap()
        s.position = SCNVector3(p.x + 1.25, 0.6, p.z + 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBubbleWands(on root: SCNNode) {
        if root.childNode(withName: "htBubbleWands", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleWands"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let w = GeometryKit3D.bubbleTrayWand(index: i)
            w.position = SCNVector3(p.x + 0.7 + Float(i) * 0.15, 0.7, p.z + 1.35)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addBubbleOrbs(on root: SCNNode) {
        if root.childNode(withName: "htBubbleOrbs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleOrbs"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let b = GeometryKit3D.bubbleTrayBubble(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.12, 0.9 + Float(i % 3) * 0.15, p.z + 1.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addBubbleBottle(on root: SCNNode) {
        if root.childNode(withName: "htBubbleBottle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleBottle"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.bubbleTrayBottle()
        b.position = SCNVector3(p.x + 1.35, 0.65, p.z + 1.05)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBubbleTable(on root: SCNNode) {
        if root.childNode(withName: "htBubbleTable", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleTable"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.bubbleTrayTable()
        t.position = SCNVector3(p.x + 1.0, 0.25, p.z + 1.2)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addBubbleStool(on root: SCNNode) {
        if root.childNode(withName: "htBubbleStool", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleStool"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.bubbleTrayStool()
        s.position = SCNVector3(p.x + 1.0, 0, p.z + 1.8)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBubbleTowel(on root: SCNNode) {
        if root.childNode(withName: "htBubbleTowel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleTowel"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.bubbleTrayTowel()
        t.position = SCNVector3(p.x + 0.7, 0.52, p.z + 1.1)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addBubbleFunnel(on root: SCNNode) {
        if root.childNode(withName: "htBubbleFunnel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleFunnel"
        let p = WorldCoords3D.place(.lawn)
        let f = GeometryKit3D.bubbleTrayFunnel()
        f.position = SCNVector3(p.x + 1.15, 0.65, p.z + 1.35)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addBubbleSign(on root: SCNNode) {
        if root.childNode(withName: "htBubbleSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleSign"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.bubbleTraySign()
        s.position = SCNVector3(p.x + 1.0, 0.9, p.z + 0.95)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBubbleBase(on root: SCNNode) {
        if root.childNode(withName: "htBubbleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.bubbleTrayBase()
        b.position = SCNVector3(p.x + 1.0, 0.01, p.z + 1.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBubbleShadow(on root: SCNNode) {
        if root.childNode(withName: "htBubbleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBubbleShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.bubbleTrayShadow()
        sh.position = SCNVector3(p.x + 1.0, 0.005, p.z + 1.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishBubbleTrayMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
