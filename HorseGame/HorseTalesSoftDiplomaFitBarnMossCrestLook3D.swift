import SceneKit
import UIKit

/// Soft HT SoftDiplomaFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNYBlooms(on: root)
        addJNYStems(on: root)
        addJNYLeaves(on: root)
        addJNYBees(on: root)
        addJNYDew(on: root)
        addJNYGrass(on: root)
        addJNYButterfly(on: root)
        addJNYStone(on: root)
        addJNYSoil(on: root)
        addJNYCloth(on: root)
        addJNYBase(on: root)
        addJNYShadow(on: root)
        polishSoftDiplomaFitBarnMossCrestMaterials(on: root)
    }

    private static func addJNYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNYStems(on root: SCNNode) {
        if root.childNode(withName: "htJNYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNYBees(on root: SCNNode) {
        if root.childNode(withName: "htJNYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNYDew(on root: SCNNode) {
        if root.childNode(withName: "htJNYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNYStone(on root: SCNNode) {
        if root.childNode(withName: "htJNYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNYBase(on root: SCNNode) {
        if root.childNode(withName: "htJNYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
