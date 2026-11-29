import SceneKit
import UIKit

/// Soft HT SoftCheekGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheekGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUPBlooms(on: root)
        addBUPStems(on: root)
        addBUPLeaves(on: root)
        addBUPBees(on: root)
        addBUPDew(on: root)
        addBUPGrass(on: root)
        addBUPButterfly(on: root)
        addBUPStone(on: root)
        addBUPSoil(on: root)
        addBUPCloth(on: root)
        addBUPBase(on: root)
        addBUPShadow(on: root)
        polishSoftCheekGuardMossCrestMaterials(on: root)
    }

    private static func addBUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheekGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUPStems(on root: SCNNode) {
        if root.childNode(withName: "htBUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheekGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheekGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUPBees(on root: SCNNode) {
        if root.childNode(withName: "htBUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheekGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUPDew(on root: SCNNode) {
        if root.childNode(withName: "htBUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheekGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheekGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheekGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUPStone(on root: SCNNode) {
        if root.childNode(withName: "htBUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheekGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCheekGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCheekGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUPBase(on root: SCNNode) {
        if root.childNode(withName: "htBUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCheekGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCheekGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheekGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
