import SceneKit
import UIKit

/// Soft HT SoftRosetteBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRPBlooms(on: root)
        addIRPStems(on: root)
        addIRPLeaves(on: root)
        addIRPBees(on: root)
        addIRPDew(on: root)
        addIRPGrass(on: root)
        addIRPButterfly(on: root)
        addIRPStone(on: root)
        addIRPSoil(on: root)
        addIRPCloth(on: root)
        addIRPBase(on: root)
        addIRPShadow(on: root)
        polishSoftRosetteBagBarnMossCrestMaterials(on: root)
    }

    private static func addIRPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRPStems(on root: SCNNode) {
        if root.childNode(withName: "htIRPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRPBees(on root: SCNNode) {
        if root.childNode(withName: "htIRPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRPDew(on root: SCNNode) {
        if root.childNode(withName: "htIRPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRPStone(on root: SCNNode) {
        if root.childNode(withName: "htIRPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosetteBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosetteBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRPBase(on root: SCNNode) {
        if root.childNode(withName: "htIRPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosetteBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosetteBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
