import SceneKit
import UIKit

/// Soft HT SoftGroutBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroutBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGOBlooms(on: root)
        addDGOStems(on: root)
        addDGOLeaves(on: root)
        addDGOBees(on: root)
        addDGODew(on: root)
        addDGOGrass(on: root)
        addDGOButterfly(on: root)
        addDGOStone(on: root)
        addDGOSoil(on: root)
        addDGOCloth(on: root)
        addDGOBase(on: root)
        addDGOShadow(on: root)
        polishSoftGroutBagMossCrestMaterials(on: root)
    }

    private static func addDGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroutBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGOStems(on root: SCNNode) {
        if root.childNode(withName: "htDGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroutBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroutBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGOBees(on root: SCNNode) {
        if root.childNode(withName: "htDGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroutBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGODew(on root: SCNNode) {
        if root.childNode(withName: "htDGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroutBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroutBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroutBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGOStone(on root: SCNNode) {
        if root.childNode(withName: "htDGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroutBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroutBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroutBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGOBase(on root: SCNNode) {
        if root.childNode(withName: "htDGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroutBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroutBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroutBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
