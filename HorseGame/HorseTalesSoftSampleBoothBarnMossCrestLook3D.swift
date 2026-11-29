import SceneKit
import UIKit

/// Soft HT SoftSampleBoothBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSampleBoothBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJZBlooms(on: root)
        addGJZStems(on: root)
        addGJZLeaves(on: root)
        addGJZBees(on: root)
        addGJZDew(on: root)
        addGJZGrass(on: root)
        addGJZButterfly(on: root)
        addGJZStone(on: root)
        addGJZSoil(on: root)
        addGJZCloth(on: root)
        addGJZBase(on: root)
        addGJZShadow(on: root)
        polishSoftSampleBoothBarnMossCrestMaterials(on: root)
    }

    private static func addGJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSampleBoothBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJZStems(on root: SCNNode) {
        if root.childNode(withName: "htGJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSampleBoothBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSampleBoothBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJZBees(on root: SCNNode) {
        if root.childNode(withName: "htGJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSampleBoothBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJZDew(on root: SCNNode) {
        if root.childNode(withName: "htGJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSampleBoothBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSampleBoothBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSampleBoothBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJZStone(on root: SCNNode) {
        if root.childNode(withName: "htGJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSampleBoothBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSampleBoothBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSampleBoothBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJZBase(on root: SCNNode) {
        if root.childNode(withName: "htGJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSampleBoothBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSampleBoothBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSampleBoothBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
