import SceneKit
import UIKit

/// Soft HT SoftStallKitFireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitFireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJWBlooms(on: root)
        addHJWStems(on: root)
        addHJWLeaves(on: root)
        addHJWBees(on: root)
        addHJWDew(on: root)
        addHJWGrass(on: root)
        addHJWButterfly(on: root)
        addHJWStone(on: root)
        addHJWSoil(on: root)
        addHJWCloth(on: root)
        addHJWBase(on: root)
        addHJWShadow(on: root)
        polishSoftStallKitFireMossCrestMaterials(on: root)
    }

    private static func addHJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitFireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJWStems(on root: SCNNode) {
        if root.childNode(withName: "htHJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitFireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitFireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJWBees(on root: SCNNode) {
        if root.childNode(withName: "htHJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitFireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJWDew(on root: SCNNode) {
        if root.childNode(withName: "htHJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitFireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitFireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitFireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJWStone(on root: SCNNode) {
        if root.childNode(withName: "htHJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitFireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitFireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitFireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJWBase(on root: SCNNode) {
        if root.childNode(withName: "htHJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitFireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStallKitFireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitFireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
