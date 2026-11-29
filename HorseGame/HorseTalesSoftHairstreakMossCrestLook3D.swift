import SceneKit
import UIKit

/// Soft HT SoftHairstreakMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHairstreakMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVneBlooms(on: root)
        addVneStems(on: root)
        addVneLeaves(on: root)
        addVneBees(on: root)
        addVneDew(on: root)
        addVneGrass(on: root)
        addVneButterfly(on: root)
        addVneStone(on: root)
        addVneSoil(on: root)
        addVneCloth(on: root)
        addVneBase(on: root)
        addVneShadow(on: root)
        polishSoftHairstreakMossCrestMaterials(on: root)
    }

    private static func addVneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHairstreakMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVneStems(on root: SCNNode) {
        if root.childNode(withName: "htVneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHairstreakMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHairstreakMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVneBees(on root: SCNNode) {
        if root.childNode(withName: "htVneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHairstreakMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVneDew(on root: SCNNode) {
        if root.childNode(withName: "htVneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHairstreakMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVneGrass(on root: SCNNode) {
        if root.childNode(withName: "htVneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHairstreakMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHairstreakMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVneStone(on root: SCNNode) {
        if root.childNode(withName: "htVneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHairstreakMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVneSoil(on root: SCNNode) {
        if root.childNode(withName: "htVneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHairstreakMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVneCloth(on root: SCNNode) {
        if root.childNode(withName: "htVneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHairstreakMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVneBase(on root: SCNNode) {
        if root.childNode(withName: "htVneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHairstreakMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVneShadow(on root: SCNNode) {
        if root.childNode(withName: "htVneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVneShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHairstreakMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHairstreakMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
