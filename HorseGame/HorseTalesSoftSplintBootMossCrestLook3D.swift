import SceneKit
import UIKit

/// Soft HT SoftSplintBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSplintBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUycBlooms(on: root)
        addUycStems(on: root)
        addUycLeaves(on: root)
        addUycBees(on: root)
        addUycDew(on: root)
        addUycGrass(on: root)
        addUycButterfly(on: root)
        addUycStone(on: root)
        addUycSoil(on: root)
        addUycCloth(on: root)
        addUycBase(on: root)
        addUycShadow(on: root)
        polishSoftSplintBootMossCrestMaterials(on: root)
    }

    private static func addUycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSplintBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUycStems(on root: SCNNode) {
        if root.childNode(withName: "htUycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSplintBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSplintBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUycBees(on root: SCNNode) {
        if root.childNode(withName: "htUycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSplintBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUycDew(on root: SCNNode) {
        if root.childNode(withName: "htUycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSplintBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUycGrass(on root: SCNNode) {
        if root.childNode(withName: "htUycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSplintBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSplintBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUycStone(on root: SCNNode) {
        if root.childNode(withName: "htUycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSplintBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUycSoil(on root: SCNNode) {
        if root.childNode(withName: "htUycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSplintBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUycCloth(on root: SCNNode) {
        if root.childNode(withName: "htUycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSplintBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUycBase(on root: SCNNode) {
        if root.childNode(withName: "htUycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSplintBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUycShadow(on root: SCNNode) {
        if root.childNode(withName: "htUycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUycShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSplintBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSplintBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
