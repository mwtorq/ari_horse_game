import SceneKit
import UIKit

/// Soft HT SoftBlowGunAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlowGunAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELJBlooms(on: root)
        addELJStems(on: root)
        addELJLeaves(on: root)
        addELJBees(on: root)
        addELJDew(on: root)
        addELJGrass(on: root)
        addELJButterfly(on: root)
        addELJStone(on: root)
        addELJSoil(on: root)
        addELJCloth(on: root)
        addELJBase(on: root)
        addELJShadow(on: root)
        polishSoftBlowGunAirMossCrestMaterials(on: root)
    }

    private static func addELJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlowGunAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELJStems(on root: SCNNode) {
        if root.childNode(withName: "htELJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlowGunAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlowGunAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELJBees(on root: SCNNode) {
        if root.childNode(withName: "htELJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlowGunAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELJDew(on root: SCNNode) {
        if root.childNode(withName: "htELJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlowGunAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELJGrass(on root: SCNNode) {
        if root.childNode(withName: "htELJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlowGunAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlowGunAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELJStone(on root: SCNNode) {
        if root.childNode(withName: "htELJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlowGunAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELJSoil(on root: SCNNode) {
        if root.childNode(withName: "htELJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlowGunAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELJCloth(on root: SCNNode) {
        if root.childNode(withName: "htELJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlowGunAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELJBase(on root: SCNNode) {
        if root.childNode(withName: "htELJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlowGunAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELJShadow(on root: SCNNode) {
        if root.childNode(withName: "htELJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlowGunAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlowGunAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
