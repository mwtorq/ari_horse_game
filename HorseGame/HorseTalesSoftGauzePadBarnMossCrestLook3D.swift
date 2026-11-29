import SceneKit
import UIKit

/// Soft HT SoftGauzePadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGauzePadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDLBlooms(on: root)
        addGDLStems(on: root)
        addGDLLeaves(on: root)
        addGDLBees(on: root)
        addGDLDew(on: root)
        addGDLGrass(on: root)
        addGDLButterfly(on: root)
        addGDLStone(on: root)
        addGDLSoil(on: root)
        addGDLCloth(on: root)
        addGDLBase(on: root)
        addGDLShadow(on: root)
        polishSoftGauzePadBarnMossCrestMaterials(on: root)
    }

    private static func addGDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGauzePadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDLStems(on root: SCNNode) {
        if root.childNode(withName: "htGDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGauzePadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGauzePadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDLBees(on root: SCNNode) {
        if root.childNode(withName: "htGDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGauzePadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDLDew(on root: SCNNode) {
        if root.childNode(withName: "htGDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGauzePadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGauzePadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGauzePadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDLStone(on root: SCNNode) {
        if root.childNode(withName: "htGDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGauzePadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGauzePadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGauzePadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDLBase(on root: SCNNode) {
        if root.childNode(withName: "htGDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGauzePadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGauzePadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGauzePadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
