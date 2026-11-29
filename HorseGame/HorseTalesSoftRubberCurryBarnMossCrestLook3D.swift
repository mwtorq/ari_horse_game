import SceneKit
import UIKit

/// Soft HT SoftRubberCurryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRubberCurryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFRBlooms(on: root)
        addFFRStems(on: root)
        addFFRLeaves(on: root)
        addFFRBees(on: root)
        addFFRDew(on: root)
        addFFRGrass(on: root)
        addFFRButterfly(on: root)
        addFFRStone(on: root)
        addFFRSoil(on: root)
        addFFRCloth(on: root)
        addFFRBase(on: root)
        addFFRShadow(on: root)
        polishSoftRubberCurryBarnMossCrestMaterials(on: root)
    }

    private static func addFFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRubberCurryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFRStems(on root: SCNNode) {
        if root.childNode(withName: "htFFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRubberCurryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRubberCurryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFRBees(on root: SCNNode) {
        if root.childNode(withName: "htFFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRubberCurryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFRDew(on root: SCNNode) {
        if root.childNode(withName: "htFFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRubberCurryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRubberCurryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRubberCurryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFRStone(on root: SCNNode) {
        if root.childNode(withName: "htFFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRubberCurryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRubberCurryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRubberCurryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFRBase(on root: SCNNode) {
        if root.childNode(withName: "htFFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRubberCurryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRubberCurryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRubberCurryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
