import SceneKit
import UIKit

/// Soft HT SoftNumberWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMZBlooms(on: root)
        addIMZStems(on: root)
        addIMZLeaves(on: root)
        addIMZBees(on: root)
        addIMZDew(on: root)
        addIMZGrass(on: root)
        addIMZButterfly(on: root)
        addIMZStone(on: root)
        addIMZSoil(on: root)
        addIMZCloth(on: root)
        addIMZBase(on: root)
        addIMZShadow(on: root)
        polishSoftNumberWashBarnMossCrestMaterials(on: root)
    }

    private static func addIMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMZStems(on root: SCNNode) {
        if root.childNode(withName: "htIMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMZBees(on root: SCNNode) {
        if root.childNode(withName: "htIMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMZDew(on root: SCNNode) {
        if root.childNode(withName: "htIMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMZStone(on root: SCNNode) {
        if root.childNode(withName: "htIMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMZBase(on root: SCNNode) {
        if root.childNode(withName: "htIMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
