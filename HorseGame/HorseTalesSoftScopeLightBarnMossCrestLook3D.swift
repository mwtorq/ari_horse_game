import SceneKit
import UIKit

/// Soft HT SoftScopeLightBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScopeLightBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHCBlooms(on: root)
        addGHCStems(on: root)
        addGHCLeaves(on: root)
        addGHCBees(on: root)
        addGHCDew(on: root)
        addGHCGrass(on: root)
        addGHCButterfly(on: root)
        addGHCStone(on: root)
        addGHCSoil(on: root)
        addGHCCloth(on: root)
        addGHCBase(on: root)
        addGHCShadow(on: root)
        polishSoftScopeLightBarnMossCrestMaterials(on: root)
    }

    private static func addGHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScopeLightBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHCStems(on root: SCNNode) {
        if root.childNode(withName: "htGHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScopeLightBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScopeLightBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHCBees(on root: SCNNode) {
        if root.childNode(withName: "htGHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScopeLightBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHCDew(on root: SCNNode) {
        if root.childNode(withName: "htGHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScopeLightBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScopeLightBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScopeLightBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHCStone(on root: SCNNode) {
        if root.childNode(withName: "htGHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScopeLightBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScopeLightBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScopeLightBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHCBase(on root: SCNNode) {
        if root.childNode(withName: "htGHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScopeLightBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScopeLightBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScopeLightBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
