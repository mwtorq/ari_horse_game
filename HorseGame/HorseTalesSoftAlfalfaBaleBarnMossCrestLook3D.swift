import SceneKit
import UIKit

/// Soft HT SoftAlfalfaBaleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlfalfaBaleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPLBlooms(on: root)
        addFPLStems(on: root)
        addFPLLeaves(on: root)
        addFPLBees(on: root)
        addFPLDew(on: root)
        addFPLGrass(on: root)
        addFPLButterfly(on: root)
        addFPLStone(on: root)
        addFPLSoil(on: root)
        addFPLCloth(on: root)
        addFPLBase(on: root)
        addFPLShadow(on: root)
        polishSoftAlfalfaBaleBarnMossCrestMaterials(on: root)
    }

    private static func addFPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlfalfaBaleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPLStems(on root: SCNNode) {
        if root.childNode(withName: "htFPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlfalfaBaleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlfalfaBaleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPLBees(on root: SCNNode) {
        if root.childNode(withName: "htFPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlfalfaBaleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPLDew(on root: SCNNode) {
        if root.childNode(withName: "htFPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlfalfaBaleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlfalfaBaleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlfalfaBaleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPLStone(on root: SCNNode) {
        if root.childNode(withName: "htFPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlfalfaBaleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlfalfaBaleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlfalfaBaleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPLBase(on root: SCNNode) {
        if root.childNode(withName: "htFPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlfalfaBaleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlfalfaBaleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlfalfaBaleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
