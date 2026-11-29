import SceneKit
import UIKit

/// Soft HT SoftHalterSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSABlooms(on: root)
        addHSAStems(on: root)
        addHSALeaves(on: root)
        addHSABees(on: root)
        addHSADew(on: root)
        addHSAGrass(on: root)
        addHSAButterfly(on: root)
        addHSAStone(on: root)
        addHSASoil(on: root)
        addHSACloth(on: root)
        addHSABase(on: root)
        addHSAShadow(on: root)
        polishSoftHalterSpongeMossCrestMaterials(on: root)
    }

    private static func addHSABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSAStems(on root: SCNNode) {
        if root.childNode(withName: "htHSAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSABees(on root: SCNNode) {
        if root.childNode(withName: "htHSABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSADew(on root: SCNNode) {
        if root.childNode(withName: "htHSADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSAStone(on root: SCNNode) {
        if root.childNode(withName: "htHSAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSASoil(on root: SCNNode) {
        if root.childNode(withName: "htHSASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSACloth(on root: SCNNode) {
        if root.childNode(withName: "htHSACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSABase(on root: SCNNode) {
        if root.childNode(withName: "htHSABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
