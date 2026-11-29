import SceneKit
import UIKit

/// Soft HT SoftSheepskinMittMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheepskinMittMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFQBlooms(on: root)
        addFFQStems(on: root)
        addFFQLeaves(on: root)
        addFFQBees(on: root)
        addFFQDew(on: root)
        addFFQGrass(on: root)
        addFFQButterfly(on: root)
        addFFQStone(on: root)
        addFFQSoil(on: root)
        addFFQCloth(on: root)
        addFFQBase(on: root)
        addFFQShadow(on: root)
        polishSoftSheepskinMittMossCrestMaterials(on: root)
    }

    private static func addFFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheepskinMittMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFQStems(on root: SCNNode) {
        if root.childNode(withName: "htFFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheepskinMittMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheepskinMittMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFQBees(on root: SCNNode) {
        if root.childNode(withName: "htFFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheepskinMittMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFQDew(on root: SCNNode) {
        if root.childNode(withName: "htFFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheepskinMittMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheepskinMittMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheepskinMittMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFQStone(on root: SCNNode) {
        if root.childNode(withName: "htFFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheepskinMittMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSheepskinMittMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSheepskinMittMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFQBase(on root: SCNNode) {
        if root.childNode(withName: "htFFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSheepskinMittMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSheepskinMittMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheepskinMittMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
