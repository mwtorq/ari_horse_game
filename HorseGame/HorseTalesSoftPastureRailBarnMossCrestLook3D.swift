import SceneKit
import UIKit

/// Soft HT SoftPastureRailBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureRailBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYZBlooms(on: root)
        addGYZStems(on: root)
        addGYZLeaves(on: root)
        addGYZBees(on: root)
        addGYZDew(on: root)
        addGYZGrass(on: root)
        addGYZButterfly(on: root)
        addGYZStone(on: root)
        addGYZSoil(on: root)
        addGYZCloth(on: root)
        addGYZBase(on: root)
        addGYZShadow(on: root)
        polishSoftPastureRailBarnMossCrestMaterials(on: root)
    }

    private static func addGYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureRailBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYZStems(on root: SCNNode) {
        if root.childNode(withName: "htGYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureRailBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureRailBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYZBees(on root: SCNNode) {
        if root.childNode(withName: "htGYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureRailBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYZDew(on root: SCNNode) {
        if root.childNode(withName: "htGYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureRailBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureRailBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureRailBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYZStone(on root: SCNNode) {
        if root.childNode(withName: "htGYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureRailBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureRailBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureRailBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYZBase(on root: SCNNode) {
        if root.childNode(withName: "htGYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureRailBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureRailBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureRailBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
