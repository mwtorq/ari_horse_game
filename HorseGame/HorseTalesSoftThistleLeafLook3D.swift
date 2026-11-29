import SceneKit
import UIKit

/// Soft HT SoftThistleLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThistleLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addThfBlooms(on: root)
        addThfStems(on: root)
        addThfLeaves(on: root)
        addThfBees(on: root)
        addThfDew(on: root)
        addThfGrass(on: root)
        addThfButterfly(on: root)
        addThfStone(on: root)
        addThfSoil(on: root)
        addThfCloth(on: root)
        addThfBase(on: root)
        addThfShadow(on: root)
        polishSoftThistleLeafMaterials(on: root)
    }

    private static func addThfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThistleLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThfStems(on root: SCNNode) {
        if root.childNode(withName: "htThfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThistleLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThistleLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThfBees(on root: SCNNode) {
        if root.childNode(withName: "htThfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThistleLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThfDew(on root: SCNNode) {
        if root.childNode(withName: "htThfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThistleLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThfGrass(on root: SCNNode) {
        if root.childNode(withName: "htThfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThistleLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThistleLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThfStone(on root: SCNNode) {
        if root.childNode(withName: "htThfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThistleLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThfSoil(on root: SCNNode) {
        if root.childNode(withName: "htThfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThistleLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThfCloth(on root: SCNNode) {
        if root.childNode(withName: "htThfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThistleLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThfBase(on root: SCNNode) {
        if root.childNode(withName: "htThfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThistleLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThfShadow(on root: SCNNode) {
        if root.childNode(withName: "htThfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThistleLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThistleLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
