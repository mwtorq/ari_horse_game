import SceneKit
import UIKit

/// Soft HT LadderLean accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLadderLeanLook3D {

    static func applyAll(on root: SCNNode) {
        addLadderRails(on: root)
        addLadderRungs(on: root)
        addLadderRope(on: root)
        addLadderBucket(on: root)
        addLadderPaint(on: root)
        addLadderBrush(on: root)
        addLadderCloth(on: root)
        addLadderPegs(on: root)
        addLadderShoes(on: root)
        addLadderProp(on: root)
        addLadderBase(on: root)
        addLadderShadow(on: root)
        polishLadderLeanMaterials(on: root)
    }

    private static func addLadderRails(on root: SCNNode) {
        if root.childNode(withName: "htLadderRails", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderRails"
        let p = WorldCoords3D.place(.barn)
        let r = GeometryKit3D.ladderLeanRails()
        r.position = SCNVector3(p.x + 1.2, 0.0, p.z - 0.5)
        r.eulerAngles.x = -0.25
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addLadderRungs(on root: SCNNode) {
        if root.childNode(withName: "htLadderRungs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderRungs"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<6 {
            let rung = GeometryKit3D.ladderLeanRung(index: i)
            rung.position = SCNVector3(p.x + 1.2, 0.2 + Float(i) * 0.2, p.z - 0.5 - Float(i) * 0.05)
            group.addChildNode(rung)
        }
        root.addChildNode(group)
    }

    private static func addLadderRope(on root: SCNNode) {
        if root.childNode(withName: "htLadderRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderRope"
        let p = WorldCoords3D.place(.barn)
        let rope = GeometryKit3D.ladderLeanRope()
        rope.position = SCNVector3(p.x + 1.35, 0.8, p.z - 0.45)
        group.addChildNode(rope)
        root.addChildNode(group)
    }

    private static func addLadderBucket(on root: SCNNode) {
        if root.childNode(withName: "htLadderBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderBucket"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.ladderLeanBucket()
        b.position = SCNVector3(p.x + 1.0, 0.12, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addLadderPaint(on root: SCNNode) {
        if root.childNode(withName: "htLadderPaint", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderPaint"
        let p = WorldCoords3D.place(.barn)
        let p2 = GeometryKit3D.ladderLeanPaint()
        p2.position = SCNVector3(p.x + 1.0, 0.25, p.z - 0.4)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addLadderBrush(on root: SCNNode) {
        if root.childNode(withName: "htLadderBrush", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderBrush"
        let p = WorldCoords3D.place(.barn)
        let br = GeometryKit3D.ladderLeanBrush()
        br.position = SCNVector3(p.x + 1.1, 0.2, p.z - 0.35)
        group.addChildNode(br)
        root.addChildNode(group)
    }

    private static func addLadderCloth(on root: SCNNode) {
        if root.childNode(withName: "htLadderCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.ladderLeanCloth()
        c.position = SCNVector3(p.x + 1.2, 0.05, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addLadderPegs(on root: SCNNode) {
        if root.childNode(withName: "htLadderPegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderPegs"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let peg = GeometryKit3D.ladderLeanPeg(index: i)
            peg.position = SCNVector3(p.x + 1.0 + Float(i) * 0.4, 1.2, p.z - 0.55)
            group.addChildNode(peg)
        }
        root.addChildNode(group)
    }

    private static func addLadderShoes(on root: SCNNode) {
        if root.childNode(withName: "htLadderShoes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderShoes"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let s = GeometryKit3D.ladderLeanShoe(index: i)
            s.position = SCNVector3(p.x + 1.05 + Float(i) * 0.3, 0.04, p.z - 0.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addLadderProp(on root: SCNNode) {
        if root.childNode(withName: "htLadderProp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderProp"
        let p = WorldCoords3D.place(.barn)
        let prop = GeometryKit3D.ladderLeanProp()
        prop.position = SCNVector3(p.x + 1.4, 0.3, p.z - 0.6)
        group.addChildNode(prop)
        root.addChildNode(group)
    }

    private static func addLadderBase(on root: SCNNode) {
        if root.childNode(withName: "htLadderBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.ladderLeanBase()
        b.position = SCNVector3(p.x + 1.2, 0.01, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addLadderShadow(on root: SCNNode) {
        if root.childNode(withName: "htLadderShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLadderShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.ladderLeanShadow()
        sh.position = SCNVector3(p.x + 1.2, 0.005, p.z - 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishLadderLeanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
