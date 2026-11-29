import SceneKit
import UIKit

/// Soft HT SoftChipGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChipGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQMBlooms(on: root)
        addEQMStems(on: root)
        addEQMLeaves(on: root)
        addEQMBees(on: root)
        addEQMDew(on: root)
        addEQMGrass(on: root)
        addEQMButterfly(on: root)
        addEQMStone(on: root)
        addEQMSoil(on: root)
        addEQMCloth(on: root)
        addEQMBase(on: root)
        addEQMShadow(on: root)
        polishSoftChipGuardMossCrestMaterials(on: root)
    }

    private static func addEQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChipGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQMStems(on root: SCNNode) {
        if root.childNode(withName: "htEQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChipGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChipGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQMBees(on root: SCNNode) {
        if root.childNode(withName: "htEQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChipGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQMDew(on root: SCNNode) {
        if root.childNode(withName: "htEQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChipGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChipGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChipGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQMStone(on root: SCNNode) {
        if root.childNode(withName: "htEQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChipGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChipGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChipGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQMBase(on root: SCNNode) {
        if root.childNode(withName: "htEQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChipGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChipGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChipGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
