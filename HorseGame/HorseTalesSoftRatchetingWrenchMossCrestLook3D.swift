import SceneKit
import UIKit

/// Soft HT SoftRatchetingWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRatchetingWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWJBlooms(on: root)
        addCWJStems(on: root)
        addCWJLeaves(on: root)
        addCWJBees(on: root)
        addCWJDew(on: root)
        addCWJGrass(on: root)
        addCWJButterfly(on: root)
        addCWJStone(on: root)
        addCWJSoil(on: root)
        addCWJCloth(on: root)
        addCWJBase(on: root)
        addCWJShadow(on: root)
        polishSoftRatchetingWrenchMossCrestMaterials(on: root)
    }

    private static func addCWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRatchetingWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWJStems(on root: SCNNode) {
        if root.childNode(withName: "htCWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRatchetingWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRatchetingWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWJBees(on root: SCNNode) {
        if root.childNode(withName: "htCWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRatchetingWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWJDew(on root: SCNNode) {
        if root.childNode(withName: "htCWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRatchetingWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRatchetingWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRatchetingWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWJStone(on root: SCNNode) {
        if root.childNode(withName: "htCWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRatchetingWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRatchetingWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRatchetingWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWJBase(on root: SCNNode) {
        if root.childNode(withName: "htCWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRatchetingWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRatchetingWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRatchetingWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
