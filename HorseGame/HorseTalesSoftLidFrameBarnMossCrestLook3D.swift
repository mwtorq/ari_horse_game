import SceneKit
import UIKit

/// Soft HT SoftLidFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKATBlooms(on: root)
        addKATStems(on: root)
        addKATLeaves(on: root)
        addKATBees(on: root)
        addKATDew(on: root)
        addKATGrass(on: root)
        addKATButterfly(on: root)
        addKATStone(on: root)
        addKATSoil(on: root)
        addKATCloth(on: root)
        addKATBase(on: root)
        addKATShadow(on: root)
        polishSoftLidFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKATStems(on root: SCNNode) {
        if root.childNode(withName: "htKATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKATBees(on root: SCNNode) {
        if root.childNode(withName: "htKATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKATDew(on root: SCNNode) {
        if root.childNode(withName: "htKATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKATGrass(on root: SCNNode) {
        if root.childNode(withName: "htKATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKATStone(on root: SCNNode) {
        if root.childNode(withName: "htKATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKATSoil(on root: SCNNode) {
        if root.childNode(withName: "htKATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKATCloth(on root: SCNNode) {
        if root.childNode(withName: "htKATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKATBase(on root: SCNNode) {
        if root.childNode(withName: "htKATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKATShadow(on root: SCNNode) {
        if root.childNode(withName: "htKATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKATShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
