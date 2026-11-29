import SceneKit
import UIKit

/// Soft HT SoftPlacodioidCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlacodioidCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWewBlooms(on: root)
        addWewStems(on: root)
        addWewLeaves(on: root)
        addWewBees(on: root)
        addWewDew(on: root)
        addWewGrass(on: root)
        addWewButterfly(on: root)
        addWewStone(on: root)
        addWewSoil(on: root)
        addWewCloth(on: root)
        addWewBase(on: root)
        addWewShadow(on: root)
        polishSoftPlacodioidCrestMaterials(on: root)
    }

    private static func addWewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlacodioidCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWewStems(on root: SCNNode) {
        if root.childNode(withName: "htWewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlacodioidCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlacodioidCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWewBees(on root: SCNNode) {
        if root.childNode(withName: "htWewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlacodioidCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWewDew(on root: SCNNode) {
        if root.childNode(withName: "htWewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlacodioidCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWewGrass(on root: SCNNode) {
        if root.childNode(withName: "htWewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlacodioidCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlacodioidCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWewStone(on root: SCNNode) {
        if root.childNode(withName: "htWewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlacodioidCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWewSoil(on root: SCNNode) {
        if root.childNode(withName: "htWewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlacodioidCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWewCloth(on root: SCNNode) {
        if root.childNode(withName: "htWewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlacodioidCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWewBase(on root: SCNNode) {
        if root.childNode(withName: "htWewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlacodioidCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWewShadow(on root: SCNNode) {
        if root.childNode(withName: "htWewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWewShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlacodioidCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlacodioidCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
