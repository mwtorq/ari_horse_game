import SceneKit
import UIKit

/// Soft HT SoftFecalFloatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFecalFloatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLHBlooms(on: root)
        addCLHStems(on: root)
        addCLHLeaves(on: root)
        addCLHBees(on: root)
        addCLHDew(on: root)
        addCLHGrass(on: root)
        addCLHButterfly(on: root)
        addCLHStone(on: root)
        addCLHSoil(on: root)
        addCLHCloth(on: root)
        addCLHBase(on: root)
        addCLHShadow(on: root)
        polishSoftFecalFloatMossCrestMaterials(on: root)
    }

    private static func addCLHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFecalFloatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLHStems(on root: SCNNode) {
        if root.childNode(withName: "htCLHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFecalFloatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFecalFloatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLHBees(on root: SCNNode) {
        if root.childNode(withName: "htCLHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFecalFloatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLHDew(on root: SCNNode) {
        if root.childNode(withName: "htCLHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFecalFloatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFecalFloatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFecalFloatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLHStone(on root: SCNNode) {
        if root.childNode(withName: "htCLHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFecalFloatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFecalFloatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFecalFloatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLHBase(on root: SCNNode) {
        if root.childNode(withName: "htCLHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFecalFloatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFecalFloatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFecalFloatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
