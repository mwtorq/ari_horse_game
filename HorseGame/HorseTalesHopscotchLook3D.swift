import SceneKit
import UIKit

/// Soft HT Hopscotch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHopscotchLook3D {

    static func applyAll(on root: SCNNode) {
        addHopSquares(on: root)
        addHopChalk(on: root)
        addHopNumbers(on: root)
        addHopStone(on: root)
        addHopBorder(on: root)
        addHopBucket(on: root)
        addHopShoe(on: root)
        addHopFlowers(on: root)
        addHopSign(on: root)
        addHopPost(on: root)
        addHopBase(on: root)
        addHopShadow(on: root)
        polishHopscotchMaterials(on: root)
    }

    private static func addHopSquares(on root: SCNNode) {
        if root.childNode(withName: "htHopSquares", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopSquares"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let s = GeometryKit3D.hopscotchSquare(index: i)
            let row = i / 2; let col = i % 2
            if i == 0 || i == 7 {
                s.position = SCNVector3(p.x + 1.5, 0.02, p.z + 0.5 + Float(i) * 0.4)
            } else {
                s.position = SCNVector3(p.x + 1.3 + Float(col) * 0.5, 0.02, p.z + 0.9 + Float(row) * 0.45)
            }
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addHopChalk(on root: SCNNode) {
        if root.childNode(withName: "htHopChalk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopChalk"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let c = GeometryKit3D.hopscotchChalk(index: i)
            c.position = SCNVector3(p.x + 2.2, 0.03, p.z + 0.8 + Float(i) * 0.1)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addHopNumbers(on root: SCNNode) {
        if root.childNode(withName: "htHopNumbers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopNumbers"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let n = GeometryKit3D.hopscotchNumber(index: i)
            n.position = SCNVector3(p.x + 1.5, 0.04, p.z + 0.5 + Float(i) * 0.4)
            group.addChildNode(n)
        }
        root.addChildNode(group)
    }

    private static func addHopStone(on root: SCNNode) {
        if root.childNode(withName: "htHopStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopStone"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.hopscotchStone()
        s.position = SCNVector3(p.x + 1.5, 0.05, p.z + 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addHopBorder(on root: SCNNode) {
        if root.childNode(withName: "htHopBorder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopBorder"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.hopscotchBorder()
        b.position = SCNVector3(p.x + 1.5, 0.015, p.z + 1.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addHopBucket(on root: SCNNode) {
        if root.childNode(withName: "htHopBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopBucket"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.hopscotchBucket()
        b.position = SCNVector3(p.x + 2.3, 0.1, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addHopShoe(on root: SCNNode) {
        if root.childNode(withName: "htHopShoe", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopShoe"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.hopscotchShoe()
        s.position = SCNVector3(p.x + 2.1, 0.04, p.z + 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addHopFlowers(on root: SCNNode) {
        if root.childNode(withName: "htHopFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopFlowers"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let f = GeometryKit3D.hopscotchFlower(index: i)
            f.position = SCNVector3(p.x + 1.0 + Float(i) * 0.15, 0.06, p.z + 0.4)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addHopSign(on root: SCNNode) {
        if root.childNode(withName: "htHopSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopSign"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.hopscotchSign()
        s.position = SCNVector3(p.x + 0.9, 0.7, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addHopPost(on root: SCNNode) {
        if root.childNode(withName: "htHopPost", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopPost"
        let p = WorldCoords3D.place(.lawn)
        let post = GeometryKit3D.hopscotchPost()
        post.position = SCNVector3(p.x + 0.9, 0.3, p.z + 0.5)
        group.addChildNode(post)
        root.addChildNode(group)
    }

    private static func addHopBase(on root: SCNNode) {
        if root.childNode(withName: "htHopBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.hopscotchBase()
        b.position = SCNVector3(p.x + 1.5, 0.01, p.z + 1.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addHopShadow(on root: SCNNode) {
        if root.childNode(withName: "htHopShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHopShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.hopscotchShadow()
        sh.position = SCNVector3(p.x + 1.5, 0.005, p.z + 1.8)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishHopscotchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
