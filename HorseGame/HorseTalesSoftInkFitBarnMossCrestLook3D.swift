import SceneKit
import UIKit

/// Soft HT SoftInkFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLMBlooms(on: root)
        addJLMStems(on: root)
        addJLMLeaves(on: root)
        addJLMBees(on: root)
        addJLMDew(on: root)
        addJLMGrass(on: root)
        addJLMButterfly(on: root)
        addJLMStone(on: root)
        addJLMSoil(on: root)
        addJLMCloth(on: root)
        addJLMBase(on: root)
        addJLMShadow(on: root)
        polishSoftInkFitBarnMossCrestMaterials(on: root)
    }

    private static func addJLMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLMStems(on root: SCNNode) {
        if root.childNode(withName: "htJLMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLMBees(on root: SCNNode) {
        if root.childNode(withName: "htJLMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLMDew(on root: SCNNode) {
        if root.childNode(withName: "htJLMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLMStone(on root: SCNNode) {
        if root.childNode(withName: "htJLMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLMBase(on root: SCNNode) {
        if root.childNode(withName: "htJLMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInkFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
