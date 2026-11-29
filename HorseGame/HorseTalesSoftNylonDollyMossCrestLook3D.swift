import SceneKit
import UIKit

/// Soft HT SoftNylonDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNylonDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUHBlooms(on: root)
        addEUHStems(on: root)
        addEUHLeaves(on: root)
        addEUHBees(on: root)
        addEUHDew(on: root)
        addEUHGrass(on: root)
        addEUHButterfly(on: root)
        addEUHStone(on: root)
        addEUHSoil(on: root)
        addEUHCloth(on: root)
        addEUHBase(on: root)
        addEUHShadow(on: root)
        polishSoftNylonDollyMossCrestMaterials(on: root)
    }

    private static func addEUHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNylonDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUHStems(on root: SCNNode) {
        if root.childNode(withName: "htEUHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNylonDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNylonDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUHBees(on root: SCNNode) {
        if root.childNode(withName: "htEUHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNylonDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUHDew(on root: SCNNode) {
        if root.childNode(withName: "htEUHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNylonDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNylonDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNylonDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUHStone(on root: SCNNode) {
        if root.childNode(withName: "htEUHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNylonDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNylonDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNylonDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUHBase(on root: SCNNode) {
        if root.childNode(withName: "htEUHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNylonDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNylonDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNylonDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
