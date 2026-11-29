import SceneKit
import UIKit

/// Soft HT SoftHalterHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSPBlooms(on: root)
        addHSPStems(on: root)
        addHSPLeaves(on: root)
        addHSPBees(on: root)
        addHSPDew(on: root)
        addHSPGrass(on: root)
        addHSPButterfly(on: root)
        addHSPStone(on: root)
        addHSPSoil(on: root)
        addHSPCloth(on: root)
        addHSPBase(on: root)
        addHSPShadow(on: root)
        polishSoftHalterHangerMossCrestMaterials(on: root)
    }

    private static func addHSPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSPStems(on root: SCNNode) {
        if root.childNode(withName: "htHSPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSPBees(on root: SCNNode) {
        if root.childNode(withName: "htHSPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSPDew(on root: SCNNode) {
        if root.childNode(withName: "htHSPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSPStone(on root: SCNNode) {
        if root.childNode(withName: "htHSPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSPBase(on root: SCNNode) {
        if root.childNode(withName: "htHSPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
