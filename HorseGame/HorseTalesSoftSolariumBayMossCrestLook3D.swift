import SceneKit
import UIKit

/// Soft HT SoftSolariumBayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolariumBayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASWBlooms(on: root)
        addASWStems(on: root)
        addASWLeaves(on: root)
        addASWBees(on: root)
        addASWDew(on: root)
        addASWGrass(on: root)
        addASWButterfly(on: root)
        addASWStone(on: root)
        addASWSoil(on: root)
        addASWCloth(on: root)
        addASWBase(on: root)
        addASWShadow(on: root)
        polishSoftSolariumBayMossCrestMaterials(on: root)
    }

    private static func addASWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolariumBayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASWStems(on root: SCNNode) {
        if root.childNode(withName: "htASWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolariumBayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolariumBayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASWBees(on root: SCNNode) {
        if root.childNode(withName: "htASWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolariumBayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASWDew(on root: SCNNode) {
        if root.childNode(withName: "htASWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolariumBayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASWGrass(on root: SCNNode) {
        if root.childNode(withName: "htASWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolariumBayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolariumBayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASWStone(on root: SCNNode) {
        if root.childNode(withName: "htASWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolariumBayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASWSoil(on root: SCNNode) {
        if root.childNode(withName: "htASWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSolariumBayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASWCloth(on root: SCNNode) {
        if root.childNode(withName: "htASWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSolariumBayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASWBase(on root: SCNNode) {
        if root.childNode(withName: "htASWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSolariumBayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASWShadow(on root: SCNNode) {
        if root.childNode(withName: "htASWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSolariumBayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolariumBayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
