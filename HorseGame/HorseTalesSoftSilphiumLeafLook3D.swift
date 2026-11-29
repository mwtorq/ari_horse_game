import SceneKit
import UIKit

/// Soft HT SoftSilphiumLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilphiumLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSflBlooms(on: root)
        addSflStems(on: root)
        addSflLeaves(on: root)
        addSflBees(on: root)
        addSflDew(on: root)
        addSflGrass(on: root)
        addSflButterfly(on: root)
        addSflStone(on: root)
        addSflSoil(on: root)
        addSflCloth(on: root)
        addSflBase(on: root)
        addSflShadow(on: root)
        polishSoftSilphiumLeafMaterials(on: root)
    }

    private static func addSflBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSflBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilphiumLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSflStems(on root: SCNNode) {
        if root.childNode(withName: "htSflStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilphiumLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSflLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSflLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilphiumLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSflBees(on root: SCNNode) {
        if root.childNode(withName: "htSflBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilphiumLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSflDew(on root: SCNNode) {
        if root.childNode(withName: "htSflDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilphiumLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSflGrass(on root: SCNNode) {
        if root.childNode(withName: "htSflGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilphiumLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSflButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSflButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilphiumLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSflStone(on root: SCNNode) {
        if root.childNode(withName: "htSflStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilphiumLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSflSoil(on root: SCNNode) {
        if root.childNode(withName: "htSflSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilphiumLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSflCloth(on root: SCNNode) {
        if root.childNode(withName: "htSflCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilphiumLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSflBase(on root: SCNNode) {
        if root.childNode(withName: "htSflBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilphiumLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSflShadow(on root: SCNNode) {
        if root.childNode(withName: "htSflShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSflShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilphiumLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilphiumLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
