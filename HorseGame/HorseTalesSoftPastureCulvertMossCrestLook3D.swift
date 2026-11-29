import SceneKit
import UIKit

/// Soft HT SoftPastureCulvertMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureCulvertMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHABBlooms(on: root)
        addHABStems(on: root)
        addHABLeaves(on: root)
        addHABBees(on: root)
        addHABDew(on: root)
        addHABGrass(on: root)
        addHABButterfly(on: root)
        addHABStone(on: root)
        addHABSoil(on: root)
        addHABCloth(on: root)
        addHABBase(on: root)
        addHABShadow(on: root)
        polishSoftPastureCulvertMossCrestMaterials(on: root)
    }

    private static func addHABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureCulvertMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHABStems(on root: SCNNode) {
        if root.childNode(withName: "htHABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureCulvertMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureCulvertMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHABBees(on root: SCNNode) {
        if root.childNode(withName: "htHABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureCulvertMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHABDew(on root: SCNNode) {
        if root.childNode(withName: "htHABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureCulvertMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHABGrass(on root: SCNNode) {
        if root.childNode(withName: "htHABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureCulvertMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureCulvertMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHABStone(on root: SCNNode) {
        if root.childNode(withName: "htHABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureCulvertMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHABSoil(on root: SCNNode) {
        if root.childNode(withName: "htHABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureCulvertMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHABCloth(on root: SCNNode) {
        if root.childNode(withName: "htHABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureCulvertMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHABBase(on root: SCNNode) {
        if root.childNode(withName: "htHABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureCulvertMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHABShadow(on root: SCNNode) {
        if root.childNode(withName: "htHABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHABShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureCulvertMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureCulvertMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
