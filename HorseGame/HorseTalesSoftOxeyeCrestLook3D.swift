import SceneKit
import UIKit

/// Soft HT SoftOxeyeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxeyeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOxxBlooms(on: root)
        addOxxStems(on: root)
        addOxxLeaves(on: root)
        addOxxBees(on: root)
        addOxxDew(on: root)
        addOxxGrass(on: root)
        addOxxButterfly(on: root)
        addOxxStone(on: root)
        addOxxSoil(on: root)
        addOxxCloth(on: root)
        addOxxBase(on: root)
        addOxxShadow(on: root)
        polishSoftOxeyeCrestMaterials(on: root)
    }

    private static func addOxxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOxxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxeyeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOxxStems(on root: SCNNode) {
        if root.childNode(withName: "htOxxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxeyeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOxxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOxxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxeyeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOxxBees(on root: SCNNode) {
        if root.childNode(withName: "htOxxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxeyeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOxxDew(on root: SCNNode) {
        if root.childNode(withName: "htOxxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxeyeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOxxGrass(on root: SCNNode) {
        if root.childNode(withName: "htOxxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxeyeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOxxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOxxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxeyeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOxxStone(on root: SCNNode) {
        if root.childNode(withName: "htOxxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxeyeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOxxSoil(on root: SCNNode) {
        if root.childNode(withName: "htOxxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOxeyeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOxxCloth(on root: SCNNode) {
        if root.childNode(withName: "htOxxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOxeyeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOxxBase(on root: SCNNode) {
        if root.childNode(withName: "htOxxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOxeyeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOxxShadow(on root: SCNNode) {
        if root.childNode(withName: "htOxxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOxeyeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxeyeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
