import SceneKit
import UIKit

/// Soft HT SoftRegulatorAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRegulatorAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELOBlooms(on: root)
        addELOStems(on: root)
        addELOLeaves(on: root)
        addELOBees(on: root)
        addELODew(on: root)
        addELOGrass(on: root)
        addELOButterfly(on: root)
        addELOStone(on: root)
        addELOSoil(on: root)
        addELOCloth(on: root)
        addELOBase(on: root)
        addELOShadow(on: root)
        polishSoftRegulatorAirMossCrestMaterials(on: root)
    }

    private static func addELOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRegulatorAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELOStems(on root: SCNNode) {
        if root.childNode(withName: "htELOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRegulatorAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRegulatorAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELOBees(on root: SCNNode) {
        if root.childNode(withName: "htELOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRegulatorAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELODew(on root: SCNNode) {
        if root.childNode(withName: "htELODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRegulatorAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELOGrass(on root: SCNNode) {
        if root.childNode(withName: "htELOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRegulatorAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRegulatorAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELOStone(on root: SCNNode) {
        if root.childNode(withName: "htELOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRegulatorAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELOSoil(on root: SCNNode) {
        if root.childNode(withName: "htELOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRegulatorAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELOCloth(on root: SCNNode) {
        if root.childNode(withName: "htELOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRegulatorAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELOBase(on root: SCNNode) {
        if root.childNode(withName: "htELOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRegulatorAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELOShadow(on root: SCNNode) {
        if root.childNode(withName: "htELOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRegulatorAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRegulatorAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
