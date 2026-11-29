import SceneKit
import UIKit

/// Soft HT SoftLeadRopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadRopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVycBlooms(on: root)
        addVycStems(on: root)
        addVycLeaves(on: root)
        addVycBees(on: root)
        addVycDew(on: root)
        addVycGrass(on: root)
        addVycButterfly(on: root)
        addVycStone(on: root)
        addVycSoil(on: root)
        addVycCloth(on: root)
        addVycBase(on: root)
        addVycShadow(on: root)
        polishSoftLeadRopeMossCrestMaterials(on: root)
    }

    private static func addVycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadRopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVycStems(on root: SCNNode) {
        if root.childNode(withName: "htVycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadRopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadRopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVycBees(on root: SCNNode) {
        if root.childNode(withName: "htVycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadRopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVycDew(on root: SCNNode) {
        if root.childNode(withName: "htVycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadRopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVycGrass(on root: SCNNode) {
        if root.childNode(withName: "htVycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadRopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadRopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVycStone(on root: SCNNode) {
        if root.childNode(withName: "htVycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadRopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVycSoil(on root: SCNNode) {
        if root.childNode(withName: "htVycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadRopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVycCloth(on root: SCNNode) {
        if root.childNode(withName: "htVycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadRopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVycBase(on root: SCNNode) {
        if root.childNode(withName: "htVycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadRopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVycShadow(on root: SCNNode) {
        if root.childNode(withName: "htVycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVycShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadRopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadRopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
