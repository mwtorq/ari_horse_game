import SceneKit
import UIKit

/// Soft HT SoftCatalanTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatalanTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRQBlooms(on: root)
        addBRQStems(on: root)
        addBRQLeaves(on: root)
        addBRQBees(on: root)
        addBRQDew(on: root)
        addBRQGrass(on: root)
        addBRQButterfly(on: root)
        addBRQStone(on: root)
        addBRQSoil(on: root)
        addBRQCloth(on: root)
        addBRQBase(on: root)
        addBRQShadow(on: root)
        polishSoftCatalanTumblerMossCrestMaterials(on: root)
    }

    private static func addBRQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatalanTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRQStems(on root: SCNNode) {
        if root.childNode(withName: "htBRQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatalanTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatalanTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRQBees(on root: SCNNode) {
        if root.childNode(withName: "htBRQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatalanTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRQDew(on root: SCNNode) {
        if root.childNode(withName: "htBRQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatalanTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatalanTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatalanTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRQStone(on root: SCNNode) {
        if root.childNode(withName: "htBRQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatalanTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatalanTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatalanTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRQBase(on root: SCNNode) {
        if root.childNode(withName: "htBRQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatalanTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatalanTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatalanTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
