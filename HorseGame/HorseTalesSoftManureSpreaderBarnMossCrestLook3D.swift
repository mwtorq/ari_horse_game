import SceneKit
import UIKit

/// Soft HT SoftManureSpreaderBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureSpreaderBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQJBlooms(on: root)
        addFQJStems(on: root)
        addFQJLeaves(on: root)
        addFQJBees(on: root)
        addFQJDew(on: root)
        addFQJGrass(on: root)
        addFQJButterfly(on: root)
        addFQJStone(on: root)
        addFQJSoil(on: root)
        addFQJCloth(on: root)
        addFQJBase(on: root)
        addFQJShadow(on: root)
        polishSoftManureSpreaderBarnMossCrestMaterials(on: root)
    }

    private static func addFQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureSpreaderBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQJStems(on root: SCNNode) {
        if root.childNode(withName: "htFQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureSpreaderBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureSpreaderBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQJBees(on root: SCNNode) {
        if root.childNode(withName: "htFQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureSpreaderBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQJDew(on root: SCNNode) {
        if root.childNode(withName: "htFQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureSpreaderBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureSpreaderBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureSpreaderBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQJStone(on root: SCNNode) {
        if root.childNode(withName: "htFQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureSpreaderBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureSpreaderBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureSpreaderBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQJBase(on root: SCNNode) {
        if root.childNode(withName: "htFQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureSpreaderBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureSpreaderBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureSpreaderBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
