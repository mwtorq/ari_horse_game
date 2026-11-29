import SceneKit
import UIKit

/// Soft HT SoftColostrumTesterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColostrumTesterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCOBlooms(on: root)
        addGCOStems(on: root)
        addGCOLeaves(on: root)
        addGCOBees(on: root)
        addGCODew(on: root)
        addGCOGrass(on: root)
        addGCOButterfly(on: root)
        addGCOStone(on: root)
        addGCOSoil(on: root)
        addGCOCloth(on: root)
        addGCOBase(on: root)
        addGCOShadow(on: root)
        polishSoftColostrumTesterMossCrestMaterials(on: root)
    }

    private static func addGCOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softColostrumTesterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCOStems(on root: SCNNode) {
        if root.childNode(withName: "htGCOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softColostrumTesterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softColostrumTesterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCOBees(on root: SCNNode) {
        if root.childNode(withName: "htGCOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softColostrumTesterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCODew(on root: SCNNode) {
        if root.childNode(withName: "htGCODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softColostrumTesterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softColostrumTesterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softColostrumTesterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCOStone(on root: SCNNode) {
        if root.childNode(withName: "htGCOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softColostrumTesterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softColostrumTesterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softColostrumTesterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCOBase(on root: SCNNode) {
        if root.childNode(withName: "htGCOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softColostrumTesterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softColostrumTesterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColostrumTesterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
