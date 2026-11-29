import SceneKit
import UIKit

/// Soft HT SoftJacanaNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacanaNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMOBlooms(on: root)
        addBMOStems(on: root)
        addBMOLeaves(on: root)
        addBMOBees(on: root)
        addBMODew(on: root)
        addBMOGrass(on: root)
        addBMOButterfly(on: root)
        addBMOStone(on: root)
        addBMOSoil(on: root)
        addBMOCloth(on: root)
        addBMOBase(on: root)
        addBMOShadow(on: root)
        polishSoftJacanaNestMossCrestMaterials(on: root)
    }

    private static func addBMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacanaNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMOStems(on root: SCNNode) {
        if root.childNode(withName: "htBMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacanaNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacanaNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMOBees(on root: SCNNode) {
        if root.childNode(withName: "htBMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacanaNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMODew(on root: SCNNode) {
        if root.childNode(withName: "htBMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacanaNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacanaNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacanaNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMOStone(on root: SCNNode) {
        if root.childNode(withName: "htBMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacanaNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacanaNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacanaNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMOBase(on root: SCNNode) {
        if root.childNode(withName: "htBMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacanaNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacanaNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacanaNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
