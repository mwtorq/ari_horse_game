import SceneKit
import UIKit

/// Soft HT SoftStudWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStudWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFLBlooms(on: root)
        addCFLStems(on: root)
        addCFLLeaves(on: root)
        addCFLBees(on: root)
        addCFLDew(on: root)
        addCFLGrass(on: root)
        addCFLButterfly(on: root)
        addCFLStone(on: root)
        addCFLSoil(on: root)
        addCFLCloth(on: root)
        addCFLBase(on: root)
        addCFLShadow(on: root)
        polishSoftStudWrenchMossCrestMaterials(on: root)
    }

    private static func addCFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStudWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFLStems(on root: SCNNode) {
        if root.childNode(withName: "htCFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStudWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStudWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFLBees(on root: SCNNode) {
        if root.childNode(withName: "htCFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStudWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFLDew(on root: SCNNode) {
        if root.childNode(withName: "htCFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStudWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStudWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStudWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFLStone(on root: SCNNode) {
        if root.childNode(withName: "htCFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStudWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStudWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStudWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFLBase(on root: SCNNode) {
        if root.childNode(withName: "htCFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStudWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStudWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStudWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
