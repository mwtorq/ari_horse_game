import SceneKit
import UIKit

/// Soft HT SoftTollGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTollGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPfqBlooms(on: root)
        addPfqStems(on: root)
        addPfqLeaves(on: root)
        addPfqBees(on: root)
        addPfqDew(on: root)
        addPfqGrass(on: root)
        addPfqButterfly(on: root)
        addPfqStone(on: root)
        addPfqSoil(on: root)
        addPfqCloth(on: root)
        addPfqBase(on: root)
        addPfqShadow(on: root)
        polishSoftTollGateMossCrestMaterials(on: root)
    }

    private static func addPfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTollGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPfqStems(on root: SCNNode) {
        if root.childNode(withName: "htPfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTollGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTollGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPfqBees(on root: SCNNode) {
        if root.childNode(withName: "htPfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTollGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPfqDew(on root: SCNNode) {
        if root.childNode(withName: "htPfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTollGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htPfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTollGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTollGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPfqStone(on root: SCNNode) {
        if root.childNode(withName: "htPfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTollGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htPfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTollGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htPfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTollGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPfqBase(on root: SCNNode) {
        if root.childNode(withName: "htPfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTollGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htPfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPfqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTollGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTollGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
