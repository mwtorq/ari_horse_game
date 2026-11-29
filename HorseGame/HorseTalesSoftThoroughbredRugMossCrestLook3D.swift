import SceneKit
import UIKit

/// Soft HT SoftThoroughbredRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThoroughbredRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZVBlooms(on: root)
        addFZVStems(on: root)
        addFZVLeaves(on: root)
        addFZVBees(on: root)
        addFZVDew(on: root)
        addFZVGrass(on: root)
        addFZVButterfly(on: root)
        addFZVStone(on: root)
        addFZVSoil(on: root)
        addFZVCloth(on: root)
        addFZVBase(on: root)
        addFZVShadow(on: root)
        polishSoftThoroughbredRugMossCrestMaterials(on: root)
    }

    private static func addFZVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softThoroughbredRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZVStems(on root: SCNNode) {
        if root.childNode(withName: "htFZVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softThoroughbredRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softThoroughbredRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZVBees(on root: SCNNode) {
        if root.childNode(withName: "htFZVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softThoroughbredRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZVDew(on root: SCNNode) {
        if root.childNode(withName: "htFZVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softThoroughbredRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softThoroughbredRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softThoroughbredRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZVStone(on root: SCNNode) {
        if root.childNode(withName: "htFZVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softThoroughbredRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThoroughbredRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThoroughbredRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZVBase(on root: SCNNode) {
        if root.childNode(withName: "htFZVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThoroughbredRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThoroughbredRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThoroughbredRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
