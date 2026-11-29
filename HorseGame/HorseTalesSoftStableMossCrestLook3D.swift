import SceneKit
import UIKit

/// Soft HT SoftStableMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIbwBlooms(on: root)
        addIbwStems(on: root)
        addIbwLeaves(on: root)
        addIbwBees(on: root)
        addIbwDew(on: root)
        addIbwGrass(on: root)
        addIbwButterfly(on: root)
        addIbwStone(on: root)
        addIbwSoil(on: root)
        addIbwCloth(on: root)
        addIbwBase(on: root)
        addIbwShadow(on: root)
        polishSoftStableMossCrestMaterials(on: root)
    }

    private static func addIbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbwStems(on root: SCNNode) {
        if root.childNode(withName: "htIbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIbwBees(on root: SCNNode) {
        if root.childNode(withName: "htIbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbwDew(on root: SCNNode) {
        if root.childNode(withName: "htIbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htIbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbwStone(on root: SCNNode) {
        if root.childNode(withName: "htIbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htIbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htIbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbwBase(on root: SCNNode) {
        if root.childNode(withName: "htIbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htIbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
