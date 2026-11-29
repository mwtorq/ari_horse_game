import SceneKit
import UIKit

/// Soft HT SoftPaddockRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaddockRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAweBlooms(on: root)
        addAweStems(on: root)
        addAweLeaves(on: root)
        addAweBees(on: root)
        addAweDew(on: root)
        addAweGrass(on: root)
        addAweButterfly(on: root)
        addAweStone(on: root)
        addAweSoil(on: root)
        addAweCloth(on: root)
        addAweBase(on: root)
        addAweShadow(on: root)
        polishSoftPaddockRailMossCrestMaterials(on: root)
    }

    private static func addAweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaddockRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAweStems(on root: SCNNode) {
        if root.childNode(withName: "htAweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaddockRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaddockRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAweBees(on root: SCNNode) {
        if root.childNode(withName: "htAweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaddockRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAweDew(on root: SCNNode) {
        if root.childNode(withName: "htAweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaddockRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAweGrass(on root: SCNNode) {
        if root.childNode(withName: "htAweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaddockRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaddockRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAweStone(on root: SCNNode) {
        if root.childNode(withName: "htAweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaddockRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAweSoil(on root: SCNNode) {
        if root.childNode(withName: "htAweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddockRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAweCloth(on root: SCNNode) {
        if root.childNode(withName: "htAweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddockRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAweBase(on root: SCNNode) {
        if root.childNode(withName: "htAweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddockRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAweShadow(on root: SCNNode) {
        if root.childNode(withName: "htAweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAweShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddockRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaddockRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
