import SceneKit
import UIKit

/// Soft HT SoftGeraniumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGeraniumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHcqBlooms(on: root)
        addHcqStems(on: root)
        addHcqLeaves(on: root)
        addHcqBees(on: root)
        addHcqDew(on: root)
        addHcqGrass(on: root)
        addHcqButterfly(on: root)
        addHcqStone(on: root)
        addHcqSoil(on: root)
        addHcqCloth(on: root)
        addHcqBase(on: root)
        addHcqShadow(on: root)
        polishSoftGeraniumMossCrestMaterials(on: root)
    }

    private static func addHcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGeraniumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHcqStems(on root: SCNNode) {
        if root.childNode(withName: "htHcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGeraniumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGeraniumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHcqBees(on root: SCNNode) {
        if root.childNode(withName: "htHcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGeraniumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHcqDew(on root: SCNNode) {
        if root.childNode(withName: "htHcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGeraniumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htHcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGeraniumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGeraniumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHcqStone(on root: SCNNode) {
        if root.childNode(withName: "htHcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGeraniumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htHcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGeraniumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htHcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGeraniumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHcqBase(on root: SCNNode) {
        if root.childNode(withName: "htHcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGeraniumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htHcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHcqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGeraniumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGeraniumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
