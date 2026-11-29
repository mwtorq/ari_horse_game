import SceneKit
import UIKit

/// Soft HT SoftSnowshoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnowshoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTyjBlooms(on: root)
        addTyjStems(on: root)
        addTyjLeaves(on: root)
        addTyjBees(on: root)
        addTyjDew(on: root)
        addTyjGrass(on: root)
        addTyjButterfly(on: root)
        addTyjStone(on: root)
        addTyjSoil(on: root)
        addTyjCloth(on: root)
        addTyjBase(on: root)
        addTyjShadow(on: root)
        polishSoftSnowshoeMossCrestMaterials(on: root)
    }

    private static func addTyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnowshoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTyjStems(on root: SCNNode) {
        if root.childNode(withName: "htTyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnowshoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnowshoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTyjBees(on root: SCNNode) {
        if root.childNode(withName: "htTyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnowshoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTyjDew(on root: SCNNode) {
        if root.childNode(withName: "htTyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnowshoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htTyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnowshoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnowshoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTyjStone(on root: SCNNode) {
        if root.childNode(withName: "htTyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnowshoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htTyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSnowshoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htTyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSnowshoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTyjBase(on root: SCNNode) {
        if root.childNode(withName: "htTyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSnowshoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htTyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSnowshoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnowshoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
