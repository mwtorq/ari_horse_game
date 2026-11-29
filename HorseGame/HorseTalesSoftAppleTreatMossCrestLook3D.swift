import SceneKit
import UIKit

/// Soft HT SoftAppleTreatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAppleTreatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUZBlooms(on: root)
        addAUZStems(on: root)
        addAUZLeaves(on: root)
        addAUZBees(on: root)
        addAUZDew(on: root)
        addAUZGrass(on: root)
        addAUZButterfly(on: root)
        addAUZStone(on: root)
        addAUZSoil(on: root)
        addAUZCloth(on: root)
        addAUZBase(on: root)
        addAUZShadow(on: root)
        polishSoftAppleTreatMossCrestMaterials(on: root)
    }

    private static func addAUZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAppleTreatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUZStems(on root: SCNNode) {
        if root.childNode(withName: "htAUZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAppleTreatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAppleTreatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUZBees(on root: SCNNode) {
        if root.childNode(withName: "htAUZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAppleTreatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUZDew(on root: SCNNode) {
        if root.childNode(withName: "htAUZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAppleTreatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAppleTreatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAppleTreatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUZStone(on root: SCNNode) {
        if root.childNode(withName: "htAUZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAppleTreatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAppleTreatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAppleTreatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUZBase(on root: SCNNode) {
        if root.childNode(withName: "htAUZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAppleTreatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAppleTreatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAppleTreatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
