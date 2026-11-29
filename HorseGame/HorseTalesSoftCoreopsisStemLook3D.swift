import SceneKit
import UIKit

/// Soft HT SoftCoreopsisStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreopsisStemLook3D {

    static func applyAll(on root: SCNNode) {
        addCqsBlooms(on: root)
        addCqsStems(on: root)
        addCqsLeaves(on: root)
        addCqsBees(on: root)
        addCqsDew(on: root)
        addCqsGrass(on: root)
        addCqsButterfly(on: root)
        addCqsStone(on: root)
        addCqsSoil(on: root)
        addCqsCloth(on: root)
        addCqsBase(on: root)
        addCqsShadow(on: root)
        polishSoftCoreopsisStemMaterials(on: root)
    }

    private static func addCqsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCqsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreopsisStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqsStems(on root: SCNNode) {
        if root.childNode(withName: "htCqsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreopsisStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCqsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCqsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreopsisStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCqsBees(on root: SCNNode) {
        if root.childNode(withName: "htCqsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreopsisStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqsDew(on root: SCNNode) {
        if root.childNode(withName: "htCqsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreopsisStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCqsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCqsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreopsisStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCqsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCqsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreopsisStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqsStone(on root: SCNNode) {
        if root.childNode(withName: "htCqsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreopsisStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCqsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCqsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCqsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqsBase(on root: SCNNode) {
        if root.childNode(withName: "htCqsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCqsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreopsisStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
