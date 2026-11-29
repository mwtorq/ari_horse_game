import SceneKit
import UIKit

/// Soft HT SoftCapLidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapLidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWXBlooms(on: root)
        addJWXStems(on: root)
        addJWXLeaves(on: root)
        addJWXBees(on: root)
        addJWXDew(on: root)
        addJWXGrass(on: root)
        addJWXButterfly(on: root)
        addJWXStone(on: root)
        addJWXSoil(on: root)
        addJWXCloth(on: root)
        addJWXBase(on: root)
        addJWXShadow(on: root)
        polishSoftCapLidBarnMossCrestMaterials(on: root)
    }

    private static func addJWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapLidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWXStems(on root: SCNNode) {
        if root.childNode(withName: "htJWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapLidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapLidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWXBees(on root: SCNNode) {
        if root.childNode(withName: "htJWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapLidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWXDew(on root: SCNNode) {
        if root.childNode(withName: "htJWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapLidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapLidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapLidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWXStone(on root: SCNNode) {
        if root.childNode(withName: "htJWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapLidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapLidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapLidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWXBase(on root: SCNNode) {
        if root.childNode(withName: "htJWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapLidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapLidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapLidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
