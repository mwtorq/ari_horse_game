import SceneKit
import UIKit

/// Soft HT SoftHeleniumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeleniumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHlxBlooms(on: root)
        addHlxStems(on: root)
        addHlxLeaves(on: root)
        addHlxBees(on: root)
        addHlxDew(on: root)
        addHlxGrass(on: root)
        addHlxButterfly(on: root)
        addHlxStone(on: root)
        addHlxSoil(on: root)
        addHlxCloth(on: root)
        addHlxBase(on: root)
        addHlxShadow(on: root)
        polishSoftHeleniumCrestMaterials(on: root)
    }

    private static func addHlxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHlxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeleniumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlxStems(on root: SCNNode) {
        if root.childNode(withName: "htHlxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeleniumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHlxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeleniumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHlxBees(on root: SCNNode) {
        if root.childNode(withName: "htHlxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeleniumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlxDew(on root: SCNNode) {
        if root.childNode(withName: "htHlxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeleniumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHlxGrass(on root: SCNNode) {
        if root.childNode(withName: "htHlxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeleniumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHlxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHlxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeleniumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlxStone(on root: SCNNode) {
        if root.childNode(withName: "htHlxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeleniumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlxSoil(on root: SCNNode) {
        if root.childNode(withName: "htHlxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeleniumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlxCloth(on root: SCNNode) {
        if root.childNode(withName: "htHlxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeleniumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlxBase(on root: SCNNode) {
        if root.childNode(withName: "htHlxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeleniumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlxShadow(on root: SCNNode) {
        if root.childNode(withName: "htHlxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHeleniumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeleniumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
