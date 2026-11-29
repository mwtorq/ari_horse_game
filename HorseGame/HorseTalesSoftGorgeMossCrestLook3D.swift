import SceneKit
import UIKit

/// Soft HT SoftGorgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGorgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFueBlooms(on: root)
        addFueStems(on: root)
        addFueLeaves(on: root)
        addFueBees(on: root)
        addFueDew(on: root)
        addFueGrass(on: root)
        addFueButterfly(on: root)
        addFueStone(on: root)
        addFueSoil(on: root)
        addFueCloth(on: root)
        addFueBase(on: root)
        addFueShadow(on: root)
        polishSoftGorgeMossCrestMaterials(on: root)
    }

    private static func addFueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGorgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFueStems(on root: SCNNode) {
        if root.childNode(withName: "htFueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGorgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGorgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFueBees(on root: SCNNode) {
        if root.childNode(withName: "htFueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGorgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFueDew(on root: SCNNode) {
        if root.childNode(withName: "htFueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGorgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFueGrass(on root: SCNNode) {
        if root.childNode(withName: "htFueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGorgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGorgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFueStone(on root: SCNNode) {
        if root.childNode(withName: "htFueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGorgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFueSoil(on root: SCNNode) {
        if root.childNode(withName: "htFueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGorgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFueCloth(on root: SCNNode) {
        if root.childNode(withName: "htFueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGorgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFueBase(on root: SCNNode) {
        if root.childNode(withName: "htFueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGorgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFueShadow(on root: SCNNode) {
        if root.childNode(withName: "htFueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFueShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGorgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGorgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
