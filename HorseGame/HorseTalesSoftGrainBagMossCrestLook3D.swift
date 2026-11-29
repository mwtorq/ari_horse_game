import SceneKit
import UIKit

/// Soft HT SoftGrainBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUOBlooms(on: root)
        addGUOStems(on: root)
        addGUOLeaves(on: root)
        addGUOBees(on: root)
        addGUODew(on: root)
        addGUOGrass(on: root)
        addGUOButterfly(on: root)
        addGUOStone(on: root)
        addGUOSoil(on: root)
        addGUOCloth(on: root)
        addGUOBase(on: root)
        addGUOShadow(on: root)
        polishSoftGrainBagMossCrestMaterials(on: root)
    }

    private static func addGUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUOStems(on root: SCNNode) {
        if root.childNode(withName: "htGUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUOBees(on root: SCNNode) {
        if root.childNode(withName: "htGUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUODew(on root: SCNNode) {
        if root.childNode(withName: "htGUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUOStone(on root: SCNNode) {
        if root.childNode(withName: "htGUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUOBase(on root: SCNNode) {
        if root.childNode(withName: "htGUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
