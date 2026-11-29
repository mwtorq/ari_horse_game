import SceneKit
import UIKit

/// Soft HT SoftRubberBandBraidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRubberBandBraidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSQBlooms(on: root)
        addFSQStems(on: root)
        addFSQLeaves(on: root)
        addFSQBees(on: root)
        addFSQDew(on: root)
        addFSQGrass(on: root)
        addFSQButterfly(on: root)
        addFSQStone(on: root)
        addFSQSoil(on: root)
        addFSQCloth(on: root)
        addFSQBase(on: root)
        addFSQShadow(on: root)
        polishSoftRubberBandBraidMossCrestMaterials(on: root)
    }

    private static func addFSQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRubberBandBraidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSQStems(on root: SCNNode) {
        if root.childNode(withName: "htFSQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRubberBandBraidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRubberBandBraidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSQBees(on root: SCNNode) {
        if root.childNode(withName: "htFSQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRubberBandBraidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSQDew(on root: SCNNode) {
        if root.childNode(withName: "htFSQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRubberBandBraidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRubberBandBraidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRubberBandBraidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSQStone(on root: SCNNode) {
        if root.childNode(withName: "htFSQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRubberBandBraidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRubberBandBraidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRubberBandBraidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSQBase(on root: SCNNode) {
        if root.childNode(withName: "htFSQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRubberBandBraidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRubberBandBraidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRubberBandBraidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
