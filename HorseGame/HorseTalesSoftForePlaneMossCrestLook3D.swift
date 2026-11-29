import SceneKit
import UIKit

/// Soft HT SoftForePlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForePlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCPBlooms(on: root)
        addDCPStems(on: root)
        addDCPLeaves(on: root)
        addDCPBees(on: root)
        addDCPDew(on: root)
        addDCPGrass(on: root)
        addDCPButterfly(on: root)
        addDCPStone(on: root)
        addDCPSoil(on: root)
        addDCPCloth(on: root)
        addDCPBase(on: root)
        addDCPShadow(on: root)
        polishSoftForePlaneMossCrestMaterials(on: root)
    }

    private static func addDCPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softForePlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCPStems(on root: SCNNode) {
        if root.childNode(withName: "htDCPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softForePlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softForePlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCPBees(on root: SCNNode) {
        if root.childNode(withName: "htDCPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softForePlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCPDew(on root: SCNNode) {
        if root.childNode(withName: "htDCPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softForePlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softForePlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softForePlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCPStone(on root: SCNNode) {
        if root.childNode(withName: "htDCPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softForePlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForePlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForePlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCPBase(on root: SCNNode) {
        if root.childNode(withName: "htDCPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForePlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForePlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForePlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
