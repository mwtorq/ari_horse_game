import SceneKit
import UIKit

/// Soft HT SoftEmergencyLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmergencyLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBHBlooms(on: root)
        addEBHStems(on: root)
        addEBHLeaves(on: root)
        addEBHBees(on: root)
        addEBHDew(on: root)
        addEBHGrass(on: root)
        addEBHButterfly(on: root)
        addEBHStone(on: root)
        addEBHSoil(on: root)
        addEBHCloth(on: root)
        addEBHBase(on: root)
        addEBHShadow(on: root)
        polishSoftEmergencyLightMossCrestMaterials(on: root)
    }

    private static func addEBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmergencyLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBHStems(on root: SCNNode) {
        if root.childNode(withName: "htEBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmergencyLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmergencyLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBHBees(on root: SCNNode) {
        if root.childNode(withName: "htEBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmergencyLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBHDew(on root: SCNNode) {
        if root.childNode(withName: "htEBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmergencyLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmergencyLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmergencyLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBHStone(on root: SCNNode) {
        if root.childNode(withName: "htEBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmergencyLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmergencyLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmergencyLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBHBase(on root: SCNNode) {
        if root.childNode(withName: "htEBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmergencyLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmergencyLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmergencyLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
