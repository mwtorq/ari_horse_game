import SceneKit
import UIKit

/// Soft HT SoftSeatCoverPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeatCoverPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERQBlooms(on: root)
        addERQStems(on: root)
        addERQLeaves(on: root)
        addERQBees(on: root)
        addERQDew(on: root)
        addERQGrass(on: root)
        addERQButterfly(on: root)
        addERQStone(on: root)
        addERQSoil(on: root)
        addERQCloth(on: root)
        addERQBase(on: root)
        addERQShadow(on: root)
        polishSoftSeatCoverPaintMossCrestMaterials(on: root)
    }

    private static func addERQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeatCoverPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERQStems(on root: SCNNode) {
        if root.childNode(withName: "htERQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeatCoverPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeatCoverPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERQBees(on root: SCNNode) {
        if root.childNode(withName: "htERQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeatCoverPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERQDew(on root: SCNNode) {
        if root.childNode(withName: "htERQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeatCoverPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERQGrass(on root: SCNNode) {
        if root.childNode(withName: "htERQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeatCoverPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeatCoverPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERQStone(on root: SCNNode) {
        if root.childNode(withName: "htERQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeatCoverPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERQSoil(on root: SCNNode) {
        if root.childNode(withName: "htERQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeatCoverPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERQCloth(on root: SCNNode) {
        if root.childNode(withName: "htERQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeatCoverPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERQBase(on root: SCNNode) {
        if root.childNode(withName: "htERQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeatCoverPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERQShadow(on root: SCNNode) {
        if root.childNode(withName: "htERQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeatCoverPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeatCoverPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
