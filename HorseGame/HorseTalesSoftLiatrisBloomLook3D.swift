import SceneKit
import UIKit

/// Soft HT SoftLiatrisBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiatrisBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addLibBlooms(on: root)
        addLibStems(on: root)
        addLibLeaves(on: root)
        addLibBees(on: root)
        addLibDew(on: root)
        addLibGrass(on: root)
        addLibButterfly(on: root)
        addLibStone(on: root)
        addLibSoil(on: root)
        addLibCloth(on: root)
        addLibBase(on: root)
        addLibShadow(on: root)
        polishSoftLiatrisBloomMaterials(on: root)
    }

    private static func addLibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiatrisBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLibStems(on root: SCNNode) {
        if root.childNode(withName: "htLibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiatrisBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiatrisBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLibBees(on root: SCNNode) {
        if root.childNode(withName: "htLibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiatrisBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLibDew(on root: SCNNode) {
        if root.childNode(withName: "htLibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiatrisBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLibGrass(on root: SCNNode) {
        if root.childNode(withName: "htLibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiatrisBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiatrisBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLibStone(on root: SCNNode) {
        if root.childNode(withName: "htLibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiatrisBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLibSoil(on root: SCNNode) {
        if root.childNode(withName: "htLibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLibCloth(on root: SCNNode) {
        if root.childNode(withName: "htLibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLibBase(on root: SCNNode) {
        if root.childNode(withName: "htLibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLibShadow(on root: SCNNode) {
        if root.childNode(withName: "htLibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLibShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiatrisBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
