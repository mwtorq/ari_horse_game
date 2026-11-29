import SceneKit
import UIKit

/// Soft HT SoftRowboatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRowboatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYmwBlooms(on: root)
        addYmwStems(on: root)
        addYmwLeaves(on: root)
        addYmwBees(on: root)
        addYmwDew(on: root)
        addYmwGrass(on: root)
        addYmwButterfly(on: root)
        addYmwStone(on: root)
        addYmwSoil(on: root)
        addYmwCloth(on: root)
        addYmwBase(on: root)
        addYmwShadow(on: root)
        polishSoftRowboatMossCrestMaterials(on: root)
    }

    private static func addYmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRowboatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmwStems(on root: SCNNode) {
        if root.childNode(withName: "htYmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRowboatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRowboatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYmwBees(on root: SCNNode) {
        if root.childNode(withName: "htYmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRowboatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmwDew(on root: SCNNode) {
        if root.childNode(withName: "htYmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRowboatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htYmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRowboatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRowboatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmwStone(on root: SCNNode) {
        if root.childNode(withName: "htYmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRowboatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htYmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRowboatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htYmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRowboatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmwBase(on root: SCNNode) {
        if root.childNode(withName: "htYmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRowboatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htYmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRowboatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRowboatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
