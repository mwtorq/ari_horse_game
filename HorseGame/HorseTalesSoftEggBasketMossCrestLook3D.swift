import SceneKit
import UIKit

/// Soft HT SoftEggBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTeqBlooms(on: root)
        addTeqStems(on: root)
        addTeqLeaves(on: root)
        addTeqBees(on: root)
        addTeqDew(on: root)
        addTeqGrass(on: root)
        addTeqButterfly(on: root)
        addTeqStone(on: root)
        addTeqSoil(on: root)
        addTeqCloth(on: root)
        addTeqBase(on: root)
        addTeqShadow(on: root)
        polishSoftEggBasketMossCrestMaterials(on: root)
    }

    private static func addTeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTeqStems(on root: SCNNode) {
        if root.childNode(withName: "htTeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTeqBees(on root: SCNNode) {
        if root.childNode(withName: "htTeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTeqDew(on root: SCNNode) {
        if root.childNode(withName: "htTeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htTeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTeqStone(on root: SCNNode) {
        if root.childNode(withName: "htTeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htTeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htTeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTeqBase(on root: SCNNode) {
        if root.childNode(withName: "htTeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htTeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
