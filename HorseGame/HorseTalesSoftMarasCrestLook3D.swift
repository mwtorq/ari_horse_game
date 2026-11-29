import SceneKit
import UIKit

/// Soft HT SoftMarasCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarasCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHmmBlooms(on: root)
        addHmmStems(on: root)
        addHmmLeaves(on: root)
        addHmmBees(on: root)
        addHmmDew(on: root)
        addHmmGrass(on: root)
        addHmmButterfly(on: root)
        addHmmStone(on: root)
        addHmmSoil(on: root)
        addHmmCloth(on: root)
        addHmmBase(on: root)
        addHmmShadow(on: root)
        polishSoftMarasCrestMaterials(on: root)
    }

    private static func addHmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarasCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmmStems(on root: SCNNode) {
        if root.childNode(withName: "htHmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarasCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarasCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmmBees(on root: SCNNode) {
        if root.childNode(withName: "htHmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarasCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmmDew(on root: SCNNode) {
        if root.childNode(withName: "htHmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarasCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarasCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarasCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmmStone(on root: SCNNode) {
        if root.childNode(withName: "htHmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarasCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarasCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarasCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmmBase(on root: SCNNode) {
        if root.childNode(withName: "htHmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarasCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarasCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarasCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
