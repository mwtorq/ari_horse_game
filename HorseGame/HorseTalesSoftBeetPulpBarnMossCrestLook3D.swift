import SceneKit
import UIKit

/// Soft HT SoftBeetPulpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeetPulpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPPBlooms(on: root)
        addFPPStems(on: root)
        addFPPLeaves(on: root)
        addFPPBees(on: root)
        addFPPDew(on: root)
        addFPPGrass(on: root)
        addFPPButterfly(on: root)
        addFPPStone(on: root)
        addFPPSoil(on: root)
        addFPPCloth(on: root)
        addFPPBase(on: root)
        addFPPShadow(on: root)
        polishSoftBeetPulpBarnMossCrestMaterials(on: root)
    }

    private static func addFPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeetPulpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPPStems(on root: SCNNode) {
        if root.childNode(withName: "htFPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeetPulpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeetPulpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPPBees(on root: SCNNode) {
        if root.childNode(withName: "htFPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeetPulpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPPDew(on root: SCNNode) {
        if root.childNode(withName: "htFPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeetPulpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeetPulpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeetPulpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPPStone(on root: SCNNode) {
        if root.childNode(withName: "htFPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeetPulpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBeetPulpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBeetPulpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPPBase(on root: SCNNode) {
        if root.childNode(withName: "htFPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBeetPulpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBeetPulpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeetPulpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
