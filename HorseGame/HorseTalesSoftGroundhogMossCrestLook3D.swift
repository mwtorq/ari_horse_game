import SceneKit
import UIKit

/// Soft HT SoftGroundhogMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundhogMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTfpBlooms(on: root)
        addTfpStems(on: root)
        addTfpLeaves(on: root)
        addTfpBees(on: root)
        addTfpDew(on: root)
        addTfpGrass(on: root)
        addTfpButterfly(on: root)
        addTfpStone(on: root)
        addTfpSoil(on: root)
        addTfpCloth(on: root)
        addTfpBase(on: root)
        addTfpShadow(on: root)
        polishSoftGroundhogMossCrestMaterials(on: root)
    }

    private static func addTfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundhogMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTfpStems(on root: SCNNode) {
        if root.childNode(withName: "htTfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundhogMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundhogMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTfpBees(on root: SCNNode) {
        if root.childNode(withName: "htTfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundhogMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTfpDew(on root: SCNNode) {
        if root.childNode(withName: "htTfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundhogMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htTfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundhogMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundhogMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTfpStone(on root: SCNNode) {
        if root.childNode(withName: "htTfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundhogMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htTfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroundhogMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htTfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroundhogMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTfpBase(on root: SCNNode) {
        if root.childNode(withName: "htTfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroundhogMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htTfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfpShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroundhogMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundhogMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
