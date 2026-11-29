import SceneKit
import UIKit

/// Soft HT SoftPlatismatiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlatismatiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMakBlooms(on: root)
        addMakStems(on: root)
        addMakLeaves(on: root)
        addMakBees(on: root)
        addMakDew(on: root)
        addMakGrass(on: root)
        addMakButterfly(on: root)
        addMakStone(on: root)
        addMakSoil(on: root)
        addMakCloth(on: root)
        addMakBase(on: root)
        addMakShadow(on: root)
        polishSoftPlatismatiaCrestMaterials(on: root)
    }

    private static func addMakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlatismatiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMakStems(on root: SCNNode) {
        if root.childNode(withName: "htMakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlatismatiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlatismatiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMakBees(on root: SCNNode) {
        if root.childNode(withName: "htMakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlatismatiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMakDew(on root: SCNNode) {
        if root.childNode(withName: "htMakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlatismatiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMakGrass(on root: SCNNode) {
        if root.childNode(withName: "htMakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlatismatiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlatismatiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMakStone(on root: SCNNode) {
        if root.childNode(withName: "htMakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlatismatiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMakSoil(on root: SCNNode) {
        if root.childNode(withName: "htMakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlatismatiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMakCloth(on root: SCNNode) {
        if root.childNode(withName: "htMakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlatismatiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMakBase(on root: SCNNode) {
        if root.childNode(withName: "htMakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlatismatiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMakShadow(on root: SCNNode) {
        if root.childNode(withName: "htMakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMakShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlatismatiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlatismatiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
