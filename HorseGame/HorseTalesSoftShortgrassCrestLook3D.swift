import SceneKit
import UIKit

/// Soft HT SoftShortgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShortgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSgtBlooms(on: root)
        addSgtStems(on: root)
        addSgtLeaves(on: root)
        addSgtBees(on: root)
        addSgtDew(on: root)
        addSgtGrass(on: root)
        addSgtButterfly(on: root)
        addSgtStone(on: root)
        addSgtSoil(on: root)
        addSgtCloth(on: root)
        addSgtBase(on: root)
        addSgtShadow(on: root)
        polishSoftShortgrassCrestMaterials(on: root)
    }

    private static func addSgtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSgtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShortgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgtStems(on root: SCNNode) {
        if root.childNode(withName: "htSgtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShortgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSgtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShortgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSgtBees(on root: SCNNode) {
        if root.childNode(withName: "htSgtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShortgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgtDew(on root: SCNNode) {
        if root.childNode(withName: "htSgtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShortgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSgtGrass(on root: SCNNode) {
        if root.childNode(withName: "htSgtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShortgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSgtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSgtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShortgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgtStone(on root: SCNNode) {
        if root.childNode(withName: "htSgtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShortgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgtSoil(on root: SCNNode) {
        if root.childNode(withName: "htSgtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShortgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgtCloth(on root: SCNNode) {
        if root.childNode(withName: "htSgtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShortgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgtBase(on root: SCNNode) {
        if root.childNode(withName: "htSgtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShortgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgtShadow(on root: SCNNode) {
        if root.childNode(withName: "htSgtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgtShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShortgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShortgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
