import SceneKit
import UIKit

/// Soft HT SoftSteakKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteakKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXOBlooms(on: root)
        addDXOStems(on: root)
        addDXOLeaves(on: root)
        addDXOBees(on: root)
        addDXODew(on: root)
        addDXOGrass(on: root)
        addDXOButterfly(on: root)
        addDXOStone(on: root)
        addDXOSoil(on: root)
        addDXOCloth(on: root)
        addDXOBase(on: root)
        addDXOShadow(on: root)
        polishSoftSteakKnifeMossCrestMaterials(on: root)
    }

    private static func addDXOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteakKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXOStems(on root: SCNNode) {
        if root.childNode(withName: "htDXOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteakKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteakKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXOBees(on root: SCNNode) {
        if root.childNode(withName: "htDXOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteakKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXODew(on root: SCNNode) {
        if root.childNode(withName: "htDXODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteakKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteakKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteakKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXOStone(on root: SCNNode) {
        if root.childNode(withName: "htDXOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteakKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSteakKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSteakKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXOBase(on root: SCNNode) {
        if root.childNode(withName: "htDXOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSteakKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSteakKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteakKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
