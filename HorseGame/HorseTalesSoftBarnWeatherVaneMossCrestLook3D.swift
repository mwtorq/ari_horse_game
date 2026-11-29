import SceneKit
import UIKit

/// Soft HT SoftBarnWeatherVaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnWeatherVaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNZBlooms(on: root)
        addGNZStems(on: root)
        addGNZLeaves(on: root)
        addGNZBees(on: root)
        addGNZDew(on: root)
        addGNZGrass(on: root)
        addGNZButterfly(on: root)
        addGNZStone(on: root)
        addGNZSoil(on: root)
        addGNZCloth(on: root)
        addGNZBase(on: root)
        addGNZShadow(on: root)
        polishSoftBarnWeatherVaneMossCrestMaterials(on: root)
    }

    private static func addGNZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnWeatherVaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNZStems(on root: SCNNode) {
        if root.childNode(withName: "htGNZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnWeatherVaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnWeatherVaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNZBees(on root: SCNNode) {
        if root.childNode(withName: "htGNZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnWeatherVaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNZDew(on root: SCNNode) {
        if root.childNode(withName: "htGNZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnWeatherVaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnWeatherVaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnWeatherVaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNZStone(on root: SCNNode) {
        if root.childNode(withName: "htGNZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnWeatherVaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnWeatherVaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnWeatherVaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNZBase(on root: SCNNode) {
        if root.childNode(withName: "htGNZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnWeatherVaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnWeatherVaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnWeatherVaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
