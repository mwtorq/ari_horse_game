import SceneKit
import UIKit

/// Soft HT SoftFarrierNipperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierNipperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMQBlooms(on: root)
        addHMQStems(on: root)
        addHMQLeaves(on: root)
        addHMQBees(on: root)
        addHMQDew(on: root)
        addHMQGrass(on: root)
        addHMQButterfly(on: root)
        addHMQStone(on: root)
        addHMQSoil(on: root)
        addHMQCloth(on: root)
        addHMQBase(on: root)
        addHMQShadow(on: root)
        polishSoftFarrierNipperMossCrestMaterials(on: root)
    }

    private static func addHMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierNipperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMQStems(on root: SCNNode) {
        if root.childNode(withName: "htHMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierNipperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierNipperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMQBees(on root: SCNNode) {
        if root.childNode(withName: "htHMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierNipperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMQDew(on root: SCNNode) {
        if root.childNode(withName: "htHMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierNipperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierNipperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierNipperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMQStone(on root: SCNNode) {
        if root.childNode(withName: "htHMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierNipperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierNipperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierNipperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMQBase(on root: SCNNode) {
        if root.childNode(withName: "htHMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierNipperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierNipperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierNipperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
