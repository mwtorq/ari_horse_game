import SceneKit
import UIKit

/// Soft HT SoftTurquoiseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurquoiseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFbqBlooms(on: root)
        addFbqStems(on: root)
        addFbqLeaves(on: root)
        addFbqBees(on: root)
        addFbqDew(on: root)
        addFbqGrass(on: root)
        addFbqButterfly(on: root)
        addFbqStone(on: root)
        addFbqSoil(on: root)
        addFbqCloth(on: root)
        addFbqBase(on: root)
        addFbqShadow(on: root)
        polishSoftTurquoiseMossCrestMaterials(on: root)
    }

    private static func addFbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurquoiseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbqStems(on root: SCNNode) {
        if root.childNode(withName: "htFbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurquoiseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurquoiseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFbqBees(on root: SCNNode) {
        if root.childNode(withName: "htFbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurquoiseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbqDew(on root: SCNNode) {
        if root.childNode(withName: "htFbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurquoiseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htFbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurquoiseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurquoiseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbqStone(on root: SCNNode) {
        if root.childNode(withName: "htFbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurquoiseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htFbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurquoiseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htFbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurquoiseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbqBase(on root: SCNNode) {
        if root.childNode(withName: "htFbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurquoiseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htFbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurquoiseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurquoiseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
