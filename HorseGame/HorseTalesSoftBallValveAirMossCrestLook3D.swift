import SceneKit
import UIKit

/// Soft HT SoftBallValveAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBallValveAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELWBlooms(on: root)
        addELWStems(on: root)
        addELWLeaves(on: root)
        addELWBees(on: root)
        addELWDew(on: root)
        addELWGrass(on: root)
        addELWButterfly(on: root)
        addELWStone(on: root)
        addELWSoil(on: root)
        addELWCloth(on: root)
        addELWBase(on: root)
        addELWShadow(on: root)
        polishSoftBallValveAirMossCrestMaterials(on: root)
    }

    private static func addELWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBallValveAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELWStems(on root: SCNNode) {
        if root.childNode(withName: "htELWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBallValveAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBallValveAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELWBees(on root: SCNNode) {
        if root.childNode(withName: "htELWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBallValveAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELWDew(on root: SCNNode) {
        if root.childNode(withName: "htELWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBallValveAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELWGrass(on root: SCNNode) {
        if root.childNode(withName: "htELWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBallValveAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBallValveAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELWStone(on root: SCNNode) {
        if root.childNode(withName: "htELWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBallValveAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELWSoil(on root: SCNNode) {
        if root.childNode(withName: "htELWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBallValveAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELWCloth(on root: SCNNode) {
        if root.childNode(withName: "htELWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBallValveAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELWBase(on root: SCNNode) {
        if root.childNode(withName: "htELWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBallValveAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELWShadow(on root: SCNNode) {
        if root.childNode(withName: "htELWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBallValveAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBallValveAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
