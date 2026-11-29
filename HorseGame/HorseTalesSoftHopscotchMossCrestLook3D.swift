import SceneKit
import UIKit

/// Soft HT SoftHopscotchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHopscotchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXeiBlooms(on: root)
        addXeiStems(on: root)
        addXeiLeaves(on: root)
        addXeiBees(on: root)
        addXeiDew(on: root)
        addXeiGrass(on: root)
        addXeiButterfly(on: root)
        addXeiStone(on: root)
        addXeiSoil(on: root)
        addXeiCloth(on: root)
        addXeiBase(on: root)
        addXeiShadow(on: root)
        polishSoftHopscotchMossCrestMaterials(on: root)
    }

    private static func addXeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHopscotchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXeiStems(on root: SCNNode) {
        if root.childNode(withName: "htXeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHopscotchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHopscotchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXeiBees(on root: SCNNode) {
        if root.childNode(withName: "htXeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHopscotchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXeiDew(on root: SCNNode) {
        if root.childNode(withName: "htXeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHopscotchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHopscotchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHopscotchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXeiStone(on root: SCNNode) {
        if root.childNode(withName: "htXeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHopscotchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHopscotchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHopscotchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXeiBase(on root: SCNNode) {
        if root.childNode(withName: "htXeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHopscotchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHopscotchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHopscotchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
