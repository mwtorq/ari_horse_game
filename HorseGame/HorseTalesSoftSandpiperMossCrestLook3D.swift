import SceneKit
import UIKit

/// Soft HT SoftSandpiperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandpiperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMtaBlooms(on: root)
        addMtaStems(on: root)
        addMtaLeaves(on: root)
        addMtaBees(on: root)
        addMtaDew(on: root)
        addMtaGrass(on: root)
        addMtaButterfly(on: root)
        addMtaStone(on: root)
        addMtaSoil(on: root)
        addMtaCloth(on: root)
        addMtaBase(on: root)
        addMtaShadow(on: root)
        polishSoftSandpiperMossCrestMaterials(on: root)
    }

    private static func addMtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandpiperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtaStems(on root: SCNNode) {
        if root.childNode(withName: "htMtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandpiperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandpiperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMtaBees(on root: SCNNode) {
        if root.childNode(withName: "htMtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandpiperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtaDew(on root: SCNNode) {
        if root.childNode(withName: "htMtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandpiperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htMtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandpiperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandpiperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtaStone(on root: SCNNode) {
        if root.childNode(withName: "htMtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandpiperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htMtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandpiperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htMtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandpiperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtaBase(on root: SCNNode) {
        if root.childNode(withName: "htMtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandpiperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htMtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtaShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandpiperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandpiperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
