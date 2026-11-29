import SceneKit
import UIKit

/// Soft HT SoftPlateauBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlateauBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPltBlooms(on: root)
        addPltStems(on: root)
        addPltLeaves(on: root)
        addPltBees(on: root)
        addPltDew(on: root)
        addPltGrass(on: root)
        addPltButterfly(on: root)
        addPltStone(on: root)
        addPltSoil(on: root)
        addPltCloth(on: root)
        addPltBase(on: root)
        addPltShadow(on: root)
        polishSoftPlateauBlazingCrestMaterials(on: root)
    }

    private static func addPltBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPltBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlateauBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPltStems(on root: SCNNode) {
        if root.childNode(withName: "htPltStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlateauBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPltLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPltLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlateauBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPltBees(on root: SCNNode) {
        if root.childNode(withName: "htPltBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlateauBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPltDew(on root: SCNNode) {
        if root.childNode(withName: "htPltDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlateauBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPltGrass(on root: SCNNode) {
        if root.childNode(withName: "htPltGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlateauBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPltButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPltButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlateauBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPltStone(on root: SCNNode) {
        if root.childNode(withName: "htPltStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlateauBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPltSoil(on root: SCNNode) {
        if root.childNode(withName: "htPltSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlateauBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPltCloth(on root: SCNNode) {
        if root.childNode(withName: "htPltCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlateauBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPltBase(on root: SCNNode) {
        if root.childNode(withName: "htPltBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlateauBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPltShadow(on root: SCNNode) {
        if root.childNode(withName: "htPltShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPltShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlateauBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlateauBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
