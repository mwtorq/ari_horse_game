import SceneKit
import UIKit

/// Soft HT SoftVultureMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVultureMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKwqBlooms(on: root)
        addKwqStems(on: root)
        addKwqLeaves(on: root)
        addKwqBees(on: root)
        addKwqDew(on: root)
        addKwqGrass(on: root)
        addKwqButterfly(on: root)
        addKwqStone(on: root)
        addKwqSoil(on: root)
        addKwqCloth(on: root)
        addKwqBase(on: root)
        addKwqShadow(on: root)
        polishSoftVultureMossCrestMaterials(on: root)
    }

    private static func addKwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVultureMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwqStems(on root: SCNNode) {
        if root.childNode(withName: "htKwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVultureMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVultureMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKwqBees(on root: SCNNode) {
        if root.childNode(withName: "htKwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVultureMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwqDew(on root: SCNNode) {
        if root.childNode(withName: "htKwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVultureMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htKwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVultureMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVultureMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwqStone(on root: SCNNode) {
        if root.childNode(withName: "htKwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVultureMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htKwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVultureMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htKwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVultureMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwqBase(on root: SCNNode) {
        if root.childNode(withName: "htKwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVultureMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htKwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVultureMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVultureMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
