import SceneKit
import UIKit

/// Soft HT SoftSpruceConeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpruceConeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHckBlooms(on: root)
        addHckStems(on: root)
        addHckLeaves(on: root)
        addHckBees(on: root)
        addHckDew(on: root)
        addHckGrass(on: root)
        addHckButterfly(on: root)
        addHckStone(on: root)
        addHckSoil(on: root)
        addHckCloth(on: root)
        addHckBase(on: root)
        addHckShadow(on: root)
        polishSoftSpruceConeMossCrestMaterials(on: root)
    }

    private static func addHckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpruceConeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHckStems(on root: SCNNode) {
        if root.childNode(withName: "htHckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpruceConeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpruceConeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHckBees(on root: SCNNode) {
        if root.childNode(withName: "htHckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpruceConeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHckDew(on root: SCNNode) {
        if root.childNode(withName: "htHckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpruceConeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHckGrass(on root: SCNNode) {
        if root.childNode(withName: "htHckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpruceConeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpruceConeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHckStone(on root: SCNNode) {
        if root.childNode(withName: "htHckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpruceConeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHckSoil(on root: SCNNode) {
        if root.childNode(withName: "htHckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpruceConeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHckCloth(on root: SCNNode) {
        if root.childNode(withName: "htHckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpruceConeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHckBase(on root: SCNNode) {
        if root.childNode(withName: "htHckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpruceConeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHckShadow(on root: SCNNode) {
        if root.childNode(withName: "htHckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHckShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpruceConeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpruceConeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
