import SceneKit
import UIKit

/// Soft HT SoftGreenPepperCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreenPepperCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGppBlooms(on: root)
        addGppStems(on: root)
        addGppLeaves(on: root)
        addGppBees(on: root)
        addGppDew(on: root)
        addGppGrass(on: root)
        addGppButterfly(on: root)
        addGppStone(on: root)
        addGppSoil(on: root)
        addGppCloth(on: root)
        addGppBase(on: root)
        addGppShadow(on: root)
        polishSoftGreenPepperCrestMaterials(on: root)
    }

    private static func addGppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreenPepperCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGppStems(on root: SCNNode) {
        if root.childNode(withName: "htGppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreenPepperCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreenPepperCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGppBees(on root: SCNNode) {
        if root.childNode(withName: "htGppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreenPepperCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGppDew(on root: SCNNode) {
        if root.childNode(withName: "htGppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreenPepperCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGppGrass(on root: SCNNode) {
        if root.childNode(withName: "htGppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreenPepperCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreenPepperCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGppStone(on root: SCNNode) {
        if root.childNode(withName: "htGppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreenPepperCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGppSoil(on root: SCNNode) {
        if root.childNode(withName: "htGppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGreenPepperCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGppCloth(on root: SCNNode) {
        if root.childNode(withName: "htGppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGreenPepperCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGppBase(on root: SCNNode) {
        if root.childNode(withName: "htGppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGreenPepperCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGppShadow(on root: SCNNode) {
        if root.childNode(withName: "htGppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGppShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGreenPepperCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreenPepperCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
