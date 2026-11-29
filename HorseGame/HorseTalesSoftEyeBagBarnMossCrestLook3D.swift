import SceneKit
import UIKit

/// Soft HT SoftEyeBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEXBlooms(on: root)
        addKEXStems(on: root)
        addKEXLeaves(on: root)
        addKEXBees(on: root)
        addKEXDew(on: root)
        addKEXGrass(on: root)
        addKEXButterfly(on: root)
        addKEXStone(on: root)
        addKEXSoil(on: root)
        addKEXCloth(on: root)
        addKEXBase(on: root)
        addKEXShadow(on: root)
        polishSoftEyeBagBarnMossCrestMaterials(on: root)
    }

    private static func addKEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEXStems(on root: SCNNode) {
        if root.childNode(withName: "htKEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEXBees(on root: SCNNode) {
        if root.childNode(withName: "htKEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEXDew(on root: SCNNode) {
        if root.childNode(withName: "htKEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEXStone(on root: SCNNode) {
        if root.childNode(withName: "htKEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEXBase(on root: SCNNode) {
        if root.childNode(withName: "htKEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
