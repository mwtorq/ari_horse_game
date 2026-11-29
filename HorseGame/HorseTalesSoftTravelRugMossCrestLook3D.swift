import SceneKit
import UIKit

/// Soft HT SoftTravelRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTravelRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZfqBlooms(on: root)
        addZfqStems(on: root)
        addZfqLeaves(on: root)
        addZfqBees(on: root)
        addZfqDew(on: root)
        addZfqGrass(on: root)
        addZfqButterfly(on: root)
        addZfqStone(on: root)
        addZfqSoil(on: root)
        addZfqCloth(on: root)
        addZfqBase(on: root)
        addZfqShadow(on: root)
        polishSoftTravelRugMossCrestMaterials(on: root)
    }

    private static func addZfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTravelRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZfqStems(on root: SCNNode) {
        if root.childNode(withName: "htZfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTravelRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTravelRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZfqBees(on root: SCNNode) {
        if root.childNode(withName: "htZfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTravelRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZfqDew(on root: SCNNode) {
        if root.childNode(withName: "htZfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTravelRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htZfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTravelRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTravelRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZfqStone(on root: SCNNode) {
        if root.childNode(withName: "htZfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTravelRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htZfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTravelRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htZfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTravelRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZfqBase(on root: SCNNode) {
        if root.childNode(withName: "htZfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTravelRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htZfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZfqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTravelRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTravelRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
