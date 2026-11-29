import SceneKit
import UIKit

/// Soft HT SoftFalseIndigoLeafMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFalseIndigoLeafMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHkxBlooms(on: root)
        addHkxStems(on: root)
        addHkxLeaves(on: root)
        addHkxBees(on: root)
        addHkxDew(on: root)
        addHkxGrass(on: root)
        addHkxButterfly(on: root)
        addHkxStone(on: root)
        addHkxSoil(on: root)
        addHkxCloth(on: root)
        addHkxBase(on: root)
        addHkxShadow(on: root)
        polishSoftFalseIndigoLeafMossCrestMaterials(on: root)
    }

    private static func addHkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFalseIndigoLeafMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHkxStems(on root: SCNNode) {
        if root.childNode(withName: "htHkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFalseIndigoLeafMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFalseIndigoLeafMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHkxBees(on root: SCNNode) {
        if root.childNode(withName: "htHkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFalseIndigoLeafMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHkxDew(on root: SCNNode) {
        if root.childNode(withName: "htHkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFalseIndigoLeafMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htHkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFalseIndigoLeafMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFalseIndigoLeafMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHkxStone(on root: SCNNode) {
        if root.childNode(withName: "htHkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFalseIndigoLeafMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htHkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoLeafMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htHkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoLeafMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHkxBase(on root: SCNNode) {
        if root.childNode(withName: "htHkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoLeafMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htHkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoLeafMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFalseIndigoLeafMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
