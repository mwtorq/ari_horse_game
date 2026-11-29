import SceneKit
import UIKit

/// Soft HT SoftStableHumidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableHumidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSQBlooms(on: root)
        addGSQStems(on: root)
        addGSQLeaves(on: root)
        addGSQBees(on: root)
        addGSQDew(on: root)
        addGSQGrass(on: root)
        addGSQButterfly(on: root)
        addGSQStone(on: root)
        addGSQSoil(on: root)
        addGSQCloth(on: root)
        addGSQBase(on: root)
        addGSQShadow(on: root)
        polishSoftStableHumidMossCrestMaterials(on: root)
    }

    private static func addGSQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableHumidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSQStems(on root: SCNNode) {
        if root.childNode(withName: "htGSQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableHumidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableHumidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSQBees(on root: SCNNode) {
        if root.childNode(withName: "htGSQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableHumidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSQDew(on root: SCNNode) {
        if root.childNode(withName: "htGSQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableHumidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableHumidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableHumidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSQStone(on root: SCNNode) {
        if root.childNode(withName: "htGSQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableHumidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableHumidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableHumidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSQBase(on root: SCNNode) {
        if root.childNode(withName: "htGSQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableHumidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableHumidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableHumidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
