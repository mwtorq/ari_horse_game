import SceneKit
import UIKit

/// Soft HT SoftFunnelSetAutoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFunnelSetAutoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECNBlooms(on: root)
        addECNStems(on: root)
        addECNLeaves(on: root)
        addECNBees(on: root)
        addECNDew(on: root)
        addECNGrass(on: root)
        addECNButterfly(on: root)
        addECNStone(on: root)
        addECNSoil(on: root)
        addECNCloth(on: root)
        addECNBase(on: root)
        addECNShadow(on: root)
        polishSoftFunnelSetAutoMossCrestMaterials(on: root)
    }

    private static func addECNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFunnelSetAutoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECNStems(on root: SCNNode) {
        if root.childNode(withName: "htECNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFunnelSetAutoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFunnelSetAutoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECNBees(on root: SCNNode) {
        if root.childNode(withName: "htECNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFunnelSetAutoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECNDew(on root: SCNNode) {
        if root.childNode(withName: "htECNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFunnelSetAutoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECNGrass(on root: SCNNode) {
        if root.childNode(withName: "htECNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFunnelSetAutoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFunnelSetAutoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECNStone(on root: SCNNode) {
        if root.childNode(withName: "htECNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFunnelSetAutoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECNSoil(on root: SCNNode) {
        if root.childNode(withName: "htECNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFunnelSetAutoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECNCloth(on root: SCNNode) {
        if root.childNode(withName: "htECNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFunnelSetAutoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECNBase(on root: SCNNode) {
        if root.childNode(withName: "htECNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFunnelSetAutoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECNShadow(on root: SCNNode) {
        if root.childNode(withName: "htECNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFunnelSetAutoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFunnelSetAutoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
