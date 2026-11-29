import SceneKit
import UIKit

/// Soft HT SoftJoePyeLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJoePyeLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addJplBlooms(on: root)
        addJplStems(on: root)
        addJplLeaves(on: root)
        addJplBees(on: root)
        addJplDew(on: root)
        addJplGrass(on: root)
        addJplButterfly(on: root)
        addJplStone(on: root)
        addJplSoil(on: root)
        addJplCloth(on: root)
        addJplBase(on: root)
        addJplShadow(on: root)
        polishSoftJoePyeLeafMaterials(on: root)
    }

    private static func addJplBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJplBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJoePyeLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJplStems(on root: SCNNode) {
        if root.childNode(withName: "htJplStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJoePyeLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJplLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJplLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJoePyeLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJplBees(on root: SCNNode) {
        if root.childNode(withName: "htJplBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJoePyeLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJplDew(on root: SCNNode) {
        if root.childNode(withName: "htJplDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJoePyeLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJplGrass(on root: SCNNode) {
        if root.childNode(withName: "htJplGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJoePyeLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJplButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJplButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJoePyeLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJplStone(on root: SCNNode) {
        if root.childNode(withName: "htJplStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJoePyeLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJplSoil(on root: SCNNode) {
        if root.childNode(withName: "htJplSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJplCloth(on root: SCNNode) {
        if root.childNode(withName: "htJplCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJplBase(on root: SCNNode) {
        if root.childNode(withName: "htJplBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJplShadow(on root: SCNNode) {
        if root.childNode(withName: "htJplShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJplShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJoePyeLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJoePyeLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
