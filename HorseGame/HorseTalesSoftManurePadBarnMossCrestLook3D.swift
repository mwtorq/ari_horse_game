import SceneKit
import UIKit

/// Soft HT SoftManurePadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManurePadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXXBlooms(on: root)
        addGXXStems(on: root)
        addGXXLeaves(on: root)
        addGXXBees(on: root)
        addGXXDew(on: root)
        addGXXGrass(on: root)
        addGXXButterfly(on: root)
        addGXXStone(on: root)
        addGXXSoil(on: root)
        addGXXCloth(on: root)
        addGXXBase(on: root)
        addGXXShadow(on: root)
        polishSoftManurePadBarnMossCrestMaterials(on: root)
    }

    private static func addGXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softManurePadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXXStems(on root: SCNNode) {
        if root.childNode(withName: "htGXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softManurePadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softManurePadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXXBees(on root: SCNNode) {
        if root.childNode(withName: "htGXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softManurePadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXXDew(on root: SCNNode) {
        if root.childNode(withName: "htGXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softManurePadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softManurePadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softManurePadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXXStone(on root: SCNNode) {
        if root.childNode(withName: "htGXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softManurePadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManurePadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManurePadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXXBase(on root: SCNNode) {
        if root.childNode(withName: "htGXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManurePadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManurePadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManurePadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
