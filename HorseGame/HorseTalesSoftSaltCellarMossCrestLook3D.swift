import SceneKit
import UIKit

/// Soft HT SoftSaltCellarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltCellarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbvBlooms(on: root)
        addBbvStems(on: root)
        addBbvLeaves(on: root)
        addBbvBees(on: root)
        addBbvDew(on: root)
        addBbvGrass(on: root)
        addBbvButterfly(on: root)
        addBbvStone(on: root)
        addBbvSoil(on: root)
        addBbvCloth(on: root)
        addBbvBase(on: root)
        addBbvShadow(on: root)
        polishSoftSaltCellarMossCrestMaterials(on: root)
    }

    private static func addBbvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltCellarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbvStems(on root: SCNNode) {
        if root.childNode(withName: "htBbvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltCellarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltCellarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbvBees(on root: SCNNode) {
        if root.childNode(withName: "htBbvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltCellarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbvDew(on root: SCNNode) {
        if root.childNode(withName: "htBbvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltCellarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbvGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltCellarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltCellarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbvStone(on root: SCNNode) {
        if root.childNode(withName: "htBbvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltCellarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbvSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaltCellarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbvCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaltCellarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbvBase(on root: SCNNode) {
        if root.childNode(withName: "htBbvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaltCellarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbvShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaltCellarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltCellarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
