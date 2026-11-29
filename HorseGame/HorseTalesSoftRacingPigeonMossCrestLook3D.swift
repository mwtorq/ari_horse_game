import SceneKit
import UIKit

/// Soft HT SoftRacingPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRacingPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBONBlooms(on: root)
        addBONStems(on: root)
        addBONLeaves(on: root)
        addBONBees(on: root)
        addBONDew(on: root)
        addBONGrass(on: root)
        addBONButterfly(on: root)
        addBONStone(on: root)
        addBONSoil(on: root)
        addBONCloth(on: root)
        addBONBase(on: root)
        addBONShadow(on: root)
        polishSoftRacingPigeonMossCrestMaterials(on: root)
    }

    private static func addBONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRacingPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBONStems(on root: SCNNode) {
        if root.childNode(withName: "htBONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRacingPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRacingPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBONBees(on root: SCNNode) {
        if root.childNode(withName: "htBONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRacingPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBONDew(on root: SCNNode) {
        if root.childNode(withName: "htBONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRacingPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBONGrass(on root: SCNNode) {
        if root.childNode(withName: "htBONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRacingPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRacingPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBONStone(on root: SCNNode) {
        if root.childNode(withName: "htBONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRacingPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBONSoil(on root: SCNNode) {
        if root.childNode(withName: "htBONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRacingPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBONCloth(on root: SCNNode) {
        if root.childNode(withName: "htBONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRacingPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBONBase(on root: SCNNode) {
        if root.childNode(withName: "htBONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRacingPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBONShadow(on root: SCNNode) {
        if root.childNode(withName: "htBONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBONShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRacingPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRacingPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
