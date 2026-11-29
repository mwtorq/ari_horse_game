import SceneKit
import UIKit

/// Soft HT SoftStableCOMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableCOMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRXBlooms(on: root)
        addGRXStems(on: root)
        addGRXLeaves(on: root)
        addGRXBees(on: root)
        addGRXDew(on: root)
        addGRXGrass(on: root)
        addGRXButterfly(on: root)
        addGRXStone(on: root)
        addGRXSoil(on: root)
        addGRXCloth(on: root)
        addGRXBase(on: root)
        addGRXShadow(on: root)
        polishSoftStableCOMossCrestMaterials(on: root)
    }

    private static func addGRXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableCOMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRXStems(on root: SCNNode) {
        if root.childNode(withName: "htGRXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableCOMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableCOMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRXBees(on root: SCNNode) {
        if root.childNode(withName: "htGRXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableCOMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRXDew(on root: SCNNode) {
        if root.childNode(withName: "htGRXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableCOMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableCOMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableCOMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRXStone(on root: SCNNode) {
        if root.childNode(withName: "htGRXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableCOMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableCOMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableCOMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRXBase(on root: SCNNode) {
        if root.childNode(withName: "htGRXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableCOMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableCOMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableCOMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
