import SceneKit
import UIKit

/// Soft HT SoftGroomKitBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKQBlooms(on: root)
        addHKQStems(on: root)
        addHKQLeaves(on: root)
        addHKQBees(on: root)
        addHKQDew(on: root)
        addHKQGrass(on: root)
        addHKQButterfly(on: root)
        addHKQStone(on: root)
        addHKQSoil(on: root)
        addHKQCloth(on: root)
        addHKQBase(on: root)
        addHKQShadow(on: root)
        polishSoftGroomKitBladeMossCrestMaterials(on: root)
    }

    private static func addHKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKQStems(on root: SCNNode) {
        if root.childNode(withName: "htHKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKQBees(on root: SCNNode) {
        if root.childNode(withName: "htHKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKQDew(on root: SCNNode) {
        if root.childNode(withName: "htHKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKQStone(on root: SCNNode) {
        if root.childNode(withName: "htHKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKQBase(on root: SCNNode) {
        if root.childNode(withName: "htHKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
