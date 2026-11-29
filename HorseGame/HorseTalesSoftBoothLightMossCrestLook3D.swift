import SceneKit
import UIKit

/// Soft HT SoftBoothLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoothLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOMBlooms(on: root)
        addEOMStems(on: root)
        addEOMLeaves(on: root)
        addEOMBees(on: root)
        addEOMDew(on: root)
        addEOMGrass(on: root)
        addEOMButterfly(on: root)
        addEOMStone(on: root)
        addEOMSoil(on: root)
        addEOMCloth(on: root)
        addEOMBase(on: root)
        addEOMShadow(on: root)
        polishSoftBoothLightMossCrestMaterials(on: root)
    }

    private static func addEOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoothLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOMStems(on root: SCNNode) {
        if root.childNode(withName: "htEOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoothLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoothLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOMBees(on root: SCNNode) {
        if root.childNode(withName: "htEOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoothLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOMDew(on root: SCNNode) {
        if root.childNode(withName: "htEOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoothLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoothLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoothLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOMStone(on root: SCNNode) {
        if root.childNode(withName: "htEOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoothLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoothLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoothLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOMBase(on root: SCNNode) {
        if root.childNode(withName: "htEOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoothLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoothLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoothLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
