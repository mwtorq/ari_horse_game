import SceneKit
import UIKit

/// Soft HT SoftButtonTinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButtonTinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNniBlooms(on: root)
        addNniStems(on: root)
        addNniLeaves(on: root)
        addNniBees(on: root)
        addNniDew(on: root)
        addNniGrass(on: root)
        addNniButterfly(on: root)
        addNniStone(on: root)
        addNniSoil(on: root)
        addNniCloth(on: root)
        addNniBase(on: root)
        addNniShadow(on: root)
        polishSoftButtonTinMossCrestMaterials(on: root)
    }

    private static func addNniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softButtonTinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNniStems(on root: SCNNode) {
        if root.childNode(withName: "htNniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softButtonTinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softButtonTinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNniBees(on root: SCNNode) {
        if root.childNode(withName: "htNniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softButtonTinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNniDew(on root: SCNNode) {
        if root.childNode(withName: "htNniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softButtonTinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNniGrass(on root: SCNNode) {
        if root.childNode(withName: "htNniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softButtonTinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softButtonTinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNniStone(on root: SCNNode) {
        if root.childNode(withName: "htNniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softButtonTinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNniSoil(on root: SCNNode) {
        if root.childNode(withName: "htNniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonTinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNniCloth(on root: SCNNode) {
        if root.childNode(withName: "htNniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonTinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNniBase(on root: SCNNode) {
        if root.childNode(withName: "htNniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonTinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNniShadow(on root: SCNNode) {
        if root.childNode(withName: "htNniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNniShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonTinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButtonTinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
