import SceneKit
import UIKit

/// Soft HT SoftAlginatePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlginatePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIOBlooms(on: root)
        addCIOStems(on: root)
        addCIOLeaves(on: root)
        addCIOBees(on: root)
        addCIODew(on: root)
        addCIOGrass(on: root)
        addCIOButterfly(on: root)
        addCIOStone(on: root)
        addCIOSoil(on: root)
        addCIOCloth(on: root)
        addCIOBase(on: root)
        addCIOShadow(on: root)
        polishSoftAlginatePadMossCrestMaterials(on: root)
    }

    private static func addCIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlginatePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIOStems(on root: SCNNode) {
        if root.childNode(withName: "htCIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlginatePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlginatePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIOBees(on root: SCNNode) {
        if root.childNode(withName: "htCIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlginatePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIODew(on root: SCNNode) {
        if root.childNode(withName: "htCIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlginatePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlginatePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlginatePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIOStone(on root: SCNNode) {
        if root.childNode(withName: "htCIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlginatePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlginatePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlginatePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIOBase(on root: SCNNode) {
        if root.childNode(withName: "htCIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlginatePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlginatePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlginatePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
