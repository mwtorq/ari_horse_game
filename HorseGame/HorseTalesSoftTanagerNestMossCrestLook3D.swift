import SceneKit
import UIKit

/// Soft HT SoftTanagerNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTanagerNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIOBlooms(on: root)
        addBIOStems(on: root)
        addBIOLeaves(on: root)
        addBIOBees(on: root)
        addBIODew(on: root)
        addBIOGrass(on: root)
        addBIOButterfly(on: root)
        addBIOStone(on: root)
        addBIOSoil(on: root)
        addBIOCloth(on: root)
        addBIOBase(on: root)
        addBIOShadow(on: root)
        polishSoftTanagerNestMossCrestMaterials(on: root)
    }

    private static func addBIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTanagerNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIOStems(on root: SCNNode) {
        if root.childNode(withName: "htBIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTanagerNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTanagerNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIOBees(on root: SCNNode) {
        if root.childNode(withName: "htBIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTanagerNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIODew(on root: SCNNode) {
        if root.childNode(withName: "htBIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTanagerNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTanagerNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTanagerNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIOStone(on root: SCNNode) {
        if root.childNode(withName: "htBIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTanagerNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTanagerNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTanagerNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIOBase(on root: SCNNode) {
        if root.childNode(withName: "htBIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTanagerNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTanagerNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTanagerNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
