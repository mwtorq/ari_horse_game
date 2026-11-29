import SceneKit
import UIKit

/// Soft HT SoftGroomToteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomToteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRBBlooms(on: root)
        addFRBStems(on: root)
        addFRBLeaves(on: root)
        addFRBBees(on: root)
        addFRBDew(on: root)
        addFRBGrass(on: root)
        addFRBButterfly(on: root)
        addFRBStone(on: root)
        addFRBSoil(on: root)
        addFRBCloth(on: root)
        addFRBBase(on: root)
        addFRBShadow(on: root)
        polishSoftGroomToteBarnMossCrestMaterials(on: root)
    }

    private static func addFRBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomToteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRBStems(on root: SCNNode) {
        if root.childNode(withName: "htFRBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomToteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomToteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRBBees(on root: SCNNode) {
        if root.childNode(withName: "htFRBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomToteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRBDew(on root: SCNNode) {
        if root.childNode(withName: "htFRBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomToteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomToteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomToteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRBStone(on root: SCNNode) {
        if root.childNode(withName: "htFRBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomToteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomToteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomToteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRBBase(on root: SCNNode) {
        if root.childNode(withName: "htFRBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomToteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroomToteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomToteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
