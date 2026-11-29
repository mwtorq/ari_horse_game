import SceneKit
import UIKit

/// Soft HT SoftPressureRegulatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPressureRegulatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHZBlooms(on: root)
        addDHZStems(on: root)
        addDHZLeaves(on: root)
        addDHZBees(on: root)
        addDHZDew(on: root)
        addDHZGrass(on: root)
        addDHZButterfly(on: root)
        addDHZStone(on: root)
        addDHZSoil(on: root)
        addDHZCloth(on: root)
        addDHZBase(on: root)
        addDHZShadow(on: root)
        polishSoftPressureRegulatorMossCrestMaterials(on: root)
    }

    private static func addDHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPressureRegulatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHZStems(on root: SCNNode) {
        if root.childNode(withName: "htDHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPressureRegulatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPressureRegulatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHZBees(on root: SCNNode) {
        if root.childNode(withName: "htDHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPressureRegulatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHZDew(on root: SCNNode) {
        if root.childNode(withName: "htDHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPressureRegulatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPressureRegulatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPressureRegulatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHZStone(on root: SCNNode) {
        if root.childNode(withName: "htDHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPressureRegulatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPressureRegulatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPressureRegulatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHZBase(on root: SCNNode) {
        if root.childNode(withName: "htDHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPressureRegulatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPressureRegulatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPressureRegulatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
