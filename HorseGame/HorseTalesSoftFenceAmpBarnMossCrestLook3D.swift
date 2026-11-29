import SceneKit
import UIKit

/// Soft HT SoftFenceAmpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceAmpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWLBlooms(on: root)
        addGWLStems(on: root)
        addGWLLeaves(on: root)
        addGWLBees(on: root)
        addGWLDew(on: root)
        addGWLGrass(on: root)
        addGWLButterfly(on: root)
        addGWLStone(on: root)
        addGWLSoil(on: root)
        addGWLCloth(on: root)
        addGWLBase(on: root)
        addGWLShadow(on: root)
        polishSoftFenceAmpBarnMossCrestMaterials(on: root)
    }

    private static func addGWLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceAmpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWLStems(on root: SCNNode) {
        if root.childNode(withName: "htGWLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceAmpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceAmpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWLBees(on root: SCNNode) {
        if root.childNode(withName: "htGWLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceAmpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWLDew(on root: SCNNode) {
        if root.childNode(withName: "htGWLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceAmpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceAmpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceAmpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWLStone(on root: SCNNode) {
        if root.childNode(withName: "htGWLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceAmpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceAmpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceAmpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWLBase(on root: SCNNode) {
        if root.childNode(withName: "htGWLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceAmpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceAmpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceAmpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
