import SceneKit
import UIKit

/// Soft HT SoftLanolinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLanolinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFQBlooms(on: root)
        addBFQStems(on: root)
        addBFQLeaves(on: root)
        addBFQBees(on: root)
        addBFQDew(on: root)
        addBFQGrass(on: root)
        addBFQButterfly(on: root)
        addBFQStone(on: root)
        addBFQSoil(on: root)
        addBFQCloth(on: root)
        addBFQBase(on: root)
        addBFQShadow(on: root)
        polishSoftLanolinMossCrestMaterials(on: root)
    }

    private static func addBFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLanolinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFQStems(on root: SCNNode) {
        if root.childNode(withName: "htBFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLanolinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLanolinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFQBees(on root: SCNNode) {
        if root.childNode(withName: "htBFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLanolinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFQDew(on root: SCNNode) {
        if root.childNode(withName: "htBFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLanolinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLanolinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLanolinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFQStone(on root: SCNNode) {
        if root.childNode(withName: "htBFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLanolinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLanolinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLanolinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFQBase(on root: SCNNode) {
        if root.childNode(withName: "htBFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLanolinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLanolinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLanolinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
