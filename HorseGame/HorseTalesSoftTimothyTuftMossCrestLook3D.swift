import SceneKit
import UIKit

/// Soft HT SoftTimothyTuftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTimothyTuftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQbwBlooms(on: root)
        addQbwStems(on: root)
        addQbwLeaves(on: root)
        addQbwBees(on: root)
        addQbwDew(on: root)
        addQbwGrass(on: root)
        addQbwButterfly(on: root)
        addQbwStone(on: root)
        addQbwSoil(on: root)
        addQbwCloth(on: root)
        addQbwBase(on: root)
        addQbwShadow(on: root)
        polishSoftTimothyTuftMossCrestMaterials(on: root)
    }

    private static func addQbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTimothyTuftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbwStems(on root: SCNNode) {
        if root.childNode(withName: "htQbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTimothyTuftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTimothyTuftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQbwBees(on root: SCNNode) {
        if root.childNode(withName: "htQbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTimothyTuftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbwDew(on root: SCNNode) {
        if root.childNode(withName: "htQbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTimothyTuftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htQbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTimothyTuftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTimothyTuftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbwStone(on root: SCNNode) {
        if root.childNode(withName: "htQbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTimothyTuftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htQbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTimothyTuftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htQbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTimothyTuftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbwBase(on root: SCNNode) {
        if root.childNode(withName: "htQbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTimothyTuftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htQbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTimothyTuftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTimothyTuftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
