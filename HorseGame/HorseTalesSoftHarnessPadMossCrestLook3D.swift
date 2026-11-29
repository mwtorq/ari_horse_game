import SceneKit
import UIKit

/// Soft HT SoftHarnessPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarnessPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJdwBlooms(on: root)
        addJdwStems(on: root)
        addJdwLeaves(on: root)
        addJdwBees(on: root)
        addJdwDew(on: root)
        addJdwGrass(on: root)
        addJdwButterfly(on: root)
        addJdwStone(on: root)
        addJdwSoil(on: root)
        addJdwCloth(on: root)
        addJdwBase(on: root)
        addJdwShadow(on: root)
        polishSoftHarnessPadMossCrestMaterials(on: root)
    }

    private static func addJdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarnessPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJdwStems(on root: SCNNode) {
        if root.childNode(withName: "htJdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarnessPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarnessPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJdwBees(on root: SCNNode) {
        if root.childNode(withName: "htJdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarnessPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJdwDew(on root: SCNNode) {
        if root.childNode(withName: "htJdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarnessPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htJdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarnessPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarnessPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJdwStone(on root: SCNNode) {
        if root.childNode(withName: "htJdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarnessPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htJdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHarnessPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htJdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHarnessPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJdwBase(on root: SCNNode) {
        if root.childNode(withName: "htJdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHarnessPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htJdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJdwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHarnessPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarnessPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
