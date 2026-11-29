import SceneKit
import UIKit

/// Soft HT SoftSpoolEndBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolEndBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBWBlooms(on: root)
        addKBWStems(on: root)
        addKBWLeaves(on: root)
        addKBWBees(on: root)
        addKBWDew(on: root)
        addKBWGrass(on: root)
        addKBWButterfly(on: root)
        addKBWStone(on: root)
        addKBWSoil(on: root)
        addKBWCloth(on: root)
        addKBWBase(on: root)
        addKBWShadow(on: root)
        polishSoftSpoolEndBarnMossCrestMaterials(on: root)
    }

    private static func addKBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolEndBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBWStems(on root: SCNNode) {
        if root.childNode(withName: "htKBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolEndBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolEndBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBWBees(on root: SCNNode) {
        if root.childNode(withName: "htKBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolEndBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBWDew(on root: SCNNode) {
        if root.childNode(withName: "htKBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolEndBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolEndBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolEndBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBWStone(on root: SCNNode) {
        if root.childNode(withName: "htKBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolEndBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolEndBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolEndBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBWBase(on root: SCNNode) {
        if root.childNode(withName: "htKBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolEndBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpoolEndBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolEndBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
