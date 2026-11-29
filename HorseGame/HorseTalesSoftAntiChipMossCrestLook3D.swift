import SceneKit
import UIKit

/// Soft HT SoftAntiChipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntiChipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQLBlooms(on: root)
        addEQLStems(on: root)
        addEQLLeaves(on: root)
        addEQLBees(on: root)
        addEQLDew(on: root)
        addEQLGrass(on: root)
        addEQLButterfly(on: root)
        addEQLStone(on: root)
        addEQLSoil(on: root)
        addEQLCloth(on: root)
        addEQLBase(on: root)
        addEQLShadow(on: root)
        polishSoftAntiChipMossCrestMaterials(on: root)
    }

    private static func addEQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntiChipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQLStems(on root: SCNNode) {
        if root.childNode(withName: "htEQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntiChipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntiChipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQLBees(on root: SCNNode) {
        if root.childNode(withName: "htEQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntiChipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQLDew(on root: SCNNode) {
        if root.childNode(withName: "htEQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntiChipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntiChipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntiChipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQLStone(on root: SCNNode) {
        if root.childNode(withName: "htEQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntiChipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAntiChipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAntiChipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQLBase(on root: SCNNode) {
        if root.childNode(withName: "htEQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAntiChipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAntiChipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntiChipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
