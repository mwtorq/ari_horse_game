import SceneKit
import UIKit

/// Soft HT SoftChestnutBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChestnutBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addChzBlooms(on: root)
        addChzStems(on: root)
        addChzLeaves(on: root)
        addChzBees(on: root)
        addChzDew(on: root)
        addChzGrass(on: root)
        addChzButterfly(on: root)
        addChzStone(on: root)
        addChzSoil(on: root)
        addChzCloth(on: root)
        addChzBase(on: root)
        addChzShadow(on: root)
        polishSoftChestnutBoleteCrestMaterials(on: root)
    }

    private static func addChzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChestnutBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChzStems(on root: SCNNode) {
        if root.childNode(withName: "htChzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChestnutBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChestnutBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChzBees(on root: SCNNode) {
        if root.childNode(withName: "htChzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChestnutBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChzDew(on root: SCNNode) {
        if root.childNode(withName: "htChzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChestnutBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChzGrass(on root: SCNNode) {
        if root.childNode(withName: "htChzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChestnutBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChestnutBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChzStone(on root: SCNNode) {
        if root.childNode(withName: "htChzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChestnutBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChzSoil(on root: SCNNode) {
        if root.childNode(withName: "htChzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChestnutBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChzCloth(on root: SCNNode) {
        if root.childNode(withName: "htChzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChestnutBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChzBase(on root: SCNNode) {
        if root.childNode(withName: "htChzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChestnutBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChzShadow(on root: SCNNode) {
        if root.childNode(withName: "htChzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChzShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChestnutBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChestnutBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
