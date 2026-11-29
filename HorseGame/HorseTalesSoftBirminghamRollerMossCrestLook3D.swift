import SceneKit
import UIKit

/// Soft HT SoftBirminghamRollerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirminghamRollerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPGBlooms(on: root)
        addBPGStems(on: root)
        addBPGLeaves(on: root)
        addBPGBees(on: root)
        addBPGDew(on: root)
        addBPGGrass(on: root)
        addBPGButterfly(on: root)
        addBPGStone(on: root)
        addBPGSoil(on: root)
        addBPGCloth(on: root)
        addBPGBase(on: root)
        addBPGShadow(on: root)
        polishSoftBirminghamRollerMossCrestMaterials(on: root)
    }

    private static func addBPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirminghamRollerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPGStems(on root: SCNNode) {
        if root.childNode(withName: "htBPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirminghamRollerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirminghamRollerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPGBees(on root: SCNNode) {
        if root.childNode(withName: "htBPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirminghamRollerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPGDew(on root: SCNNode) {
        if root.childNode(withName: "htBPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirminghamRollerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirminghamRollerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirminghamRollerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPGStone(on root: SCNNode) {
        if root.childNode(withName: "htBPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirminghamRollerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBirminghamRollerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBirminghamRollerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPGBase(on root: SCNNode) {
        if root.childNode(withName: "htBPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBirminghamRollerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPGShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBirminghamRollerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirminghamRollerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
