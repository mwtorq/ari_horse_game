import SceneKit
import UIKit

/// Soft HT SoftHayBagShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayBagShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTWBlooms(on: root)
        addFTWStems(on: root)
        addFTWLeaves(on: root)
        addFTWBees(on: root)
        addFTWDew(on: root)
        addFTWGrass(on: root)
        addFTWButterfly(on: root)
        addFTWStone(on: root)
        addFTWSoil(on: root)
        addFTWCloth(on: root)
        addFTWBase(on: root)
        addFTWShadow(on: root)
        polishSoftHayBagShowMossCrestMaterials(on: root)
    }

    private static func addFTWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayBagShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTWStems(on root: SCNNode) {
        if root.childNode(withName: "htFTWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayBagShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayBagShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTWBees(on root: SCNNode) {
        if root.childNode(withName: "htFTWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayBagShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTWDew(on root: SCNNode) {
        if root.childNode(withName: "htFTWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayBagShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayBagShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayBagShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTWStone(on root: SCNNode) {
        if root.childNode(withName: "htFTWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayBagShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayBagShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayBagShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTWBase(on root: SCNNode) {
        if root.childNode(withName: "htFTWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayBagShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayBagShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayBagShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
