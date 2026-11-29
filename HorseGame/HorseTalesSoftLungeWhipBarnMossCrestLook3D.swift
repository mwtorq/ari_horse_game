import SceneKit
import UIKit

/// Soft HT SoftLungeWhipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungeWhipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLPBlooms(on: root)
        addFLPStems(on: root)
        addFLPLeaves(on: root)
        addFLPBees(on: root)
        addFLPDew(on: root)
        addFLPGrass(on: root)
        addFLPButterfly(on: root)
        addFLPStone(on: root)
        addFLPSoil(on: root)
        addFLPCloth(on: root)
        addFLPBase(on: root)
        addFLPShadow(on: root)
        polishSoftLungeWhipBarnMossCrestMaterials(on: root)
    }

    private static func addFLPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungeWhipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLPStems(on root: SCNNode) {
        if root.childNode(withName: "htFLPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungeWhipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungeWhipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLPBees(on root: SCNNode) {
        if root.childNode(withName: "htFLPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungeWhipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLPDew(on root: SCNNode) {
        if root.childNode(withName: "htFLPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungeWhipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungeWhipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungeWhipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLPStone(on root: SCNNode) {
        if root.childNode(withName: "htFLPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungeWhipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLungeWhipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLungeWhipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLPBase(on root: SCNNode) {
        if root.childNode(withName: "htFLPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLungeWhipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLungeWhipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungeWhipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
