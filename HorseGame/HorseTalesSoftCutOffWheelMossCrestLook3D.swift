import SceneKit
import UIKit

/// Soft HT SoftCutOffWheelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCutOffWheelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJVBlooms(on: root)
        addDJVStems(on: root)
        addDJVLeaves(on: root)
        addDJVBees(on: root)
        addDJVDew(on: root)
        addDJVGrass(on: root)
        addDJVButterfly(on: root)
        addDJVStone(on: root)
        addDJVSoil(on: root)
        addDJVCloth(on: root)
        addDJVBase(on: root)
        addDJVShadow(on: root)
        polishSoftCutOffWheelMossCrestMaterials(on: root)
    }

    private static func addDJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCutOffWheelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJVStems(on root: SCNNode) {
        if root.childNode(withName: "htDJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCutOffWheelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCutOffWheelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJVBees(on root: SCNNode) {
        if root.childNode(withName: "htDJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCutOffWheelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJVDew(on root: SCNNode) {
        if root.childNode(withName: "htDJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCutOffWheelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCutOffWheelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCutOffWheelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJVStone(on root: SCNNode) {
        if root.childNode(withName: "htDJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCutOffWheelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutOffWheelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutOffWheelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJVBase(on root: SCNNode) {
        if root.childNode(withName: "htDJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutOffWheelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutOffWheelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCutOffWheelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
