import SceneKit
import UIKit

/// Soft HT SoftEyeHoleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeHoleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFPBlooms(on: root)
        addKFPStems(on: root)
        addKFPLeaves(on: root)
        addKFPBees(on: root)
        addKFPDew(on: root)
        addKFPGrass(on: root)
        addKFPButterfly(on: root)
        addKFPStone(on: root)
        addKFPSoil(on: root)
        addKFPCloth(on: root)
        addKFPBase(on: root)
        addKFPShadow(on: root)
        polishSoftEyeHoleBarnMossCrestMaterials(on: root)
    }

    private static func addKFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeHoleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFPStems(on root: SCNNode) {
        if root.childNode(withName: "htKFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeHoleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeHoleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFPBees(on root: SCNNode) {
        if root.childNode(withName: "htKFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeHoleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFPDew(on root: SCNNode) {
        if root.childNode(withName: "htKFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeHoleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeHoleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeHoleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFPStone(on root: SCNNode) {
        if root.childNode(withName: "htKFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeHoleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeHoleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeHoleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFPBase(on root: SCNNode) {
        if root.childNode(withName: "htKFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeHoleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeHoleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeHoleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
