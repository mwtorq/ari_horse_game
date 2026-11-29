import SceneKit
import UIKit

/// Soft HT SoftTreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTrkBlooms(on: root)
        addTrkStems(on: root)
        addTrkLeaves(on: root)
        addTrkBees(on: root)
        addTrkDew(on: root)
        addTrkGrass(on: root)
        addTrkButterfly(on: root)
        addTrkStone(on: root)
        addTrkSoil(on: root)
        addTrkCloth(on: root)
        addTrkBase(on: root)
        addTrkShadow(on: root)
        polishSoftTreeMossCrestMaterials(on: root)
    }

    private static func addTrkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrkStems(on root: SCNNode) {
        if root.childNode(withName: "htTrkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrkBees(on root: SCNNode) {
        if root.childNode(withName: "htTrkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrkDew(on root: SCNNode) {
        if root.childNode(withName: "htTrkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrkGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrkStone(on root: SCNNode) {
        if root.childNode(withName: "htTrkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrkSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrkCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrkBase(on root: SCNNode) {
        if root.childNode(withName: "htTrkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrkShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
