import SceneKit
import UIKit

/// Soft HT SoftPorchFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPorchFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBhuBlooms(on: root)
        addBhuStems(on: root)
        addBhuLeaves(on: root)
        addBhuBees(on: root)
        addBhuDew(on: root)
        addBhuGrass(on: root)
        addBhuButterfly(on: root)
        addBhuStone(on: root)
        addBhuSoil(on: root)
        addBhuCloth(on: root)
        addBhuBase(on: root)
        addBhuShadow(on: root)
        polishSoftPorchFanMossCrestMaterials(on: root)
    }

    private static func addBhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPorchFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhuStems(on root: SCNNode) {
        if root.childNode(withName: "htBhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPorchFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPorchFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBhuBees(on root: SCNNode) {
        if root.childNode(withName: "htBhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPorchFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhuDew(on root: SCNNode) {
        if root.childNode(withName: "htBhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPorchFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htBhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPorchFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPorchFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhuStone(on root: SCNNode) {
        if root.childNode(withName: "htBhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPorchFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htBhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPorchFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htBhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPorchFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhuBase(on root: SCNNode) {
        if root.childNode(withName: "htBhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPorchFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htBhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPorchFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPorchFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
