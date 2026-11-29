import SceneKit
import UIKit

/// Soft HT SoftTopiaryCubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTopiaryCubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOXBlooms(on: root)
        addAOXStems(on: root)
        addAOXLeaves(on: root)
        addAOXBees(on: root)
        addAOXDew(on: root)
        addAOXGrass(on: root)
        addAOXButterfly(on: root)
        addAOXStone(on: root)
        addAOXSoil(on: root)
        addAOXCloth(on: root)
        addAOXBase(on: root)
        addAOXShadow(on: root)
        polishSoftTopiaryCubeMossCrestMaterials(on: root)
    }

    private static func addAOXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTopiaryCubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOXStems(on root: SCNNode) {
        if root.childNode(withName: "htAOXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTopiaryCubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTopiaryCubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOXBees(on root: SCNNode) {
        if root.childNode(withName: "htAOXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTopiaryCubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOXDew(on root: SCNNode) {
        if root.childNode(withName: "htAOXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTopiaryCubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTopiaryCubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTopiaryCubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOXStone(on root: SCNNode) {
        if root.childNode(withName: "htAOXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTopiaryCubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTopiaryCubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTopiaryCubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOXBase(on root: SCNNode) {
        if root.childNode(withName: "htAOXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTopiaryCubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTopiaryCubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTopiaryCubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
