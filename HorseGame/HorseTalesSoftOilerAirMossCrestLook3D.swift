import SceneKit
import UIKit

/// Soft HT SoftOilerAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOilerAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELQBlooms(on: root)
        addELQStems(on: root)
        addELQLeaves(on: root)
        addELQBees(on: root)
        addELQDew(on: root)
        addELQGrass(on: root)
        addELQButterfly(on: root)
        addELQStone(on: root)
        addELQSoil(on: root)
        addELQCloth(on: root)
        addELQBase(on: root)
        addELQShadow(on: root)
        polishSoftOilerAirMossCrestMaterials(on: root)
    }

    private static func addELQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOilerAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELQStems(on root: SCNNode) {
        if root.childNode(withName: "htELQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOilerAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOilerAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELQBees(on root: SCNNode) {
        if root.childNode(withName: "htELQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOilerAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELQDew(on root: SCNNode) {
        if root.childNode(withName: "htELQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOilerAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELQGrass(on root: SCNNode) {
        if root.childNode(withName: "htELQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOilerAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOilerAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELQStone(on root: SCNNode) {
        if root.childNode(withName: "htELQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOilerAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELQSoil(on root: SCNNode) {
        if root.childNode(withName: "htELQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilerAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELQCloth(on root: SCNNode) {
        if root.childNode(withName: "htELQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilerAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELQBase(on root: SCNNode) {
        if root.childNode(withName: "htELQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilerAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELQShadow(on root: SCNNode) {
        if root.childNode(withName: "htELQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilerAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOilerAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
