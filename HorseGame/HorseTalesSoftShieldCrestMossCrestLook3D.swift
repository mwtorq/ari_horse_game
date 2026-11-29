import SceneKit
import UIKit

/// Soft HT SoftShieldCrestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldCrestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPNBlooms(on: root)
        addJPNStems(on: root)
        addJPNLeaves(on: root)
        addJPNBees(on: root)
        addJPNDew(on: root)
        addJPNGrass(on: root)
        addJPNButterfly(on: root)
        addJPNStone(on: root)
        addJPNSoil(on: root)
        addJPNCloth(on: root)
        addJPNBase(on: root)
        addJPNShadow(on: root)
        polishSoftShieldCrestMossCrestMaterials(on: root)
    }

    private static func addJPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldCrestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPNStems(on root: SCNNode) {
        if root.childNode(withName: "htJPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldCrestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldCrestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPNBees(on root: SCNNode) {
        if root.childNode(withName: "htJPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldCrestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPNDew(on root: SCNNode) {
        if root.childNode(withName: "htJPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldCrestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldCrestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldCrestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPNStone(on root: SCNNode) {
        if root.childNode(withName: "htJPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldCrestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldCrestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldCrestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPNBase(on root: SCNNode) {
        if root.childNode(withName: "htJPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldCrestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldCrestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldCrestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
