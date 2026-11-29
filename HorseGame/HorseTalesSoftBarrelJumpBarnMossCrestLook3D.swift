import SceneKit
import UIKit

/// Soft HT SoftBarrelJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarrelJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNPBlooms(on: root)
        addFNPStems(on: root)
        addFNPLeaves(on: root)
        addFNPBees(on: root)
        addFNPDew(on: root)
        addFNPGrass(on: root)
        addFNPButterfly(on: root)
        addFNPStone(on: root)
        addFNPSoil(on: root)
        addFNPCloth(on: root)
        addFNPBase(on: root)
        addFNPShadow(on: root)
        polishSoftBarrelJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFNPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarrelJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNPStems(on root: SCNNode) {
        if root.childNode(withName: "htFNPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarrelJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarrelJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNPBees(on root: SCNNode) {
        if root.childNode(withName: "htFNPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarrelJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNPDew(on root: SCNNode) {
        if root.childNode(withName: "htFNPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarrelJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarrelJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarrelJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNPStone(on root: SCNNode) {
        if root.childNode(withName: "htFNPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarrelJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarrelJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarrelJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNPBase(on root: SCNNode) {
        if root.childNode(withName: "htFNPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarrelJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarrelJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarrelJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
