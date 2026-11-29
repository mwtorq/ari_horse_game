import SceneKit
import UIKit

/// Soft HT SoftFenceSolarBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceSolarBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWJBlooms(on: root)
        addGWJStems(on: root)
        addGWJLeaves(on: root)
        addGWJBees(on: root)
        addGWJDew(on: root)
        addGWJGrass(on: root)
        addGWJButterfly(on: root)
        addGWJStone(on: root)
        addGWJSoil(on: root)
        addGWJCloth(on: root)
        addGWJBase(on: root)
        addGWJShadow(on: root)
        polishSoftFenceSolarBarnMossCrestMaterials(on: root)
    }

    private static func addGWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceSolarBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWJStems(on root: SCNNode) {
        if root.childNode(withName: "htGWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceSolarBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceSolarBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWJBees(on root: SCNNode) {
        if root.childNode(withName: "htGWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceSolarBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWJDew(on root: SCNNode) {
        if root.childNode(withName: "htGWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceSolarBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceSolarBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceSolarBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWJStone(on root: SCNNode) {
        if root.childNode(withName: "htGWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceSolarBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceSolarBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceSolarBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWJBase(on root: SCNNode) {
        if root.childNode(withName: "htGWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceSolarBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceSolarBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceSolarBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
