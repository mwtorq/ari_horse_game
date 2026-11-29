import SceneKit
import UIKit

/// Soft HT SoftShelterRoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShelterRoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCweBlooms(on: root)
        addCweStems(on: root)
        addCweLeaves(on: root)
        addCweBees(on: root)
        addCweDew(on: root)
        addCweGrass(on: root)
        addCweButterfly(on: root)
        addCweStone(on: root)
        addCweSoil(on: root)
        addCweCloth(on: root)
        addCweBase(on: root)
        addCweShadow(on: root)
        polishSoftShelterRoofMossCrestMaterials(on: root)
    }

    private static func addCweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShelterRoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCweStems(on root: SCNNode) {
        if root.childNode(withName: "htCweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShelterRoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShelterRoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCweBees(on root: SCNNode) {
        if root.childNode(withName: "htCweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShelterRoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCweDew(on root: SCNNode) {
        if root.childNode(withName: "htCweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShelterRoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCweGrass(on root: SCNNode) {
        if root.childNode(withName: "htCweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShelterRoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShelterRoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCweStone(on root: SCNNode) {
        if root.childNode(withName: "htCweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShelterRoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCweSoil(on root: SCNNode) {
        if root.childNode(withName: "htCweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShelterRoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCweCloth(on root: SCNNode) {
        if root.childNode(withName: "htCweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShelterRoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCweBase(on root: SCNNode) {
        if root.childNode(withName: "htCweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShelterRoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCweShadow(on root: SCNNode) {
        if root.childNode(withName: "htCweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCweShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShelterRoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShelterRoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
