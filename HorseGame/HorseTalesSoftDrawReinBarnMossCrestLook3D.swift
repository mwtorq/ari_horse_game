import SceneKit
import UIKit

/// Soft HT SoftDrawReinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrawReinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLRBlooms(on: root)
        addFLRStems(on: root)
        addFLRLeaves(on: root)
        addFLRBees(on: root)
        addFLRDew(on: root)
        addFLRGrass(on: root)
        addFLRButterfly(on: root)
        addFLRStone(on: root)
        addFLRSoil(on: root)
        addFLRCloth(on: root)
        addFLRBase(on: root)
        addFLRShadow(on: root)
        polishSoftDrawReinBarnMossCrestMaterials(on: root)
    }

    private static func addFLRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrawReinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLRStems(on root: SCNNode) {
        if root.childNode(withName: "htFLRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrawReinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrawReinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLRBees(on root: SCNNode) {
        if root.childNode(withName: "htFLRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrawReinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLRDew(on root: SCNNode) {
        if root.childNode(withName: "htFLRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrawReinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrawReinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrawReinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLRStone(on root: SCNNode) {
        if root.childNode(withName: "htFLRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrawReinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDrawReinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDrawReinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLRBase(on root: SCNNode) {
        if root.childNode(withName: "htFLRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDrawReinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDrawReinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrawReinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
