import SceneKit
import UIKit

/// Soft HT SoftToolBeltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToolBeltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYABlooms(on: root)
        addCYAStems(on: root)
        addCYALeaves(on: root)
        addCYABees(on: root)
        addCYADew(on: root)
        addCYAGrass(on: root)
        addCYAButterfly(on: root)
        addCYAStone(on: root)
        addCYASoil(on: root)
        addCYACloth(on: root)
        addCYABase(on: root)
        addCYAShadow(on: root)
        polishSoftToolBeltMossCrestMaterials(on: root)
    }

    private static func addCYABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softToolBeltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYAStems(on root: SCNNode) {
        if root.childNode(withName: "htCYAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softToolBeltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softToolBeltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYABees(on root: SCNNode) {
        if root.childNode(withName: "htCYABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softToolBeltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYADew(on root: SCNNode) {
        if root.childNode(withName: "htCYADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softToolBeltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softToolBeltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softToolBeltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYAStone(on root: SCNNode) {
        if root.childNode(withName: "htCYAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softToolBeltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYASoil(on root: SCNNode) {
        if root.childNode(withName: "htCYASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softToolBeltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYACloth(on root: SCNNode) {
        if root.childNode(withName: "htCYACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softToolBeltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYABase(on root: SCNNode) {
        if root.childNode(withName: "htCYABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softToolBeltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softToolBeltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToolBeltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
