import SceneKit
import UIKit

/// Soft HT SoftNematodePackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNematodePackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRLBlooms(on: root)
        addDRLStems(on: root)
        addDRLLeaves(on: root)
        addDRLBees(on: root)
        addDRLDew(on: root)
        addDRLGrass(on: root)
        addDRLButterfly(on: root)
        addDRLStone(on: root)
        addDRLSoil(on: root)
        addDRLCloth(on: root)
        addDRLBase(on: root)
        addDRLShadow(on: root)
        polishSoftNematodePackMossCrestMaterials(on: root)
    }

    private static func addDRLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNematodePackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRLStems(on root: SCNNode) {
        if root.childNode(withName: "htDRLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNematodePackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNematodePackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRLBees(on root: SCNNode) {
        if root.childNode(withName: "htDRLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNematodePackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRLDew(on root: SCNNode) {
        if root.childNode(withName: "htDRLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNematodePackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNematodePackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNematodePackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRLStone(on root: SCNNode) {
        if root.childNode(withName: "htDRLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNematodePackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNematodePackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNematodePackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRLBase(on root: SCNNode) {
        if root.childNode(withName: "htDRLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNematodePackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNematodePackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNematodePackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
