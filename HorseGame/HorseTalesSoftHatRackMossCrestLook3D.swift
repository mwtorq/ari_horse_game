import SceneKit
import UIKit

/// Soft HT SoftHatRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHatRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFaiBlooms(on: root)
        addFaiStems(on: root)
        addFaiLeaves(on: root)
        addFaiBees(on: root)
        addFaiDew(on: root)
        addFaiGrass(on: root)
        addFaiButterfly(on: root)
        addFaiStone(on: root)
        addFaiSoil(on: root)
        addFaiCloth(on: root)
        addFaiBase(on: root)
        addFaiShadow(on: root)
        polishSoftHatRackMossCrestMaterials(on: root)
    }

    private static func addFaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHatRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFaiStems(on root: SCNNode) {
        if root.childNode(withName: "htFaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHatRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHatRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFaiBees(on root: SCNNode) {
        if root.childNode(withName: "htFaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHatRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFaiDew(on root: SCNNode) {
        if root.childNode(withName: "htFaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHatRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHatRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHatRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFaiStone(on root: SCNNode) {
        if root.childNode(withName: "htFaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHatRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFaiBase(on root: SCNNode) {
        if root.childNode(withName: "htFaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFaiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHatRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
