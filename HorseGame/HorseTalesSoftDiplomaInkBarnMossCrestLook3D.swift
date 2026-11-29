import SceneKit
import UIKit

/// Soft HT SoftDiplomaInkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaInkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOIBlooms(on: root)
        addJOIStems(on: root)
        addJOILeaves(on: root)
        addJOIBees(on: root)
        addJOIDew(on: root)
        addJOIGrass(on: root)
        addJOIButterfly(on: root)
        addJOIStone(on: root)
        addJOISoil(on: root)
        addJOICloth(on: root)
        addJOIBase(on: root)
        addJOIShadow(on: root)
        polishSoftDiplomaInkBarnMossCrestMaterials(on: root)
    }

    private static func addJOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaInkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOIStems(on root: SCNNode) {
        if root.childNode(withName: "htJOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaInkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaInkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOIBees(on root: SCNNode) {
        if root.childNode(withName: "htJOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaInkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOIDew(on root: SCNNode) {
        if root.childNode(withName: "htJOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaInkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaInkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaInkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOIStone(on root: SCNNode) {
        if root.childNode(withName: "htJOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaInkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOISoil(on root: SCNNode) {
        if root.childNode(withName: "htJOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaInkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOICloth(on root: SCNNode) {
        if root.childNode(withName: "htJOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaInkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOIBase(on root: SCNNode) {
        if root.childNode(withName: "htJOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaInkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaInkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaInkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
