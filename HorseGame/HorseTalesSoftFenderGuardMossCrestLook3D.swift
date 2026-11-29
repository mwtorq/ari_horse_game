import SceneKit
import UIKit

/// Soft HT SoftFenderGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenderGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVABlooms(on: root)
        addBVAStems(on: root)
        addBVALeaves(on: root)
        addBVABees(on: root)
        addBVADew(on: root)
        addBVAGrass(on: root)
        addBVAButterfly(on: root)
        addBVAStone(on: root)
        addBVASoil(on: root)
        addBVACloth(on: root)
        addBVABase(on: root)
        addBVAShadow(on: root)
        polishSoftFenderGuardMossCrestMaterials(on: root)
    }

    private static func addBVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenderGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVAStems(on root: SCNNode) {
        if root.childNode(withName: "htBVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenderGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenderGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVABees(on root: SCNNode) {
        if root.childNode(withName: "htBVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenderGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVADew(on root: SCNNode) {
        if root.childNode(withName: "htBVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenderGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenderGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenderGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVAStone(on root: SCNNode) {
        if root.childNode(withName: "htBVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenderGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVASoil(on root: SCNNode) {
        if root.childNode(withName: "htBVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenderGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVACloth(on root: SCNNode) {
        if root.childNode(withName: "htBVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenderGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVABase(on root: SCNNode) {
        if root.childNode(withName: "htBVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenderGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenderGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenderGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
