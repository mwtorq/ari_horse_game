import SceneKit
import UIKit

/// Soft HT SoftTuffMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTuffMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFovBlooms(on: root)
        addFovStems(on: root)
        addFovLeaves(on: root)
        addFovBees(on: root)
        addFovDew(on: root)
        addFovGrass(on: root)
        addFovButterfly(on: root)
        addFovStone(on: root)
        addFovSoil(on: root)
        addFovCloth(on: root)
        addFovBase(on: root)
        addFovShadow(on: root)
        polishSoftTuffMossCrestMaterials(on: root)
    }

    private static func addFovBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFovBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTuffMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFovStems(on root: SCNNode) {
        if root.childNode(withName: "htFovStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTuffMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFovLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFovLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTuffMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFovBees(on root: SCNNode) {
        if root.childNode(withName: "htFovBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTuffMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFovDew(on root: SCNNode) {
        if root.childNode(withName: "htFovDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTuffMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFovGrass(on root: SCNNode) {
        if root.childNode(withName: "htFovGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTuffMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFovButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFovButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTuffMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFovStone(on root: SCNNode) {
        if root.childNode(withName: "htFovStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTuffMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFovSoil(on root: SCNNode) {
        if root.childNode(withName: "htFovSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTuffMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFovCloth(on root: SCNNode) {
        if root.childNode(withName: "htFovCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTuffMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFovBase(on root: SCNNode) {
        if root.childNode(withName: "htFovBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTuffMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFovShadow(on root: SCNNode) {
        if root.childNode(withName: "htFovShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFovShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTuffMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTuffMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
