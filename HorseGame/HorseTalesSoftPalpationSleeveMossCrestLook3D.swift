import SceneKit
import UIKit

/// Soft HT SoftPalpationSleeveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPalpationSleeveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEVBlooms(on: root)
        addGEVStems(on: root)
        addGEVLeaves(on: root)
        addGEVBees(on: root)
        addGEVDew(on: root)
        addGEVGrass(on: root)
        addGEVButterfly(on: root)
        addGEVStone(on: root)
        addGEVSoil(on: root)
        addGEVCloth(on: root)
        addGEVBase(on: root)
        addGEVShadow(on: root)
        polishSoftPalpationSleeveMossCrestMaterials(on: root)
    }

    private static func addGEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPalpationSleeveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEVStems(on root: SCNNode) {
        if root.childNode(withName: "htGEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPalpationSleeveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPalpationSleeveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEVBees(on root: SCNNode) {
        if root.childNode(withName: "htGEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPalpationSleeveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEVDew(on root: SCNNode) {
        if root.childNode(withName: "htGEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPalpationSleeveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPalpationSleeveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPalpationSleeveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEVStone(on root: SCNNode) {
        if root.childNode(withName: "htGEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPalpationSleeveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPalpationSleeveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPalpationSleeveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEVBase(on root: SCNNode) {
        if root.childNode(withName: "htGEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPalpationSleeveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPalpationSleeveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPalpationSleeveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
