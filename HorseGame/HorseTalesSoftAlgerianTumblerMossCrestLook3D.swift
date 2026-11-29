import SceneKit
import UIKit

/// Soft HT SoftAlgerianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlgerianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRLBlooms(on: root)
        addBRLStems(on: root)
        addBRLLeaves(on: root)
        addBRLBees(on: root)
        addBRLDew(on: root)
        addBRLGrass(on: root)
        addBRLButterfly(on: root)
        addBRLStone(on: root)
        addBRLSoil(on: root)
        addBRLCloth(on: root)
        addBRLBase(on: root)
        addBRLShadow(on: root)
        polishSoftAlgerianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlgerianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRLStems(on root: SCNNode) {
        if root.childNode(withName: "htBRLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlgerianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlgerianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRLBees(on root: SCNNode) {
        if root.childNode(withName: "htBRLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlgerianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRLDew(on root: SCNNode) {
        if root.childNode(withName: "htBRLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlgerianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlgerianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlgerianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRLStone(on root: SCNNode) {
        if root.childNode(withName: "htBRLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlgerianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlgerianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlgerianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRLBase(on root: SCNNode) {
        if root.childNode(withName: "htBRLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlgerianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlgerianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlgerianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
