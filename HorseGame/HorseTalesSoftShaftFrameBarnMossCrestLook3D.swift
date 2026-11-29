import SceneKit
import UIKit

/// Soft HT SoftShaftFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGXBlooms(on: root)
        addKGXStems(on: root)
        addKGXLeaves(on: root)
        addKGXBees(on: root)
        addKGXDew(on: root)
        addKGXGrass(on: root)
        addKGXButterfly(on: root)
        addKGXStone(on: root)
        addKGXSoil(on: root)
        addKGXCloth(on: root)
        addKGXBase(on: root)
        addKGXShadow(on: root)
        polishSoftShaftFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGXStems(on root: SCNNode) {
        if root.childNode(withName: "htKGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGXBees(on root: SCNNode) {
        if root.childNode(withName: "htKGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGXDew(on root: SCNNode) {
        if root.childNode(withName: "htKGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGXStone(on root: SCNNode) {
        if root.childNode(withName: "htKGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGXBase(on root: SCNNode) {
        if root.childNode(withName: "htKGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
