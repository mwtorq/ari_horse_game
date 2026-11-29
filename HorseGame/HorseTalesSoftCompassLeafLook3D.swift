import SceneKit
import UIKit

/// Soft HT SoftCompassLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCmlBlooms(on: root)
        addCmlStems(on: root)
        addCmlLeaves(on: root)
        addCmlBees(on: root)
        addCmlDew(on: root)
        addCmlGrass(on: root)
        addCmlButterfly(on: root)
        addCmlStone(on: root)
        addCmlSoil(on: root)
        addCmlCloth(on: root)
        addCmlBase(on: root)
        addCmlShadow(on: root)
        polishSoftCompassLeafMaterials(on: root)
    }

    private static func addCmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmlStems(on root: SCNNode) {
        if root.childNode(withName: "htCmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmlBees(on root: SCNNode) {
        if root.childNode(withName: "htCmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmlDew(on root: SCNNode) {
        if root.childNode(withName: "htCmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmlStone(on root: SCNNode) {
        if root.childNode(withName: "htCmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompassLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompassLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmlBase(on root: SCNNode) {
        if root.childNode(withName: "htCmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompassLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompassLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
