import SceneKit
import UIKit

/// Soft HT SoftBoxWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoxWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVXBlooms(on: root)
        addCVXStems(on: root)
        addCVXLeaves(on: root)
        addCVXBees(on: root)
        addCVXDew(on: root)
        addCVXGrass(on: root)
        addCVXButterfly(on: root)
        addCVXStone(on: root)
        addCVXSoil(on: root)
        addCVXCloth(on: root)
        addCVXBase(on: root)
        addCVXShadow(on: root)
        polishSoftBoxWrenchMossCrestMaterials(on: root)
    }

    private static func addCVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoxWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVXStems(on root: SCNNode) {
        if root.childNode(withName: "htCVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoxWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoxWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVXBees(on root: SCNNode) {
        if root.childNode(withName: "htCVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoxWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVXDew(on root: SCNNode) {
        if root.childNode(withName: "htCVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoxWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoxWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoxWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVXStone(on root: SCNNode) {
        if root.childNode(withName: "htCVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoxWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBoxWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBoxWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVXBase(on root: SCNNode) {
        if root.childNode(withName: "htCVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBoxWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBoxWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoxWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
