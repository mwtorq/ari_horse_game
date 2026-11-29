import SceneKit
import UIKit

/// Soft HT SoftPaddockFenceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaddockFenceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIZBlooms(on: root)
        addGIZStems(on: root)
        addGIZLeaves(on: root)
        addGIZBees(on: root)
        addGIZDew(on: root)
        addGIZGrass(on: root)
        addGIZButterfly(on: root)
        addGIZStone(on: root)
        addGIZSoil(on: root)
        addGIZCloth(on: root)
        addGIZBase(on: root)
        addGIZShadow(on: root)
        polishSoftPaddockFenceBarnMossCrestMaterials(on: root)
    }

    private static func addGIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaddockFenceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIZStems(on root: SCNNode) {
        if root.childNode(withName: "htGIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaddockFenceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaddockFenceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIZBees(on root: SCNNode) {
        if root.childNode(withName: "htGIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaddockFenceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIZDew(on root: SCNNode) {
        if root.childNode(withName: "htGIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaddockFenceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaddockFenceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaddockFenceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIZStone(on root: SCNNode) {
        if root.childNode(withName: "htGIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaddockFenceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaddockFenceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaddockFenceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIZBase(on root: SCNNode) {
        if root.childNode(withName: "htGIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaddockFenceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaddockFenceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaddockFenceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
