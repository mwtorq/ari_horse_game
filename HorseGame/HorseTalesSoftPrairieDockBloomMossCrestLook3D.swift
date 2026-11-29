import SceneKit
import UIKit

/// Soft HT SoftPrairieDockBloomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieDockBloomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBhxBlooms(on: root)
        addBhxStems(on: root)
        addBhxLeaves(on: root)
        addBhxBees(on: root)
        addBhxDew(on: root)
        addBhxGrass(on: root)
        addBhxButterfly(on: root)
        addBhxStone(on: root)
        addBhxSoil(on: root)
        addBhxCloth(on: root)
        addBhxBase(on: root)
        addBhxShadow(on: root)
        polishSoftPrairieDockBloomMossCrestMaterials(on: root)
    }

    private static func addBhxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBhxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieDockBloomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhxStems(on root: SCNNode) {
        if root.childNode(withName: "htBhxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieDockBloomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBhxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieDockBloomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBhxBees(on root: SCNNode) {
        if root.childNode(withName: "htBhxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieDockBloomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhxDew(on root: SCNNode) {
        if root.childNode(withName: "htBhxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieDockBloomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBhxGrass(on root: SCNNode) {
        if root.childNode(withName: "htBhxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieDockBloomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBhxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBhxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieDockBloomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhxStone(on root: SCNNode) {
        if root.childNode(withName: "htBhxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieDockBloomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhxSoil(on root: SCNNode) {
        if root.childNode(withName: "htBhxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieDockBloomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhxCloth(on root: SCNNode) {
        if root.childNode(withName: "htBhxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieDockBloomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhxBase(on root: SCNNode) {
        if root.childNode(withName: "htBhxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieDockBloomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhxShadow(on root: SCNNode) {
        if root.childNode(withName: "htBhxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieDockBloomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieDockBloomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
