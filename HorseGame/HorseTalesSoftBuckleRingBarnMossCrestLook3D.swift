import SceneKit
import UIKit

/// Soft HT SoftBuckleRingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleRingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPPBlooms(on: root)
        addKPPStems(on: root)
        addKPPLeaves(on: root)
        addKPPBees(on: root)
        addKPPDew(on: root)
        addKPPGrass(on: root)
        addKPPButterfly(on: root)
        addKPPStone(on: root)
        addKPPSoil(on: root)
        addKPPCloth(on: root)
        addKPPBase(on: root)
        addKPPShadow(on: root)
        polishSoftBuckleRingBarnMossCrestMaterials(on: root)
    }

    private static func addKPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleRingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPPStems(on root: SCNNode) {
        if root.childNode(withName: "htKPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleRingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleRingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPPBees(on root: SCNNode) {
        if root.childNode(withName: "htKPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleRingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPPDew(on root: SCNNode) {
        if root.childNode(withName: "htKPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleRingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleRingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleRingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPPStone(on root: SCNNode) {
        if root.childNode(withName: "htKPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleRingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleRingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleRingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPPBase(on root: SCNNode) {
        if root.childNode(withName: "htKPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleRingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleRingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleRingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
