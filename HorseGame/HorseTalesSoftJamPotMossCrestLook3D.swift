import SceneKit
import UIKit

/// Soft HT SoftJamPotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJamPotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVeqBlooms(on: root)
        addVeqStems(on: root)
        addVeqLeaves(on: root)
        addVeqBees(on: root)
        addVeqDew(on: root)
        addVeqGrass(on: root)
        addVeqButterfly(on: root)
        addVeqStone(on: root)
        addVeqSoil(on: root)
        addVeqCloth(on: root)
        addVeqBase(on: root)
        addVeqShadow(on: root)
        polishSoftJamPotMossCrestMaterials(on: root)
    }

    private static func addVeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJamPotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVeqStems(on root: SCNNode) {
        if root.childNode(withName: "htVeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJamPotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJamPotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVeqBees(on root: SCNNode) {
        if root.childNode(withName: "htVeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJamPotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVeqDew(on root: SCNNode) {
        if root.childNode(withName: "htVeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJamPotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htVeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJamPotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJamPotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVeqStone(on root: SCNNode) {
        if root.childNode(withName: "htVeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJamPotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htVeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJamPotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htVeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJamPotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVeqBase(on root: SCNNode) {
        if root.childNode(withName: "htVeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJamPotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htVeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVeqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJamPotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJamPotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
