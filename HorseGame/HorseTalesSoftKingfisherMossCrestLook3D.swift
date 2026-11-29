import SceneKit
import UIKit

/// Soft HT SoftKingfisherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKingfisherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFauBlooms(on: root)
        addFauStems(on: root)
        addFauLeaves(on: root)
        addFauBees(on: root)
        addFauDew(on: root)
        addFauGrass(on: root)
        addFauButterfly(on: root)
        addFauStone(on: root)
        addFauSoil(on: root)
        addFauCloth(on: root)
        addFauBase(on: root)
        addFauShadow(on: root)
        polishSoftKingfisherMossCrestMaterials(on: root)
    }

    private static func addFauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKingfisherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFauStems(on root: SCNNode) {
        if root.childNode(withName: "htFauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKingfisherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKingfisherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFauBees(on root: SCNNode) {
        if root.childNode(withName: "htFauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKingfisherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFauDew(on root: SCNNode) {
        if root.childNode(withName: "htFauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKingfisherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFauGrass(on root: SCNNode) {
        if root.childNode(withName: "htFauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKingfisherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKingfisherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFauStone(on root: SCNNode) {
        if root.childNode(withName: "htFauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKingfisherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFauSoil(on root: SCNNode) {
        if root.childNode(withName: "htFauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingfisherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFauCloth(on root: SCNNode) {
        if root.childNode(withName: "htFauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingfisherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFauBase(on root: SCNNode) {
        if root.childNode(withName: "htFauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingfisherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFauShadow(on root: SCNNode) {
        if root.childNode(withName: "htFauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFauShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingfisherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKingfisherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
