import SceneKit
import UIKit

/// Soft HT SoftWaterTrapAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterTrapAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELPBlooms(on: root)
        addELPStems(on: root)
        addELPLeaves(on: root)
        addELPBees(on: root)
        addELPDew(on: root)
        addELPGrass(on: root)
        addELPButterfly(on: root)
        addELPStone(on: root)
        addELPSoil(on: root)
        addELPCloth(on: root)
        addELPBase(on: root)
        addELPShadow(on: root)
        polishSoftWaterTrapAirMossCrestMaterials(on: root)
    }

    private static func addELPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterTrapAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELPStems(on root: SCNNode) {
        if root.childNode(withName: "htELPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterTrapAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterTrapAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELPBees(on root: SCNNode) {
        if root.childNode(withName: "htELPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterTrapAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELPDew(on root: SCNNode) {
        if root.childNode(withName: "htELPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterTrapAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELPGrass(on root: SCNNode) {
        if root.childNode(withName: "htELPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterTrapAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterTrapAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELPStone(on root: SCNNode) {
        if root.childNode(withName: "htELPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterTrapAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELPSoil(on root: SCNNode) {
        if root.childNode(withName: "htELPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterTrapAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELPCloth(on root: SCNNode) {
        if root.childNode(withName: "htELPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterTrapAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELPBase(on root: SCNNode) {
        if root.childNode(withName: "htELPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterTrapAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELPShadow(on root: SCNNode) {
        if root.childNode(withName: "htELPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterTrapAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterTrapAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
