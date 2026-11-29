import SceneKit
import UIKit

/// Soft HT SoftCouleeBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCouleeBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCouBlooms(on: root)
        addCouStems(on: root)
        addCouLeaves(on: root)
        addCouBees(on: root)
        addCouDew(on: root)
        addCouGrass(on: root)
        addCouButterfly(on: root)
        addCouStone(on: root)
        addCouSoil(on: root)
        addCouCloth(on: root)
        addCouBase(on: root)
        addCouShadow(on: root)
        polishSoftCouleeBlazingCrestMaterials(on: root)
    }

    private static func addCouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCouleeBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCouStems(on root: SCNNode) {
        if root.childNode(withName: "htCouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCouleeBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCouleeBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCouBees(on root: SCNNode) {
        if root.childNode(withName: "htCouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCouleeBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCouDew(on root: SCNNode) {
        if root.childNode(withName: "htCouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCouleeBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCouGrass(on root: SCNNode) {
        if root.childNode(withName: "htCouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCouleeBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCouleeBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCouStone(on root: SCNNode) {
        if root.childNode(withName: "htCouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCouleeBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCouSoil(on root: SCNNode) {
        if root.childNode(withName: "htCouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCouleeBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCouCloth(on root: SCNNode) {
        if root.childNode(withName: "htCouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCouleeBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCouBase(on root: SCNNode) {
        if root.childNode(withName: "htCouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCouleeBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCouShadow(on root: SCNNode) {
        if root.childNode(withName: "htCouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCouShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCouleeBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCouleeBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
