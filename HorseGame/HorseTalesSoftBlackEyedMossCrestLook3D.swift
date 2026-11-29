import SceneKit
import UIKit

/// Soft HT SoftBlackEyedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackEyedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDhxBlooms(on: root)
        addDhxStems(on: root)
        addDhxLeaves(on: root)
        addDhxBees(on: root)
        addDhxDew(on: root)
        addDhxGrass(on: root)
        addDhxButterfly(on: root)
        addDhxStone(on: root)
        addDhxSoil(on: root)
        addDhxCloth(on: root)
        addDhxBase(on: root)
        addDhxShadow(on: root)
        polishSoftBlackEyedMossCrestMaterials(on: root)
    }

    private static func addDhxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDhxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackEyedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDhxStems(on root: SCNNode) {
        if root.childNode(withName: "htDhxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackEyedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDhxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDhxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackEyedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDhxBees(on root: SCNNode) {
        if root.childNode(withName: "htDhxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackEyedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDhxDew(on root: SCNNode) {
        if root.childNode(withName: "htDhxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackEyedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDhxGrass(on root: SCNNode) {
        if root.childNode(withName: "htDhxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackEyedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDhxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDhxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackEyedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDhxStone(on root: SCNNode) {
        if root.childNode(withName: "htDhxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackEyedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDhxSoil(on root: SCNNode) {
        if root.childNode(withName: "htDhxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlackEyedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDhxCloth(on root: SCNNode) {
        if root.childNode(withName: "htDhxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlackEyedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDhxBase(on root: SCNNode) {
        if root.childNode(withName: "htDhxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlackEyedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDhxShadow(on root: SCNNode) {
        if root.childNode(withName: "htDhxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhxShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlackEyedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackEyedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
