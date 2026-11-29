import SceneKit
import UIKit

/// Soft HT SoftTriticaleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTriticaleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTriBlooms(on: root)
        addTriStems(on: root)
        addTriLeaves(on: root)
        addTriBees(on: root)
        addTriDew(on: root)
        addTriGrass(on: root)
        addTriButterfly(on: root)
        addTriStone(on: root)
        addTriSoil(on: root)
        addTriCloth(on: root)
        addTriBase(on: root)
        addTriShadow(on: root)
        polishSoftTriticaleCrestMaterials(on: root)
    }

    private static func addTriBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTriBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTriticaleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTriStems(on root: SCNNode) {
        if root.childNode(withName: "htTriStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTriticaleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTriLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTriLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTriticaleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTriBees(on root: SCNNode) {
        if root.childNode(withName: "htTriBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTriticaleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTriDew(on root: SCNNode) {
        if root.childNode(withName: "htTriDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTriticaleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTriGrass(on root: SCNNode) {
        if root.childNode(withName: "htTriGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTriticaleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTriButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTriButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTriticaleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTriStone(on root: SCNNode) {
        if root.childNode(withName: "htTriStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTriticaleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTriSoil(on root: SCNNode) {
        if root.childNode(withName: "htTriSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTriticaleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTriCloth(on root: SCNNode) {
        if root.childNode(withName: "htTriCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTriticaleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTriBase(on root: SCNNode) {
        if root.childNode(withName: "htTriBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTriticaleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTriShadow(on root: SCNNode) {
        if root.childNode(withName: "htTriShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTriShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTriticaleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTriticaleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
