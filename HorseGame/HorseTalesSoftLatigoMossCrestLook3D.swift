import SceneKit
import UIKit

/// Soft HT SoftLatigoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLatigoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYABlooms(on: root)
        addAYAStems(on: root)
        addAYALeaves(on: root)
        addAYABees(on: root)
        addAYADew(on: root)
        addAYAGrass(on: root)
        addAYAButterfly(on: root)
        addAYAStone(on: root)
        addAYASoil(on: root)
        addAYACloth(on: root)
        addAYABase(on: root)
        addAYAShadow(on: root)
        polishSoftLatigoMossCrestMaterials(on: root)
    }

    private static func addAYABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLatigoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYAStems(on root: SCNNode) {
        if root.childNode(withName: "htAYAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLatigoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLatigoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYABees(on root: SCNNode) {
        if root.childNode(withName: "htAYABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLatigoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYADew(on root: SCNNode) {
        if root.childNode(withName: "htAYADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLatigoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLatigoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLatigoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYAStone(on root: SCNNode) {
        if root.childNode(withName: "htAYAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLatigoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYASoil(on root: SCNNode) {
        if root.childNode(withName: "htAYASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLatigoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYACloth(on root: SCNNode) {
        if root.childNode(withName: "htAYACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLatigoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYABase(on root: SCNNode) {
        if root.childNode(withName: "htAYABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLatigoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLatigoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLatigoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
