import SceneKit
import UIKit

/// Soft HT SoftMiltonPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMiltonPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENMBlooms(on: root)
        addENMStems(on: root)
        addENMLeaves(on: root)
        addENMBees(on: root)
        addENMDew(on: root)
        addENMGrass(on: root)
        addENMButterfly(on: root)
        addENMStone(on: root)
        addENMSoil(on: root)
        addENMCloth(on: root)
        addENMBase(on: root)
        addENMShadow(on: root)
        polishSoftMiltonPlugMossCrestMaterials(on: root)
    }

    private static func addENMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMiltonPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENMStems(on root: SCNNode) {
        if root.childNode(withName: "htENMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMiltonPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMiltonPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENMBees(on root: SCNNode) {
        if root.childNode(withName: "htENMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMiltonPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENMDew(on root: SCNNode) {
        if root.childNode(withName: "htENMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMiltonPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENMGrass(on root: SCNNode) {
        if root.childNode(withName: "htENMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMiltonPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMiltonPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENMStone(on root: SCNNode) {
        if root.childNode(withName: "htENMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMiltonPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENMSoil(on root: SCNNode) {
        if root.childNode(withName: "htENMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMiltonPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENMCloth(on root: SCNNode) {
        if root.childNode(withName: "htENMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMiltonPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENMBase(on root: SCNNode) {
        if root.childNode(withName: "htENMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMiltonPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENMShadow(on root: SCNNode) {
        if root.childNode(withName: "htENMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMiltonPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMiltonPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
