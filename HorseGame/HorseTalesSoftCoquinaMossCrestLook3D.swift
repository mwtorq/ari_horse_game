import SceneKit
import UIKit

/// Soft HT SoftCoquinaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoquinaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRsjBlooms(on: root)
        addRsjStems(on: root)
        addRsjLeaves(on: root)
        addRsjBees(on: root)
        addRsjDew(on: root)
        addRsjGrass(on: root)
        addRsjButterfly(on: root)
        addRsjStone(on: root)
        addRsjSoil(on: root)
        addRsjCloth(on: root)
        addRsjBase(on: root)
        addRsjShadow(on: root)
        polishSoftCoquinaMossCrestMaterials(on: root)
    }

    private static func addRsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoquinaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsjStems(on root: SCNNode) {
        if root.childNode(withName: "htRsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoquinaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoquinaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRsjBees(on root: SCNNode) {
        if root.childNode(withName: "htRsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoquinaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsjDew(on root: SCNNode) {
        if root.childNode(withName: "htRsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoquinaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htRsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoquinaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoquinaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsjStone(on root: SCNNode) {
        if root.childNode(withName: "htRsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoquinaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htRsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoquinaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htRsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoquinaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsjBase(on root: SCNNode) {
        if root.childNode(withName: "htRsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoquinaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htRsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoquinaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoquinaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
