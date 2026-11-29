import SceneKit
import UIKit

/// Soft HT SoftCapSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWNBlooms(on: root)
        addJWNStems(on: root)
        addJWNLeaves(on: root)
        addJWNBees(on: root)
        addJWNDew(on: root)
        addJWNGrass(on: root)
        addJWNButterfly(on: root)
        addJWNStone(on: root)
        addJWNSoil(on: root)
        addJWNCloth(on: root)
        addJWNBase(on: root)
        addJWNShadow(on: root)
        polishSoftCapSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJWNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWNStems(on root: SCNNode) {
        if root.childNode(withName: "htJWNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWNBees(on root: SCNNode) {
        if root.childNode(withName: "htJWNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWNDew(on root: SCNNode) {
        if root.childNode(withName: "htJWNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWNStone(on root: SCNNode) {
        if root.childNode(withName: "htJWNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWNBase(on root: SCNNode) {
        if root.childNode(withName: "htJWNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
