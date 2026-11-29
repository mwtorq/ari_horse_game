import SceneKit
import UIKit

/// Soft HT SoftSundialPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSundialPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqeBlooms(on: root)
        addSqeStems(on: root)
        addSqeLeaves(on: root)
        addSqeBees(on: root)
        addSqeDew(on: root)
        addSqeGrass(on: root)
        addSqeButterfly(on: root)
        addSqeStone(on: root)
        addSqeSoil(on: root)
        addSqeCloth(on: root)
        addSqeBase(on: root)
        addSqeShadow(on: root)
        polishSoftSundialPlateMossCrestMaterials(on: root)
    }

    private static func addSqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSundialPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqeStems(on root: SCNNode) {
        if root.childNode(withName: "htSqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSundialPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSundialPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqeBees(on root: SCNNode) {
        if root.childNode(withName: "htSqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSundialPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqeDew(on root: SCNNode) {
        if root.childNode(withName: "htSqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSundialPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSundialPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSundialPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqeStone(on root: SCNNode) {
        if root.childNode(withName: "htSqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSundialPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSundialPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSundialPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqeBase(on root: SCNNode) {
        if root.childNode(withName: "htSqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSundialPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqeShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSundialPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSundialPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
