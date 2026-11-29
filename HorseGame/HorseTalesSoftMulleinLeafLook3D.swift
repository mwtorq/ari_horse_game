import SceneKit
import UIKit

/// Soft HT SoftMulleinLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulleinLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addMlfBlooms(on: root)
        addMlfStems(on: root)
        addMlfLeaves(on: root)
        addMlfBees(on: root)
        addMlfDew(on: root)
        addMlfGrass(on: root)
        addMlfButterfly(on: root)
        addMlfStone(on: root)
        addMlfSoil(on: root)
        addMlfCloth(on: root)
        addMlfBase(on: root)
        addMlfShadow(on: root)
        polishSoftMulleinLeafMaterials(on: root)
    }

    private static func addMlfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMlfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulleinLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlfStems(on root: SCNNode) {
        if root.childNode(withName: "htMlfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulleinLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMlfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulleinLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMlfBees(on root: SCNNode) {
        if root.childNode(withName: "htMlfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulleinLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlfDew(on root: SCNNode) {
        if root.childNode(withName: "htMlfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulleinLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMlfGrass(on root: SCNNode) {
        if root.childNode(withName: "htMlfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulleinLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMlfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMlfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulleinLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlfStone(on root: SCNNode) {
        if root.childNode(withName: "htMlfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulleinLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlfSoil(on root: SCNNode) {
        if root.childNode(withName: "htMlfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMulleinLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlfCloth(on root: SCNNode) {
        if root.childNode(withName: "htMlfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMulleinLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlfBase(on root: SCNNode) {
        if root.childNode(withName: "htMlfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMulleinLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlfShadow(on root: SCNNode) {
        if root.childNode(withName: "htMlfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMulleinLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulleinLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
