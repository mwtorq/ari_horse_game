import SceneKit
import UIKit

/// Soft HT SoftYellowLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYellowLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYelBlooms(on: root)
        addYelStems(on: root)
        addYelLeaves(on: root)
        addYelBees(on: root)
        addYelDew(on: root)
        addYelGrass(on: root)
        addYelButterfly(on: root)
        addYelStone(on: root)
        addYelSoil(on: root)
        addYelCloth(on: root)
        addYelBase(on: root)
        addYelShadow(on: root)
        polishSoftYellowLichenCrestMaterials(on: root)
    }

    private static func addYelBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYelBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softYellowLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYelStems(on root: SCNNode) {
        if root.childNode(withName: "htYelStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softYellowLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYelLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYelLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softYellowLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYelBees(on root: SCNNode) {
        if root.childNode(withName: "htYelBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softYellowLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYelDew(on root: SCNNode) {
        if root.childNode(withName: "htYelDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softYellowLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYelGrass(on root: SCNNode) {
        if root.childNode(withName: "htYelGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softYellowLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYelButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYelButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softYellowLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYelStone(on root: SCNNode) {
        if root.childNode(withName: "htYelStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softYellowLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYelSoil(on root: SCNNode) {
        if root.childNode(withName: "htYelSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYelCloth(on root: SCNNode) {
        if root.childNode(withName: "htYelCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYelBase(on root: SCNNode) {
        if root.childNode(withName: "htYelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYelShadow(on root: SCNNode) {
        if root.childNode(withName: "htYelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYelShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYellowLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
